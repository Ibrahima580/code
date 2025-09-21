// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

class AppLocalizations {
  AppLocalizations();

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static Future<AppLocalizations> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      return AppLocalizations();
    });
  }

  String get appTitle => Intl.message('Olympic Tourism', name: 'appTitle');
  String get welcome => Intl.message('Welcome', name: 'welcome');
  String get welcomeMessage => Intl.message('Welcome to the Olympic Tourism App', name: 'welcomeMessage');
  String get getStarted => Intl.message('Get Started', name: 'getStarted');
  String get setupProfile => Intl.message('Setup Profile', name: 'setupProfile');
  String get welcomeToSetup => Intl.message('Welcome to Olympic Tourism!', name: 'welcomeToSetup');
  String get setupProfileDescription => Intl.message('Let\'s set up your profile to personalize your Olympic experience', name: 'setupProfileDescription');
  String get name => Intl.message('Name', name: 'name');
  String get email => Intl.message('Email', name: 'email');
  String get phone => Intl.message('Phone', name: 'phone');
  String get country => Intl.message('Country', name: 'country');
  String get language => Intl.message('Language', name: 'language');
  String get selectCountry => Intl.message('Select Country', name: 'selectCountry');
  String get selectLanguage => Intl.message('Select Language', name: 'selectLanguage');
  String get selectAvatar => Intl.message('Select Avatar', name: 'selectAvatar');
  String get camera => Intl.message('Camera', name: 'camera');
  String get gallery => Intl.message('Gallery', name: 'gallery');
  String get defaultAvatar => Intl.message('Default', name: 'defaultAvatar');
  String get optional => Intl.message('Optional', name: 'optional');
  String get save => Intl.message('Save', name: 'save');
  String get cancel => Intl.message('Cancel', name: 'cancel');
  String get nameRequired => Intl.message('Name is required', name: 'nameRequired');
  String get invalidEmail => Intl.message('Please enter a valid email', name: 'invalidEmail');
  String get pleaseCompleteAllFields => Intl.message('Please complete all required fields', name: 'pleaseCompleteAllFields');
  String get dashboard => Intl.message('Dashboard', name: 'dashboard');
  String get orientation => Intl.message('Orientation & Maps', name: 'orientation');
  String get accommodation => Intl.message('Accommodation', name: 'accommodation');
  String get tourismSites => Intl.message('Tourism Sites', name: 'tourismSites');
  String get weather => Intl.message('Weather', name: 'weather');
  String get todoList => Intl.message('Todo List', name: 'todoList');
  String get calendar => Intl.message('Calendar', name: 'calendar');
  String get emergency => Intl.message('Emergency', name: 'emergency');
  String get ticketing => Intl.message('Ticketing', name: 'ticketing');
  String get restaurants => Intl.message('Restaurants', name: 'restaurants');
  String get transport => Intl.message('Transport', name: 'transport');
  String get currencyExchange => Intl.message('Currency Exchange', name: 'currencyExchange');
  String get aiDiscovery => Intl.message('AI Discovery', name: 'aiDiscovery');
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) => AppLocalizations.load(locale);

  @override
  bool isSupported(Locale locale) => ['en', 'fr', 'ar', 'zh', 'ja', 'es', 'ru', 'ko'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
