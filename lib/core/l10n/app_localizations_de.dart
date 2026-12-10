// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'TaybGo Fahrer';

  @override
  String get welcome => 'Willkommen';

  @override
  String get getStarted => 'Loslegen';

  @override
  String get next => 'Weiter';

  @override
  String get skip => 'Überspringen';

  @override
  String get done => 'Fertig';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get save => 'Speichern';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get delete => 'Löschen';

  @override
  String get retry => 'Wiederholen';

  @override
  String get loading => 'Laden...';

  @override
  String get error => 'Fehler';

  @override
  String get success => 'Erfolg';

  @override
  String get seeAll => 'Alle anzeigen';

  @override
  String get or => 'ODER';

  @override
  String get onboardingTitle1 => 'Verdienen Sie noch heute';

  @override
  String get onboardingDesc1 =>
      'Schließen Sie sich Tausenden von Fahrern an, die nach eigenem Zeitplan verdienen';

  @override
  String get onboardingTitle2 => 'Aufträge einfach annehmen';

  @override
  String get onboardingDesc2 =>
      'Werden Sie über neue Aufträge benachrichtigt und nehmen Sie mit einem Tippen an';

  @override
  String get onboardingTitle3 => 'Navigieren & Liefern';

  @override
  String get onboardingDesc3 =>
      'Die integrierte Navigation hilft Ihnen, Ziele schneller zu erreichen';

  @override
  String get phoneNumber => 'Telefonnummer';

  @override
  String get enterPhoneNumber => 'Geben Sie Ihre Telefonnummer ein';

  @override
  String get phoneHint => '+49 123 456 7890';

  @override
  String get sendOtp => 'Code senden';

  @override
  String get verifyOtp => 'Code bestätigen';

  @override
  String get enterOtp => 'Geben Sie den Code ein, den wir gesendet haben an';

  @override
  String get resendOtp => 'Code erneut senden';

  @override
  String resendOtpIn(int seconds) {
    return 'Code erneut senden in ${seconds}s';
  }

  @override
  String get invalidOtp => 'Ungültiger Bestätigungscode';

  @override
  String get invalidCredentials => 'Telefonnummer oder Passwort ist falsch.';

  @override
  String get otpSent => 'Bestätigungscode gesendet';

  @override
  String get errorsAuthPhoneAlreadyRegistered =>
      'Diese Nummer ist bereits registriert.';

  @override
  String get email => 'E-Mail';

  @override
  String get enterEmail => 'Geben Sie Ihre E-Mail ein';

  @override
  String get signUpWithApple => 'Mit Apple anmelden';

  @override
  String get signUpWithGoogle => 'Mit Google anmelden';

  @override
  String get forgotPassword => 'Passwort vergessen';

  @override
  String get password => 'Passwort';

  @override
  String get enterPassword => 'Passwort eingeben';

  @override
  String get signIn => 'Anmelden';

  @override
  String get passwordRequiredForDriver =>
      'Für Fahrerkonten ist die Anmeldung mit Passwort erforderlich.';

  @override
  String get checkingSignInMethod => 'Anmeldemethode wird geprüft…';

  @override
  String get configFallback =>
      'Anmeldeeinstellungen konnten nicht aktualisiert werden. Passwort-Anmeldung wird verwendet.';

  @override
  String get updateRequiredTitle => 'Update erforderlich';

  @override
  String get updateRequiredMessage =>
      'Installiere die neueste Version von TaybGo Driver, um fortzufahren.';

  @override
  String latestVersionLabel(String version) {
    return 'Neueste Version: $version';
  }

  @override
  String get updateNow => 'Jetzt aktualisieren';

  @override
  String get checkAgain => 'Erneut prüfen';

  @override
  String get invalidUpdateUrl =>
      'Der Update-Link ist nicht verfügbar. Bitte versuche es erneut.';

  @override
  String get couldNotOpenLink => 'Dieser Link konnte nicht geöffnet werden.';

  @override
  String get driverApplication => 'Fahrerantrag';

  @override
  String get personalInfo => 'Persönliche Informationen';

  @override
  String get vehicleInfo => 'Fahrzeuginformationen';

  @override
  String get documents => 'Dokumente';

  @override
  String get otherDocuments => 'Weitere Dokumente';

  @override
  String get reviewSubmit => 'Überprüfen & Absenden';

  @override
  String get fullName => 'Vollständiger Name';

  @override
  String get age => 'Geburtsdatum';

  @override
  String get dateOfBirth => 'Geburtsdatum';

  @override
  String get address => 'Adresse';

  @override
  String get addressStepTitle => 'Gespeicherte Adresse';

  @override
  String get addressStepSubtitle =>
      'Suche nach deiner Wohnadresse und wähle das passende Ergebnis von Google aus.';

  @override
  String get addressOptionalSubtitle =>
      'Erforderlich — wähle eine Adresse über Google aus, damit wir dein Einsatzgebiet prüfen können.';

  @override
  String get addressRequired =>
      'Bitte suche nach deiner Adresse und wähle sie aus.';

  @override
  String get searchForAddress => 'Nach deiner Adresse suchen';

  @override
  String get searchAddressHint => 'Straßen-, Gebäude- oder Ortsnamen eingeben';

  @override
  String get addressSelected => 'Adresse ausgewählt';

  @override
  String get addressDetails => 'Adressdetails';

  @override
  String get addressSearchUnavailable =>
      'Die Adresssuche ist für diesen Build nicht konfiguriert.';

  @override
  String get addressSearchError =>
      'Adressvorschläge konnten nicht geladen werden. Prüfe deine Verbindung und versuche es erneut.';

  @override
  String get noAddressResults =>
      'Keine passenden Adressen gefunden. Versuche Stadt oder PLZ hinzuzufügen.';

  @override
  String get selectAddressSuggestion =>
      'Bitte wähle eine Adresse aus den Google-Vorschlägen aus.';

  @override
  String get addressCoordinatesMissing =>
      'Diesem Ergebnis fehlen Standortdaten. Bitte wähle eine andere Adresse.';

  @override
  String get clearAddress => 'Adresse löschen';

  @override
  String get addressLabel => 'Adressbezeichnung';

  @override
  String get addressLabelHint => 'z. B. Zuhause';

  @override
  String get fullAddress => 'Vollständige Adresse';

  @override
  String get fullAddressHint => 'z. B. Hauptstraße 12, Berlin';

  @override
  String get latitude => 'Breitengrad';

  @override
  String get latitudeHint => 'z. B. 52.520000';

  @override
  String get longitude => 'Längengrad';

  @override
  String get longitudeHint => 'z. B. 13.405000';

  @override
  String get useCurrentLocation => 'Aktuellen Standort verwenden';

  @override
  String get streetName => 'Straßenname';

  @override
  String get streetNameHint => 'z. B. Hauptstraße';

  @override
  String get houseNumber => 'Hausnummer';

  @override
  String get houseNumberHint => 'z. B. 12';

  @override
  String get city => 'Stadt';

  @override
  String get cityHint => 'z. B. Berlin';

  @override
  String get postalCode => 'Postleitzahl';

  @override
  String get postalCodeHint => 'z. B. 10115';

  @override
  String get country => 'Land';

  @override
  String get countryHint => 'z. B. DE';

  @override
  String get addressRequiredFields =>
      'Bezeichnung, Breitengrad, Längengrad und vollständige Adresse sind zusammen erforderlich.';

  @override
  String get invalidLatitude =>
      'Gib einen gültigen Breitengrad zwischen -90 und 90 ein.';

  @override
  String get invalidLongitude =>
      'Gib einen gültigen Längengrad zwischen -180 und 180 ein.';

  @override
  String get locationFetchFailed =>
      'Dein aktueller Standort konnte nicht ermittelt werden.';

  @override
  String get vehicleType => 'Fahrzeugtyp';

  @override
  String get selectVehicleType => 'Fahrzeugtyp auswählen';

  @override
  String get car => 'Auto';

  @override
  String get van => 'Transporter';

  @override
  String get motorcycle => 'Motorrad';

  @override
  String get bicycle => 'Fahrrad';

  @override
  String get scooter => 'Roller';

  @override
  String get licensePlate => 'Kennzeichen';

  @override
  String get vehicleModel => 'Fahrzeugmodell';

  @override
  String get vehicleYear => 'Baujahr';

  @override
  String get vehicleColor => 'Fahrzeugfarbe';

  @override
  String get serviceType => 'Serviceart';

  @override
  String get selectServiceType => 'Welche Dienste werden Sie anbieten?';

  @override
  String get foodDelivery => 'Essenslieferung';

  @override
  String get shipping => 'Versand';

  @override
  String get taxi => 'Taxi';

  @override
  String get foodOrder => 'Essensbestellung';

  @override
  String get shippingOrder => 'Versandauftrag';

  @override
  String get taxiRide => 'Taxifahrt';

  @override
  String get allOrders => 'Alle';

  @override
  String get uploadDocuments => 'Dokumente hochladen';

  @override
  String get driversLicense => 'Führerschein';

  @override
  String get nationalId => 'Personalausweis';

  @override
  String get healthInsuranceDocument => 'Krankenversicherungsnachweis';

  @override
  String get addressDocument => 'Adressnachweis';

  @override
  String get bankDocument => 'Banknachweis';

  @override
  String get vehicleRegistration => 'Fahrzeugschein';

  @override
  String get insurance => 'Versicherung';

  @override
  String get profilePhoto => 'Profilfoto';

  @override
  String get uploadPhoto => 'Foto hochladen';

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get chooseFromGallery => 'Aus Galerie wählen';

  @override
  String get submitApplication => 'Antrag absenden';

  @override
  String get applicationSubmitted => 'Antrag eingereicht';

  @override
  String get applicationPending => 'Ihr Antrag wird geprüft';

  @override
  String get applicationApproved => 'Antrag genehmigt';

  @override
  String get applicationRejected => 'Antrag abgelehnt';

  @override
  String get pendingApprovalMessage =>
      'Wir prüfen Ihre Dokumente. Dies dauert normalerweise 24-48 Stunden.';

  @override
  String get vehicleChangeWarningTitle =>
      'Fahrzeugänderungen erfordern eine Genehmigung';

  @override
  String get vehicleChangeWarningMessage =>
      'Wenn du deine Fahrzeugdaten änderst, wird dein Konto pausiert, bis die Verwaltung die Aktualisierung prüft und genehmigt.';

  @override
  String get vehicleChangeWarningNote =>
      'Während diese Prüfung läuft, kannst du nicht online gehen und keine neuen Aufträge annehmen.';

  @override
  String get vehicleChangeWarningConfirm => 'Bestätigen und speichern';

  @override
  String get home => 'Startseite';

  @override
  String get orders => 'Aufträge';

  @override
  String get recentOrders => 'Letzte Aufträge';

  @override
  String get earnings => 'Einnahmen';

  @override
  String get profile => 'Profil';

  @override
  String get search => 'Suche';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get goOnline => 'Online gehen';

  @override
  String get goOffline => 'Offline gehen';

  @override
  String get tapToGoOnline => 'Tippen um online zu gehen';

  @override
  String get tapToGoOffline => 'Tippen um offline zu gehen';

  @override
  String get youAreOnline => 'Sie sind online und bereit, Aufträge zu erhalten';

  @override
  String get youAreOffline =>
      'Sie sind offline. Gehen Sie online, um Aufträge zu erhalten';

  @override
  String get newOrder => 'Neuer Auftrag';

  @override
  String get newOrderTitle => 'Neuer Auftrag!';

  @override
  String get newOrderSubtitle => 'Annehmen bevor die Zeit abläuft';

  @override
  String get orderDetails => 'Auftragsdetails';

  @override
  String get navigate => 'Navigieren';

  @override
  String get details => 'Details';

  @override
  String get acceptOrder => 'Auftrag annehmen';

  @override
  String get rejectOrder => 'Auftrag ablehnen';

  @override
  String get accept => 'Annehmen';

  @override
  String get reject => 'Ablehnen';

  @override
  String acceptIn(int seconds) {
    return 'Annehmen in ${seconds}s';
  }

  @override
  String get orderAccepted => 'Auftrag angenommen';

  @override
  String get items => 'Artikel';

  @override
  String get time => 'Zeit';

  @override
  String get orderRejected => 'Auftrag abgelehnt';

  @override
  String get orderCompleted => 'Auftrag abgeschlossen';

  @override
  String get orderCancelled => 'Auftrag storniert';

  @override
  String get pending => 'Ausstehend';

  @override
  String get searchingForDriver => 'Fahrer wird gesucht';

  @override
  String get driverNotificationSent => 'Fahrerbenachrichtigung gesendet';

  @override
  String get rejected => 'Abgelehnt';

  @override
  String get cancelled => 'Storniert';

  @override
  String get delivered => 'Geliefert';

  @override
  String get expired => 'Abgelaufen';

  @override
  String get restaurantDelivered => 'Vom Restaurant geliefert';

  @override
  String get pickup => 'Abholung';

  @override
  String get dropoff => 'Lieferung';

  @override
  String get pickupLocation => 'Abholort';

  @override
  String get dropoffLocation => 'Lieferort';

  @override
  String get route => 'Route';

  @override
  String get inProgress => 'In Bearbeitung';

  @override
  String get headingToPickup => 'Auf dem Weg zum Abholort';

  @override
  String get headingToDropoff => 'Auf dem Weg zum Lieferort';

  @override
  String get atPickupLocation => 'Am Abholort';

  @override
  String get atDropoffLocation => 'Am Lieferort';

  @override
  String get orderId => 'Auftrags-ID';

  @override
  String get customer => 'Kunde';

  @override
  String get itemsOrdered => 'Artikel';

  @override
  String get callCustomer => 'Kunden anrufen';

  @override
  String get distance => 'Entfernung';

  @override
  String get estimatedTime => 'Geschätzte Zeit';

  @override
  String get yourDistanceTo => 'Ihre Entfernung zu';

  @override
  String get km => 'km';

  @override
  String get min => 'Min';

  @override
  String get startNavigation => 'Navigation starten';

  @override
  String get arrivedAtPickup => 'Am Abholort angekommen';

  @override
  String get startDelivery => 'Lieferung starten';

  @override
  String get arrivedAtDropoff => 'Am Lieferort angekommen';

  @override
  String get completeOrder => 'Auftrag abschließen';

  @override
  String get markAsDelivered => 'Als geliefert markieren';

  @override
  String get acceptOrderConfirmation =>
      'Sind Sie sicher, dass Sie diesen Auftrag annehmen möchten?';

  @override
  String get rejectOrderConfirmation =>
      'Sind Sie sicher, dass Sie diesen Auftrag ablehnen möchten?';

  @override
  String get startDeliveryConfirmation =>
      'Bestätigen Sie, dass Sie den Auftrag abgeholt haben und die Lieferung beginnen?';

  @override
  String get arrivedAtDropoffConfirmation =>
      'Bestätigen Sie, dass Sie am Lieferort angekommen sind?';

  @override
  String get completeOrderConfirmation =>
      'Bestätigen Sie, dass Sie diese Lieferung abgeschlossen haben?';

  @override
  String get updatingStatus => 'Status wird aktualisiert...';

  @override
  String get tip => 'Trinkgeld';

  @override
  String get earnings_label => 'Einnahmen';

  @override
  String get deliveryFee => 'Liefergebühr';

  @override
  String get driverDeliveryFee => 'Fahrer-Liefergebühr';

  @override
  String get requiredVehicle => 'Erforderliches Fahrzeug';

  @override
  String get packageDetails => 'Paketdetails';

  @override
  String get packageSize => 'Größe';

  @override
  String get packageWeight => 'Gewicht';

  @override
  String get packageContents => 'Inhalt';

  @override
  String get rideDetails => 'Fahrtdetails';

  @override
  String get deliveryInstructions => 'Hinweise';

  @override
  String get typeDetailsUnavailable =>
      'Weitere Details erscheinen, sobald sie von der Disposition bereitgestellt werden.';

  @override
  String get headToPassenger => 'Zum Fahrgast fahren';

  @override
  String get passengerDroppedOff => 'Fahrgast abgesetzt';

  @override
  String get completeRide => 'Fahrt abschließen';

  @override
  String get acceptRide => 'Fahrt annehmen';

  @override
  String get acceptShippingOrder => 'Sendung annehmen';

  @override
  String get total => 'Gesamt';

  @override
  String get currentOrders => 'Aktuelle Aufträge';

  @override
  String get orderHistory => 'Auftragsverlauf';

  @override
  String get noOrdersYet => 'Noch keine Aufträge';

  @override
  String get noActiveOrders => 'Keine aktiven Aufträge';

  @override
  String get waitingForOrders => 'Warten auf neue Aufträge...';

  @override
  String get totalOrders => 'Gesamte Aufträge';

  @override
  String get totalEarnings => 'Gesamteinnahmen';

  @override
  String get avgTripTime => 'Durchschn. Fahrzeit';

  @override
  String get completionRate => 'Abschlussrate';

  @override
  String get rating => 'Bewertung';

  @override
  String get todayEarnings => 'Einnahmen heute';

  @override
  String get weeklyEarnings => 'Wöchentliche Einnahmen';

  @override
  String get monthlyEarnings => 'Monatliche Einnahmen';

  @override
  String get lastMonthEarnings => 'Einnahmen letzten Monat';

  @override
  String get viewPayslips => 'Gehaltsabrechnungen anzeigen';

  @override
  String get payslipsSentEmail =>
      'Gehaltsabrechnungen werden per E-Mail gesendet';

  @override
  String get settings => 'Einstellungen';

  @override
  String get language => 'Sprache';

  @override
  String get english => 'Englisch';

  @override
  String get german => 'Deutsch';

  @override
  String get french => 'Französisch';

  @override
  String get arabic => 'Arabisch';

  @override
  String get luxembourgish => 'Luxemburgisch';

  @override
  String get italian => 'Italienisch';

  @override
  String get dutch => 'Niederländisch';

  @override
  String get swedish => 'Schwedisch';

  @override
  String get norwegian => 'Norwegisch';

  @override
  String get danish => 'Dänisch';

  @override
  String get finnish => 'Finnisch';

  @override
  String get theme => 'Design';

  @override
  String get lightMode => 'Heller Modus';

  @override
  String get darkMode => 'Dunkler Modus';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get notifications => 'Benachrichtigungen';

  @override
  String get orderNotifications => 'Auftragsbenachrichtigungen';

  @override
  String get promotionalNotifications => 'Werbebenachrichtigungen';

  @override
  String get soundEnabled => 'Ton aktiviert';

  @override
  String get vibrationEnabled => 'Vibration aktiviert';

  @override
  String get notificationSoundRepeats => 'Benachrichtigungston wiederholen';

  @override
  String notificationSoundRepeatsEnabledDesc(int count) {
    return 'Spielt den Signalton $count Mal f?r jede Benachrichtigung ab.';
  }

  @override
  String get notificationSoundRepeatsDisabledDesc =>
      'Aktivieren Sie zuerst den Ton, um festzulegen, wie oft das Signal wiederholt wird.';

  @override
  String get notificationSoundRepeatsPickerDesc =>
      'W?hlen Sie, wie oft der Signalton f?r jede Benachrichtigung wiederholt werden soll.';

  @override
  String get notificationRepeatTime => '1 Mal';

  @override
  String notificationRepeatTimes(int count) {
    return '$count Mal';
  }

  @override
  String get noNotifications => 'Noch keine Benachrichtigungen';

  @override
  String get noNotificationsDesc =>
      'Ihre Benachrichtigungen werden hier angezeigt';

  @override
  String get today => 'Heute';

  @override
  String get yesterday => 'Gestern';

  @override
  String get earlier => 'Früher';

  @override
  String get markAllRead => 'Alle als gelesen markieren';

  @override
  String get clearAll => 'Alle löschen';

  @override
  String get newOrderReceived => 'Neuer Auftrag erhalten';

  @override
  String get orderAcceptedNotif => 'Auftrag erfolgreich angenommen';

  @override
  String get orderDeliveredNotif => 'Auftrag erfolgreich geliefert';

  @override
  String get earningsReceived => 'Einnahmen erhalten';

  @override
  String get weeklyReportReady => 'Wochenbericht ist bereit';

  @override
  String get accountUpdated => 'Konto aktualisiert';

  @override
  String get account => 'Konto';

  @override
  String get editProfile => 'Profil bearbeiten';

  @override
  String get currentAddress => 'Aktuelle Adresse';

  @override
  String get editAddress => 'Adresse bearbeiten';

  @override
  String get saveAddress => 'Adresse speichern';

  @override
  String get noAddressAdded => 'Noch keine Adresse hinzugefügt';

  @override
  String get addressUpdatedSuccessfully => 'Adresse erfolgreich aktualisiert';

  @override
  String get failedToUpdateAddress =>
      'Adresse konnte nicht aktualisiert werden';

  @override
  String get changePassword => 'Passwort ändern';

  @override
  String get privacyPolicy => 'Datenschutzrichtlinie';

  @override
  String get termsOfService => 'Nutzungsbedingungen';

  @override
  String get helpSupport => 'Hilfe & Support';

  @override
  String get contactUs => 'Kontaktieren Sie uns';

  @override
  String get logout => 'Abmelden';

  @override
  String get logoutConfirm =>
      'Sind Sie sicher, dass Sie sich abmelden möchten?';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountConfirm =>
      'Sind Sie sicher, dass Sie Ihr Konto löschen möchten? Diese Aktion kann nicht rückgängig gemacht werden.';

  @override
  String get networkError =>
      'Netzwerkfehler. Bitte überprüfen Sie Ihre Verbindung.';

  @override
  String get somethingWentWrong =>
      'Etwas ist schief gelaufen. Bitte versuchen Sie es erneut.';

  @override
  String get sessionExpired =>
      'Sitzung abgelaufen. Bitte melden Sie sich erneut an.';

  @override
  String get locationPermissionDenied => 'Standortberechtigung verweigert';

  @override
  String get enableLocationServices =>
      'Bitte aktivieren Sie die Standortdienste, um fortzufahren';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get goodMorning => 'Guten Morgen';

  @override
  String get goodAfternoon => 'Guten Tag';

  @override
  String get goodEvening => 'Guten Abend';

  @override
  String get locationRequired => 'Standort erforderlich';

  @override
  String get enableLocationAccess =>
      'Aktivieren Sie den Standortzugriff, um Bestellungen zu erhalten.';

  @override
  String get enable => 'Aktivieren';

  @override
  String get pleaseEnableLocationInSettings =>
      'Bitte aktivieren Sie den Standort in den Einstellungen.';

  @override
  String get backgroundLocationTitle => 'Standort im Hintergrund zulassen';

  @override
  String get backgroundLocationMessage =>
      'Damit TaybGo Ihren Standort auch im Hintergrund senden kann, öffnen Sie bitte die Einstellungen und wählen Sie „Immer zulassen“.';

  @override
  String get gpsDisabled => 'GPS deaktiviert';

  @override
  String get pleaseEnableGps =>
      'Bitte aktivieren Sie GPS, um Bestellungen zu erhalten.';

  @override
  String get failedToUpdateStatus => 'Status konnte nicht aktualisiert werden';

  @override
  String get ok => 'OK';

  @override
  String get accountUnderReview => 'Konto wird überprüft';

  @override
  String get accountBeingVerified =>
      'Ihr Konto wird überprüft. Sie werden benachrichtigt, wenn es genehmigt ist.';

  @override
  String get receivingOrders => 'Bestellungen empfangen';

  @override
  String get goOnlineToStart => 'Online gehen, um zu starten';

  @override
  String get noRecentOrders => 'Keine aktuellen Bestellungen';

  @override
  String get headToPickup => 'Zur Abholung fahren';

  @override
  String get onTheWay => 'Unterwegs';

  @override
  String get atDelivery => 'Bei der Lieferung';

  @override
  String get continueText => 'Fortfahren';

  @override
  String get week => 'Woche';

  @override
  String get month => 'Monat';

  @override
  String get avgPerOrder => 'Durchschn./Bestellung';

  @override
  String get allTime => 'Gesamt';

  @override
  String get noEarningsData => 'Keine Einnahmedaten';

  @override
  String get completeOrdersToSeeEarnings =>
      'Schließen Sie Bestellungen ab, um Ihre Einnahmen zu sehen';

  @override
  String get verified => 'Verifiziert';

  @override
  String get approved => 'Genehmigt';

  @override
  String joinedOn(Object date) {
    return 'Beigetreten $date';
  }

  @override
  String get driver => 'Fahrer';

  @override
  String get knowledgeBase => 'Wissensdatenbank';

  @override
  String get searchForHelp => 'Nach Hilfe suchen...';

  @override
  String get noArticlesFound => 'Keine Artikel gefunden';

  @override
  String get tryDifferentSearch => 'Versuchen Sie einen anderen Suchbegriff';

  @override
  String get noCategoriesAvailable => 'Keine Kategorien verfügbar';

  @override
  String articlesCount(int count) {
    return '$count Artikel';
  }

  @override
  String get articleNotFound => 'Artikel nicht gefunden';

  @override
  String get wasArticleHelpful => 'War dieser Artikel hilfreich?';

  @override
  String get thankYouFeedback => 'Vielen Dank für Ihr Feedback!';

  @override
  String get willImproveArticle => 'Wir werden diesen Artikel verbessern.';

  @override
  String get relatedArticles => 'Verwandte Artikel';

  @override
  String get kbTip => 'Tipp';

  @override
  String get kbWarning => 'Warnung';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get article => 'Artikel';

  @override
  String get browseKnowledgeBase => 'Wissensdatenbank durchsuchen';

  @override
  String sectionsCount(int count) {
    return '$count Abschnitte';
  }

  @override
  String minRead(int count) {
    return '$count Min. Lesezeit';
  }

  @override
  String get tourAccountUnderReviewTitle => 'Konto wird überprüft';

  @override
  String get tourAccountUnderReviewDesc =>
      'Ihr Konto wird verifiziert. Sie können die App erkunden, während Sie auf die Genehmigung warten.';

  @override
  String get tourGoOnlineTitle => 'Online gehen, um Bestellungen zu erhalten';

  @override
  String get tourGoOnlineDesc =>
      'Schalten Sie diesen Schalter um, wenn Sie bereit sind, Lieferungen anzunehmen. Sie können jederzeit offline gehen.';

  @override
  String get tourDailyStatsTitle => 'Ihre Tagesstatistiken';

  @override
  String get tourDailyStatsDesc =>
      'Verfolgen Sie hier Ihre Bestellungen, Einnahmen und Bewertungen. Die Statistiken werden in Echtzeit aktualisiert.';

  @override
  String get tourNewOrderTitle => 'Neue Bestellung eingegangen!';

  @override
  String get tourNewOrderDesc =>
      'So erscheinen neue Bestellungen. Überprüfen Sie Abholung, Zustellung, Entfernung und Bezahlung.';

  @override
  String get tourOrdersTabTitle => 'Bestellungen-Tab';

  @override
  String get tourOrdersTabDesc =>
      'Wechseln Sie zwischen aktuellen Bestellungen und dem Bestellverlauf.';

  @override
  String get tourTotalEarningsTitle => 'Ihre Gesamteinnahmen';

  @override
  String get tourTotalEarningsDesc =>
      'Verfolgen Sie hier alle Ihre Einnahmen – Grundlohn, Trinkgeld und Boni.';

  @override
  String get tourEarningsBreakdownTitle => 'Einnahmenübersicht';

  @override
  String get tourEarningsBreakdownDesc =>
      'Sehen Sie Ihre Gesamtbestellungen und die durchschnittlichen Einnahmen pro Bestellung.';

  @override
  String get tourRouteDetailsTitle => 'Routendetails';

  @override
  String get tourRouteDetailsDesc =>
      'Sehen Sie die vollständige Abhol- und Zustellroute mit Adressen, Entfernung und geschätzter Zeit.';

  @override
  String get tourYourEarningsTitle => 'Ihre Einnahmen';

  @override
  String get tourYourEarningsDesc =>
      'Sehen Sie die vollständige Aufschlüsselung – Liefergebühr, Trinkgeld und Gesamtauszahlung.';

  @override
  String get tourNavActionsTitle => 'Navigation & Aktionen';

  @override
  String get tourNavActionsDesc =>
      'Navigieren Sie zur Abholung/Zustellung oder aktualisieren Sie den Bestellstatus während der Fahrt.';

  @override
  String get tourTurnByTurnTitle => 'Schritt-für-Schritt-Navigation';

  @override
  String get tourTurnByTurnDesc =>
      'Folgen Sie den Echtzeitanweisungen zu Ihrem Abhol- oder Zustellort.';

  @override
  String get tourTripControlsTitle => 'Fahrtsteuerung';

  @override
  String get tourTripControlsDesc =>
      'Wechseln Sie zwischen Abhol- und Zustellrouten, sehen Sie Zieldetails und Einnahmen.';

  @override
  String get tourUpdateStatusTitle => 'Status aktualisieren';

  @override
  String get tourUpdateStatusDesc =>
      'Tippen Sie, um wichtige Meilensteine zu markieren – Unterwegs, Zugestellt oder Abgeschlossen.';

  @override
  String get tourAppSettingsTitle => 'App-Einstellungen';

  @override
  String get tourAppSettingsDesc =>
      'Ändern Sie Ihre Sprache, Ihr Design und greifen Sie auf die Wissensdatenbank zu.';

  @override
  String get tourKnowledgeBaseTitle => 'Wissensdatenbank';

  @override
  String get tourKnowledgeBaseDesc =>
      'Durchsuchen Sie Schritt-für-Schritt-Anleitungen, Tipps und Antworten auf häufige Fragen.';

  @override
  String get tourSkipBtn => 'Überspringen';

  @override
  String get tourBackBtn => 'Zurück';

  @override
  String get tourNextBtn => 'Weiter';

  @override
  String get tourDoneBtn => 'Fertig';

  @override
  String get tourWelcomeTitle => 'Willkommen bei TaybGo!';

  @override
  String get tourWelcomeDesc =>
      'Machen Sie eine kurze Tour, um die App kennenzulernen';

  @override
  String get tourSkipForNow => 'Erstmal überspringen';

  @override
  String get tourStartBtn => 'Tour starten';

  @override
  String get tourCompleteTitle => 'Tour abgeschlossen!';

  @override
  String get tourCompleteDesc =>
      'Sie sind bereit, Bestellungen anzunehmen und mit TaybGo zu verdienen!';

  @override
  String get tourBrowseKb => 'Wissensdatenbank durchsuchen';

  @override
  String get tourGetStarted => 'Loslegen';

  @override
  String get selectCountry => 'Land auswählen';

  @override
  String get searchCountry => 'Land suchen...';

  @override
  String get secure => 'Sicher';

  @override
  String get wellSendVerificationCode =>
      'Wir senden Ihnen einen Bestätigungscode';

  @override
  String get byConsentTerms =>
      'Mit dem Fortfahren stimmen Sie unseren AGB und Datenschutzrichtlinien zu';

  @override
  String get otpSentSuccessfully => 'Bestätigungscode erfolgreich gesendet';

  @override
  String resendIn(int seconds) {
    return 'Erneut senden in ${seconds}s';
  }

  @override
  String get resendCode => 'Code erneut senden';

  @override
  String get verify => 'Bestätigen';

  @override
  String get tellUsAboutYourself => 'Erzählen Sie uns von sich';

  @override
  String get basicInfoSubtitle =>
      'Wir benötigen einige grundlegende Informationen zur Einrichtung Ihres Fahrerkontos';

  @override
  String get enterYourFullName => 'Geben Sie Ihren vollständigen Namen ein';

  @override
  String get notAvailable => 'Nicht verfügbar';

  @override
  String get verifiedViaOtp => 'Per OTP verifiziert';

  @override
  String get selectYourVehicle => 'Wählen Sie Ihr Fahrzeug';

  @override
  String get vehicleStepSubtitle =>
      'Wählen Sie den Fahrzeugtyp, den Sie für Lieferungen verwenden';

  @override
  String get chooseYourServices => 'Wählen Sie Ihre Dienste';

  @override
  String get servicesStepSubtitle =>
      'Wählen Sie die Lieferarten, die Sie annehmen möchten';

  @override
  String get deliverFoodDesc => 'Essen von Restaurants liefern';

  @override
  String get deliverPackagesDesc => 'Pakete und Sendungen liefern';

  @override
  String get transportPassengersDesc => 'Passagiere transportieren';

  @override
  String get changeServiceLater =>
      'Sie können Ihre Dienstpräferenzen später in den Einstellungen ändern';

  @override
  String get back => 'Zurück';

  @override
  String get completeRegistration => 'Registrierung abschließen';

  @override
  String get pleaseEnterYourName => 'Bitte geben Sie Ihren Namen ein';

  @override
  String get pleaseSelectService =>
      'Bitte wählen Sie mindestens einen Diensttyp';

  @override
  String get pleaseUploadDriversLicense =>
      'Bitte laden Sie Ihren Führerschein hoch';

  @override
  String get pleaseUploadNationalId =>
      'Bitte laden Sie Ihren Personalausweis hoch';

  @override
  String pleaseUploadDocument(Object documentName) {
    return 'Bitte laden Sie $documentName hoch';
  }

  @override
  String get registrationFailed =>
      'Registrierung fehlgeschlagen. Bitte versuchen Sie es erneut.';

  @override
  String get stepPersonal => 'Persönlich';

  @override
  String get stepVehicle => 'Fahrzeug';

  @override
  String get stepServices => 'Dienste';

  @override
  String applicationStepProgress(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String applicationNextStep(String step) {
    return 'Weiter: $step';
  }

  @override
  String get ecoFriendlyOption => 'Umweltfreundliche Option';

  @override
  String get fastAndAgile => 'Schnell und wendig';

  @override
  String get mostVersatile => 'Am vielseitigsten';

  @override
  String get largeDeliveries => 'Große Lieferungen';

  @override
  String get deleteDataWarning =>
      'Dadurch werden alle Ihre Daten dauerhaft gelöscht, einschließlich Profil, Bewertungen und Bestellverlauf.';

  @override
  String get finalConfirmation => 'Letzte Bestätigung';

  @override
  String get finalDeleteWarning =>
      'Sind Sie absolut sicher? Diese Aktion ist unwiderruflich und Sie verlieren alle Ihre Daten.';

  @override
  String get deleteMyAccount => 'Mein Konto löschen';

  @override
  String get deletingAccount => 'Konto wird gelöscht...';

  @override
  String get accountDeletedSuccessfully => 'Konto erfolgreich gelöscht';

  @override
  String failedToDeleteAccount(String error) {
    return 'Konto konnte nicht gelöscht werden: $error';
  }

  @override
  String get justNow => 'Gerade eben';

  @override
  String minutesAgo(int minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String hoursAgo(int hours) {
    return 'vor $hours Std.';
  }

  @override
  String daysAgo(int days) {
    return 'vor $days Tagen';
  }

  @override
  String get clearAllNotificationsConfirm =>
      'Sind Sie sicher, dass Sie alle Benachrichtigungen löschen möchten?';

  @override
  String get failedToLoadNotifications =>
      'Benachrichtigungen konnten nicht geladen werden';

  @override
  String get calculatingRoute => 'Route wird berechnet...';

  @override
  String get orderNotFound => 'Bestellung nicht gefunden';

  @override
  String get goBack => 'Zurück';

  @override
  String get gpsUnavailableTapRetry =>
      'GPS nicht verfügbar. Tippen zum Wiederholen.';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get fetchingLocation => 'Standort wird ermittelt...';

  @override
  String secondsAgo(int seconds) {
    return 'vor ${seconds}s';
  }

  @override
  String get subtotal => 'Zwischensumme';

  @override
  String get orderType => 'Typ';

  @override
  String get created => 'Erstellt';

  @override
  String get accepted => 'Angenommen';

  @override
  String get completed => 'Abgeschlossen';

  @override
  String get orderPaid => 'Bezahlt';

  @override
  String get orderPaidDescription => 'Kein Bargeld einzuziehen';

  @override
  String get collectCash => 'Bargeld kassieren';

  @override
  String get collectCashReminder =>
      'Vergessen Sie nicht, die Zahlung vom Kunden einzuziehen';

  @override
  String collectCashAmountReminder(String amount) {
    return 'Kassiere vor Abschluss $amount vom Kunden ein.';
  }

  @override
  String get locationPermissionLostWhileOnline =>
      'Standortzugriff ist deaktiviert. Sie erhalten keine Bestellungen, bis er aktiviert ist.';

  @override
  String get batteryOptimizationTitle => 'Akkuoptimierung deaktivieren';

  @override
  String get batteryOptimizationMessage =>
      'Damit der Live-Standort im Hintergrund aktiv bleibt, stellen Sie TaybGo Driver in den Android-Einstellungen auf uneingeschränkte Akkunutzung.';

  @override
  String get batteryOptimizationBannerMessage =>
      'Die Akkuoptimierung kann den Live-Standort pausieren, wenn Sie online sind. Stellen Sie TaybGo Driver auf uneingeschränkte Akkunutzung.';

  @override
  String get profileUpdatedSuccessfully => 'Profil erfolgreich aktualisiert';

  @override
  String get failedToUpdateProfile => 'Profil konnte nicht aktualisiert werden';

  @override
  String get supportTickets => 'Support-Tickets';

  @override
  String get supportFilterAll => 'Alle';

  @override
  String get supportFilterOpen => 'Offen';

  @override
  String get supportFilterInProgress => 'In Bearbeitung';

  @override
  String get supportFilterClosed => 'Geschlossen';

  @override
  String get supportStatusOpen => 'Offen';

  @override
  String get supportStatusInProgress => 'In Bearbeitung';

  @override
  String get supportStatusClosed => 'Geschlossen';

  @override
  String get supportPriorityLow => 'Niedrig';

  @override
  String get supportPriorityMedium => 'Mittel';

  @override
  String get supportPriorityHigh => 'Hoch';

  @override
  String get supportNoTickets => 'Noch keine Tickets';

  @override
  String get supportNoTicketsDesc =>
      'Erstellen Sie ein Ticket, wenn Sie Hilfe benötigen';

  @override
  String get supportCreateTicket => 'Ticket erstellen';

  @override
  String get supportTicketCreated => 'Ticket erfolgreich erstellt';

  @override
  String get supportRelatedOrder => 'Zugehörige Bestellung';

  @override
  String get supportSubject => 'Betreff';

  @override
  String get supportSubjectHint => 'Kurze Beschreibung Ihres Problems';

  @override
  String get supportSubjectRequired => 'Betreff ist erforderlich';

  @override
  String get supportMessage => 'Nachricht';

  @override
  String get supportMessageHint => 'Beschreiben Sie Ihr Problem im Detail...';

  @override
  String get supportMessageRequired => 'Nachricht ist erforderlich';

  @override
  String get supportSubmitTicket => 'Ticket absenden';

  @override
  String get supportSelectOrder => 'Bestellung auswählen (optional)';

  @override
  String get supportNoOrder => 'Keine bestimmte Bestellung';

  @override
  String get supportTicketDetail => 'Ticket-Details';

  @override
  String get supportNoMessages => 'Noch keine Nachrichten';

  @override
  String get supportTypeMessage => 'Nachricht eingeben...';

  @override
  String get supportTicketClosed => 'Dieses Ticket ist geschlossen';

  @override
  String get enterAge => 'Geburtsdatum auswählen';

  @override
  String get carSize => 'Fahrzeugklasse';

  @override
  String get selectCarSize => 'Fahrzeugklasse auswählen';

  @override
  String get carSizeX => 'Standard (X)';

  @override
  String get carSizeComfort => 'Comfort';

  @override
  String get carSizeXL => 'XL';

  @override
  String get carSizeBlack => 'Black';

  @override
  String get vehicleMake => 'Fahrzeugmarke';

  @override
  String get enterVehicleMake => 'z. B. Toyota, BMW';

  @override
  String get enterVehicleModel => 'z. B. Corolla, 3er';

  @override
  String get enterVehiclePlateNumber => 'z. B. B-AB 1234';

  @override
  String get enterVehicleColor => 'z. B. Weiß, Schwarz';

  @override
  String get enterVehicleYear => 'z. B. 2020';

  @override
  String get selectVehicleYear => 'Baujahr auswählen';

  @override
  String get vehicleDetailsTitle => 'Fahrzeugdetails';

  @override
  String get vehicleDetailsSubtitle => 'Erzähle uns mehr über dein Fahrzeug';

  @override
  String get stepDetails => 'Details';

  @override
  String get stepDocuments => 'Dokumente';

  @override
  String get documentsTitle => 'Dokumente hochladen';

  @override
  String get documentsSubtitle =>
      'Lade alle erforderlichen Dokumente hoch, um deine Bewerbung abzuschließen';

  @override
  String get tapToUpload => 'Zum Hochladen tippen';

  @override
  String get uploadingFile => 'Wird hochgeladen...';

  @override
  String get uploadFailed => 'Upload fehlgeschlagen. Zum Wiederholen tippen.';

  @override
  String get uploaded => 'Hochgeladen';

  @override
  String get changePhoto => 'Ändern';

  @override
  String get camera => 'Kamera';

  @override
  String get gallery => 'Galerie';

  @override
  String get file => 'Datei';

  @override
  String get pleaseEnterAge => 'Bitte wähle dein Geburtsdatum aus';

  @override
  String get invalidAge => 'Fahrer müssen zwischen 18 und 80 Jahre alt sein';

  @override
  String get pleaseSelectCarSize => 'Bitte wähle eine Fahrzeugklasse aus';

  @override
  String get pleaseEnterPlateNumber => 'Bitte gib dein Kfz-Kennzeichen ein';

  @override
  String get pleaseEnterVehicleColor => 'Bitte gib deine Fahrzeugfarbe ein';

  @override
  String get pleaseEnterVehicleMake => 'Bitte gib deine Fahrzeugmarke ein';

  @override
  String get pleaseEnterVehicleModel => 'Bitte gib dein Fahrzeugmodell ein';

  @override
  String get pleaseEnterVehicleYear =>
      'Bitte gib das Baujahr deines Fahrzeugs ein';

  @override
  String get invalidVehicleYear => 'Bitte wähle ein gültiges Baujahr aus';

  @override
  String get dropOrder => 'Auftrag abgeben';

  @override
  String get dropOrderDescription =>
      'Diesen angenommenen Auftrag an die Vermittlung zurückgeben, damit ein anderer Fahrer ihn übernehmen kann.';

  @override
  String get dropOrderConfirmation =>
      'Möchtest du diesen Auftrag wirklich abgeben? Er wird aus deinen aktiven Aufträgen entfernt.';

  @override
  String get dropOrderWarning =>
      'Diese Aktion ist nur vor der Abholung verfügbar.';

  @override
  String get keepOrder => 'Auftrag behalten';

  @override
  String get orderDroppedSuccessfully => 'Auftrag an Vermittlung zurückgegeben';

  @override
  String get failedToDropOrder =>
      'Auftrag konnte nicht abgegeben werden. Bitte erneut versuchen.';

  @override
  String get orderAlreadyTaken =>
      'Dieser Auftrag wurde bereits von einem anderen Fahrer angenommen';

  @override
  String get orderSuggestionExpired => 'Dieses Auftragsangebot ist abgelaufen';

  @override
  String get failedToAcceptOrder =>
      'Auftrag konnte nicht angenommen werden. Bitte erneut versuchen.';

  @override
  String get failedToRejectOrder => 'Auftrag konnte nicht abgelehnt werden';

  @override
  String get changelog => 'Änderungsprotokoll';

  @override
  String get changelogTitle => 'Was ist neu?';

  @override
  String get changelogSubtitle =>
      'Ein kurzer Überblick über die neuesten Verbesserungen in TaybGo Driver.';

  @override
  String get changelogCurrent => 'Aktuell';

  @override
  String get changelogBuild => 'Build';

  @override
  String get changelogReleased => 'Veröffentlicht';

  @override
  String get changelogReleaseNotes => 'Versionshinweise';

  @override
  String get changelogHighlights => 'Highlights';

  @override
  String get changelogFixes => 'Fehlerbehebungen';

  @override
  String get changelogImprovements => 'Verbesserungen';

  @override
  String get changelogStability => 'Stabilität';

  @override
  String get changelogPlatform => 'Plattform';

  @override
  String get changelogRelease => 'Veröffentlichung';

  @override
  String get changelogDateAug24 => '24. August 2026';

  @override
  String get changelogVersion101618WebPlaces =>
      'Die Adress-Autovervollständigung im Web nutzt jetzt die unterstützte Google Maps JavaScript API mit Kompatibilitäts-Fallback für bestehende Google Places-Projekte.';

  @override
  String get changelogVersion101618AddressConfig =>
      'Die Google Places-Konfiguration ist zentralisiert und wird über die Build-Umgebung bereitgestellt, ohne den Schlüssel im Driver-Quellcode zu duplizieren.';

  @override
  String get changelogVersion101618ReleaseGuard =>
      'Android-Release-Builds blockieren jetzt fehlende oder fehlerhafte Places-Konfigurationen, bevor ein unbrauchbares APK oder App Bundle erstellt wird.';

  @override
  String get changelogVersion101618Release =>
      'TaybGo Driver Version 1.0.16+18 veröffentlicht.';

  @override
  String get changelogVersion101517Authentication =>
      'Die Fahrer-Anmeldung folgt jetzt der Live-Backend-Richtlinie und nutzt automatisch Passwort oder OTP, je nach Rollenkonfiguration.';

  @override
  String get changelogVersion101517Password =>
      'Sichere Passwort-Anmeldung für Fahrerkonten hinzugefügt, während rollenbasierter OTP-Support weiterhin verfügbar bleibt.';

  @override
  String get changelogVersion101517Updates =>
      'Bildschirm für erforderliche Updates hinzugefügt, damit veraltete App-Versionen direkt auf die Aktualisierung hingewiesen werden.';

  @override
  String get changelogVersion101517Legal =>
      'Links zu Nutzungsbedingungen und Datenschutz stammen jetzt aus der öffentlichen App-Konfiguration und lassen sich ohne App-Update anpassen.';

  @override
  String get changelogVersion101517Reliability =>
      'Fehlerbehandlung, Konfigurations-Fallback, Start-Timeouts, Validierungsfeedback und das Login-Layout auf kleinen Bildschirmen verbessert.';

  @override
  String get changelogVersion101517Release =>
      'TaybGo Driver Version 1.0.15+17 veröffentlicht.';

  @override
  String get changelogDateAug20 => '20. August 2026';

  @override
  String get changelogVersion101416ApplicationFlow =>
      'Die Fahrerbewerbung wurde in fünf klare Schritte mit besserem Fortschritt, strukturierten Abschnitten, Hilfetexten und direkter Validierung überarbeitet.';

  @override
  String get changelogVersion101416Address =>
      'Adresseingabe bei der Registrierung auf Google Places-Suche mit klarer Zusammenfassung, vollständigen Adressdaten, Koordinaten und strengerer Prüfung umgestellt.';

  @override
  String get changelogVersion101416ProfileAddress =>
      'Profil bearbeiten zeigt die gespeicherte Adresse kompakt mit direktem Wechsel zum dedizierten Google Places-Editor an.';

  @override
  String get changelogVersion101416Vehicle =>
      'Vollständige Fahrzeugdaten wiederhergestellt und die Baujahr-Auswahl (ab 1960) in Registrierung und Profilbearbeitung ergänzt.';

  @override
  String get changelogVersion101416Documents =>
      'Darstellung erforderlicher Dokumente, Upload-Status und Registrierungs-Fehlermeldungen verbessert.';

  @override
  String get changelogVersion101416DriverFee =>
      'Eingehende Aufträge zeigen jetzt die Fahrer-Liefergebühr statt der Kundensumme; bezahlte Aufträge zeigen nur diese Gebühr, unbezahlte zusätzlich den einzukassierenden Betrag.';

  @override
  String get changelogVersion101416OrderTypes =>
      'Typgerechte Ansichten für Essen, Versand und Taxi inklusive Paket-, Fahrzeug-, Klassen-, Hinweis- und Statusdetails ergänzt.';

  @override
  String get changelogVersion101416History =>
      'Filter für Essen, Versand und Taxi sowie klarere Badges in der Auftragshistorie hinzugefügt.';

  @override
  String get changelogVersion101416Earnings =>
      'Startseiten- und Einnahmenübersichten mit Fahrer-Einnahmedaten verbunden, „Gesamter Zeitraum“ als Standard gesetzt und Datums-/Typfilter ergänzt.';

  @override
  String get changelogVersion101416Reliability =>
      'Aktualisierung angenommener Aufträge, Detail-Laden aktiver Aufträge, API-Statusbehandlung und Fallbacks verbessert.';

  @override
  String get changelogVersion101416Release =>
      'Fahrer-App Version 1.0.14+16 veröffentlicht.';

  @override
  String get changelogDateAug9 => '9. August 2026';

  @override
  String get changelogDateAug11 => '11. August 2026';

  @override
  String get changelogVersion1013Address =>
      'Optionale strukturierte Fahreradressen mit Koordinaten und vollständigen Adressdetails wurden bei Registrierung und Profilbearbeitung hinzugefügt.';

  @override
  String get changelogVersion1013Status =>
      'Adressänderungen allein verwenden jetzt partielle PATCH-Anfragen und erhalten den Status eines genehmigten Fahrers.';

  @override
  String get changelogVersion1013Release =>
      'Fahrer-App Version 1.0.13+15 veröffentlicht.';

  @override
  String get changelogDateMay31 => '31. Mai 2026';

  @override
  String get changelogDateMay24 => '24. Mai 2026';

  @override
  String get changelogDateMay13 => '13. Mai 2026';

  @override
  String get changelogDateMay11 => '11. Mai 2026';

  @override
  String get changelogCurrentTaxi =>
      'Die Auswahl des Taxidienstes wurde auf Autofahrer beschränkt; Fahrradfahrer können ihn bei Registrierung und Profilbearbeitung nicht mehr aktivieren.';

  @override
  String get changelogVersion1113Upload =>
      'Der Speicherverbrauch bei Web-Uploads wurde reduziert, damit Dokumentuploads auf leistungsschwächeren Geräten zuverlässiger funktionieren.';

  @override
  String get changelogCurrentChangelog =>
      'Ein lokalisiertes, aufklappbares Änderungsprotokoll mit Versionshistorie, Buildnummern, Daten und Versionshinweisen wurde zum Profil hinzugefügt.';

  @override
  String get changelogVersion1113Version =>
      'App-Version und Veröffentlichungsdatum werden jetzt auf dem Anmeldebildschirm und im Web-Startbildschirm angezeigt.';

  @override
  String get changelogCurrentRelease =>
      'Die App wurde auf Version 1.0.12+14 mit den neuesten Verbesserungen der Fahrer-App aktualisiert.';

  @override
  String get changelogVersion1113Release =>
      'Der Play-Store-Build wurde auf Version 1.0.11+13 (Versionscode 13) aktualisiert.';

  @override
  String get changelogVersion1112Release =>
      'Die Fahrer-App wurde in Version 1.0.11+12 veröffentlicht und ihre Veröffentlichungsmetadaten wurden hinterlegt.';

  @override
  String get changelogVersion1011Documents =>
      'Eine Prüfung der erforderlichen Dokumente für Autofahrer wurde hinzugefügt.';

  @override
  String get changelogVersion1011Uploads =>
      'Erforderliche Dokumente werden deutlicher markiert und der Upload-Status wurde verbessert.';

  @override
  String get changelogVersion1011Feedback =>
      'Validierung und Fehlermeldungen beim Speichern von Profiländerungen wurden verbessert.';

  @override
  String get changelogVersion1011Release =>
      'Die Fahrer-App wurde in Version 1.0.10+11 veröffentlicht.';

  @override
  String get changelogVersion0910Crashlytics =>
      'Crashlytics-Berichte für schwerwiegende Fehler in Release-Builds wurden hinzugefügt.';

  @override
  String get changelogVersion0910Notifications =>
      'Benachrichtigungsabläufe, Duplikaterkennung und die Verarbeitung von Bestellbenachrichtigungen wurden verbessert.';

  @override
  String get changelogVersion0910Platform =>
      'Die Release-Konfiguration für Android, iOS, macOS und Web wurde mit Entwicklungs- und Produktions-Flavors aktualisiert.';

  @override
  String get changelogVersion0910Release =>
      'Die Fahrer-App wurde in Version 1.0.9+10 veröffentlicht.';

  @override
  String get notificationsAllRead => 'Alle gelesen';

  @override
  String notificationsNewCount(String count) {
    return '$count neu';
  }

  @override
  String notificationsUnreadCount(int count) {
    return '$count ungelesene Benachrichtigungen';
  }

  @override
  String get enterYourEmail => 'Geben Sie Ihre E-Mail-Adresse ein';

  @override
  String get pleaseEnterYourEmail => 'Bitte geben Sie Ihre E-Mail-Adresse ein';

  @override
  String get pleaseEnterValidEmail =>
      'Bitte geben Sie eine gültige E-Mail-Adresse ein';

  @override
  String get emailRequiredTitle => 'E-Mail-Adresse hinzufügen';

  @override
  String get emailRequiredMessage =>
      'Für alle TaybGo-Fahrer ist jetzt eine gültige E-Mail-Adresse erforderlich. Bitte fügen Sie Ihre E-Mail hinzu, um fortzufahren.';

  @override
  String get saveEmail => 'E-Mail speichern';

  @override
  String get cashToCollect => 'Bar zu kassieren';

  @override
  String cashToCollectAmount(String amount) {
    return 'Bar zu kassieren: $amount';
  }

  @override
  String get paidViaGiftCard => 'Per Geschenkkarte bezahlt';

  @override
  String get paidInFullViaWallet => 'Über Geschenkkarten-Guthaben bezahlt';

  @override
  String get ordersWillAppearHere => 'Deine Aufträge erscheinen hier';

  @override
  String get improveLiveLocationTitle => 'Live-Standort verbessern';

  @override
  String improveLiveLocationMessage(String permission) {
    return 'Du bist jetzt online. Für die zuverlässigste Auftragsvermittlung und Routenverfolgung stelle den Standortzugriff auf „$permission“.';
  }

  @override
  String get locationPermissionAlways => 'Immer';

  @override
  String get locationPermissionAllowAllTime => 'Immer zulassen';

  @override
  String get improveLiveLocationStepsIos =>
      'Öffne Einstellungen, wähle Standort und dann Immer.';

  @override
  String get improveLiveLocationStepsAndroid =>
      'Öffne App-Einstellungen, wähle Berechtigungen > Standort und dann Immer zulassen.';

  @override
  String get later => 'Später';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get pendingApprovalWhatHappensNext => 'Wie es weitergeht';

  @override
  String get pendingApprovalStepReview => 'Wir prüfen deine Bewerbung';

  @override
  String get pendingApprovalStepNotified =>
      'Du wirst bei Genehmigung benachrichtigt';

  @override
  String get pendingApprovalStepStartEarning =>
      'Starte und verdiene mit Lieferungen';

  @override
  String get selectLanguage => 'Sprache auswählen';

  @override
  String get orderIdCopied => 'Auftrags-ID kopiert';

  @override
  String get adminSupport => 'Admin-Support';

  @override
  String get navTurnLeft => 'Links abbiegen';

  @override
  String get navTurnRight => 'Rechts abbiegen';

  @override
  String get navSlightLeft => 'Leicht links abbiegen';

  @override
  String get navSlightRight => 'Leicht rechts abbiegen';

  @override
  String navTurnDirection(String direction) {
    return 'Abbiegen ($direction)';
  }

  @override
  String get navContinueStraight => 'Geradeaus weiter';

  @override
  String get navEnterRoundabout => 'In den Kreisverkehr einfahren';

  @override
  String get navArriveAtDestination => 'Ziel erreicht';

  @override
  String get navHeadTowards => 'Fahren Richtung';

  @override
  String get navContinue => 'Weiterfahren';

  @override
  String navOntoRoad(String instruction, String roadName) {
    return '$instruction auf $roadName';
  }

  @override
  String get navHeadTowardsDestination => 'Richtung Ziel fahren';

  @override
  String get couldNotGetLocation => 'Standort konnte nicht ermittelt werden';

  @override
  String get navDemoInstruction => 'Rechts abbiegen auf die Hauptstraße';

  @override
  String get generalMarket => 'General Market';

  @override
  String get orderUpdatedByStoreTitle => 'Auftrag vom Geschäft aktualisiert';

  @override
  String orderUpdatedByStoreCashNotice(String amount) {
    return 'Dieser Auftrag wurde vor der Abholung vom Geschäft aktualisiert. Kassiere $amount beim Kunden.';
  }

  @override
  String get newOfferAvailableBanner => 'Neues Lieferangebot verfügbar';

  @override
  String get viewOffer => 'Ansehen';

  @override
  String get changelogDateDec2 => '2. Dezember 2026';

  @override
  String get changelogDateOct17 => '17. Oktober 2026';

  @override
  String get changelogDateOct14 => '14. Oktober 2026';

  @override
  String get changelogVersion101923EmailGate =>
      'Gültige Fahrer-E-Mail bei Bewerbung und Profilbearbeitung vorgeschrieben, geschützt durch eine blockierende E-Mail-Prüfung auf Tabs und eigenständigen Routen.';

  @override
  String get changelogVersion101923SplitAndMarket =>
      'Allgemeiner-Markt-Badges, Bar-Einzugsbeträge nach Wallet-/Geschenkkartenabzug, Händler-Preisänderungs-Hinweise, bestätigte Lieferaktionen und synchronisierte Gebühr-+-Trinkgeld-Einnahmen hinzugefügt.';

  @override
  String get changelogVersion101923Notifications =>
      'Live-Aktualisierung von Benachrichtigungen sowie Tipp-Navigation für Bestellungen, Versandangebote, Fahrer-Verifizierungen und Support-Tickets hinzugefügt.';

  @override
  String get changelogVersion101923NavigationUx =>
      'Sichere Zurück-Navigation, manöverbasierte lokalisierte Abbiegehinweise, responsiven Support-Zugang bei ausstehender Genehmigung sowie RTL-sichere Abstände hinzugefügt.';

  @override
  String get changelogVersion101923Translations =>
      '100 % Übersetzungsparität für alle 11 unterstützten Fahrer-Sprachen erreicht.';

  @override
  String get changelogVersion101923Release =>
      'TaybGo Driver Version 1.0.19+23 veröffentlicht.';

  @override
  String get changelogVersion101822Euros =>
      'Euro einheitlich auf Startseite, Bestellposten und Gesamtsummen, Liefergebühren, Trinkgeldern, Einnahmen und Profilsummen angezeigt.';

  @override
  String get changelogVersion101822Release =>
      'TaybGo Driver Version 1.0.18+22 veröffentlicht.';

  @override
  String get changelogVersion101721Inbox =>
      'Live-Badge für ungelesene Benachrichtigungen, dauerhafte Gelesen-Synchronisierung, einheitliche Abmeldebereinigung und Benachrichtigungston-Einstellungen hinzugefügt.';

  @override
  String get changelogVersion101721Release =>
      'TaybGo Driver Version 1.0.17+21 veröffentlicht.';

  @override
  String legalConsentLabel(String terms, String privacy) {
    return 'Ich stimme den $terms und der $privacy zu.';
  }

  @override
  String get legalConsentRequired =>
      'Bitte stimmen Sie den Nutzungsbedingungen und der Datenschutzrichtlinie zu, um fortzufahren.';
}
