import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patra/l10n/generated/app_localizations.dart';
import 'package:patra/l10n/localization_delegates.dart';
import 'package:patra/src/api/kavita_client.dart';
import 'package:patra/src/auth/session.dart';
import 'package:patra/src/features/settings/settings_screen.dart';
import 'package:patra/src/theme.dart';

import 'test_support.dart';

/// A server that either answers the health probe or cannot be reached.
class _Adapter implements HttpClientAdapter {
  _Adapter({this.reachable = true, this.healthStatus = 200});

  final bool reachable;

  /// What `/api/Health` answers when the server *is* there.
  final int healthStatus;
  final paths = <String>[];

  @override
  Future<ResponseBody> fetch(RequestOptions options, _, _) async {
    paths.add(options.path);
    if (!reachable) {
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
      );
    }
    if (options.path == '/api/Health') {
      // Kavita returns the plain string "Ok", not JSON.
      return ResponseBody.fromString(
        healthStatus == 200 ? 'Ok' : 'error',
        healthStatus,
        headers: {
          Headers.contentTypeHeader: ['text/plain'],
        },
      );
    }
    return ResponseBody.fromString(
      jsonEncode(const <Object>[]),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

final _profile = Profile(
  baseUrl: 'https://kavita.example',
  username: 'romain',
  token: 'token',
  apiKey: 'key',
);

Future<_Adapter> _pump(
  WidgetTester tester, {
  bool reachable = true,
  int healthStatus = 200,
  PatraColors colors = PatraColors.night,
  bool settle = true,
}) async {
  mockPathProvider();
  final adapter = _Adapter(reachable: reachable, healthStatus: healthStatus);
  final client = KavitaClient(
    baseUrl: 'https://kavita.example',
    token: 'token',
    username: 'romain',
    apiKey: 'key',
  );
  client.httpClient.httpClientAdapter = adapter;
  client.bareHttpClient.httpClientAdapter = adapter;

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        initialAuthStateProvider.overrideWithValue(
          AuthState(profiles: [_profile], activeId: _profile.id),
        ),
        kavitaClientProvider.overrideWithValue(client),
      ],
      child: MaterialApp(
        theme: patraTheme(colors: colors),
        localizationsDelegates: patraLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const SettingsScreen(),
      ),
    ),
  );
  if (settle) await tester.pumpAndSettle();
  return adapter;
}

/// What a screen reader announces for the card.
///
/// The dot's `Semantics` label merges into the tappable card's own node
/// rather than standing as a node of its own, which is what one wants here:
/// one stop, announced whole — "romain, Connected, kavita.example" — instead
/// of a bare status dot the user has to swipe onto.
///
/// The semantics tree is only built on demand, and its handle has to be
/// released before the framework's end-of-test check — which runs ahead of
/// `addTearDown` — so it is taken and dropped inside this call.
Future<String> _announcement(WidgetTester tester) async {
  final handle = tester.ensureSemantics();
  await tester.pump();
  final label = tester
      .getSemantics(find.textContaining('kavita.example'))
      .label;
  handle.dispose();
  return label;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('the server card says whether the server is really there', () {
    testWidgets('a server that answers is shown as connected', (tester) async {
      final adapter = await _pump(tester);

      expect(
        adapter.paths,
        contains('/api/Health'),
        reason: 'the dot has to ask something, not assume',
      );
      expect(serverDotColour(tester), PatraColors.night.online);
      expect(await _announcement(tester), contains('Connected'));
      // Good news needs no caption; only the bad case is spelled out.
      expect(find.textContaining('Offline'), findsNothing);
    });

    testWidgets('a server that cannot be reached is not shown green', (
      tester,
    ) async {
      await _pump(tester, reachable: false);

      // The regression this file exists for: the dot was a `const`
      // PatraColors.online, so it said "connected" from the moment it was drawn and
      // never asked anything.
      expect(serverDotColour(tester), isNot(PatraColors.night.online));
      expect(serverDotColour(tester), PatraColors.night.danger);
      // Colour alone is no indicator at 8pt — two colours a good share of
      // people cannot tell apart — so the state is also said in words.
      expect(find.textContaining('Offline'), findsOneWidget);
      expect(await _announcement(tester), contains('Offline'));
    });

    testWidgets('the three states are three shapes, which paper keeps', (
      tester,
    ) async {
      // On a greyscale panel online, offline and asking are one ink (#166),
      // so the dot says it by its shape: a disc, a ring, a point.
      const paper = PatraColors.paper;
      double? fill(Container mark) =>
          (mark.child as Container?)?.constraints?.maxWidth;

      await _pump(tester, colors: paper, settle: false);
      var mark = serverDot(tester);
      expect(mark.key, const ValueKey('serverState:null'));
      expect(mark.decoration, isNull);
      expect(fill(mark), 4, reason: 'a point while it asks');

      await tester.pumpAndSettle();
      mark = serverDot(tester);
      expect(mark.key, const ValueKey('serverState:true'));
      expect(mark.decoration, isNull);
      expect(fill(mark), 8, reason: 'a disc where it answers');

      await _pump(tester, colors: paper, reachable: false);
      mark = serverDot(tester);
      expect(mark.key, const ValueKey('serverState:false'));
      expect(mark.child, isNull);
      final ring = mark.decoration! as BoxDecoration;
      expect(ring.color, isNull, reason: 'a ring, empty');
      expect((ring.border! as Border).top.color, paper.danger);
    });

    testWidgets('answering badly is not the same as not being there', (
      tester,
    ) async {
      // A Kavita having a bad day, or a reverse proxy that 404s the health
      // endpoint, still *answered*. A connectivity dot asks whether the
      // server can be reached, not whether it is happy — and painting it red
      // here would contradict the rest of the app, which is working.
      await _pump(tester, healthStatus: 500);

      expect(serverDotColour(tester), PatraColors.night.online);
      expect(find.textContaining('Offline'), findsNothing);
    });

    testWidgets('a failed request outranks a probe that once succeeded', (
      tester,
    ) async {
      await _pump(tester);
      expect(serverDotColour(tester), PatraColors.night.online);

      // The connection drops while the screen sits there. Nothing re-probes
      // on its own, but the next request anywhere in the app fails and sets
      // `offlineProvider` — which has to win over the stale success, or the
      // dot goes back to meaning "nobody has told us otherwise".
      final element = tester.element(find.byType(SettingsScreen));
      ProviderScope.containerOf(element)
          .read(offlineProvider.notifier)
          .set(true);
      await tester.pumpAndSettle();

      expect(serverDotColour(tester), PatraColors.night.danger);
      expect(find.textContaining('Offline'), findsOneWidget);
      expect(await _announcement(tester), isNot(contains('Connected')));
    });
  });
}
