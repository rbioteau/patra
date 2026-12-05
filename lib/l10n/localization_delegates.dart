import 'package:material_ui/material_ui.dart';

import 'generated/app_localizations.dart';

/// Every delegate the app is localized through: its own strings, then
/// `material_ui`'s, which cover the framework's, Material's and Cupertino's.
///
/// This stands in for `AppLocalizations.localizationsDelegates`, which
/// `flutter gen-l10n` writes against `flutter_localizations`' classes — and
/// those are what `package:flutter/material.dart` was deprecated in favour of
/// `material_ui`'s. With them the French locale finds no `MaterialLocalizations`
/// under a `material_ui` theme. The generated file is not edited, because it is
/// rewritten on every build.
final List<LocalizationsDelegate<dynamic>> patraLocalizationsDelegates =
    <LocalizationsDelegate<dynamic>>[
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ];
