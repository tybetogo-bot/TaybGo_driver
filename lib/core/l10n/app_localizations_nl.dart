// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'TaybGo Chauffeur';

  @override
  String get welcome => 'Welkom';

  @override
  String get getStarted => 'Aan de slag';

  @override
  String get next => 'Volgende';

  @override
  String get skip => 'Overslaan';

  @override
  String get done => 'Klaar';

  @override
  String get cancel => 'Annuleren';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get save => 'Opslaan';

  @override
  String get edit => 'Bewerken';

  @override
  String get delete => 'Verwijderen';

  @override
  String get retry => 'Opnieuw proberen';

  @override
  String get loading => 'Laden...';

  @override
  String get error => 'Fout';

  @override
  String get success => 'Succes';

  @override
  String get seeAll => 'Alles bekijken';

  @override
  String get or => 'OF';

  @override
  String get onboardingTitle1 => 'Begin vandaag met verdienen';

  @override
  String get onboardingDesc1 =>
      'Sluit je aan bij duizenden chauffeurs die verdienen op hun eigen schema';

  @override
  String get onboardingTitle2 => 'Accepteer bestellingen eenvoudig';

  @override
  String get onboardingDesc2 =>
      'Ontvang meldingen voor nieuwe bestellingen en accepteer met één tik';

  @override
  String get onboardingTitle3 => 'Navigeer & Bezorg';

  @override
  String get onboardingDesc3 =>
      'Ingebouwde navigatie helpt je bestemmingen sneller te bereiken';

  @override
  String get phoneNumber => 'Telefoonnummer';

  @override
  String get enterPhoneNumber => 'Voer je telefoonnummer in';

  @override
  String get phoneHint => '+31 6 12345678';

  @override
  String get sendOtp => 'Code versturen';

  @override
  String get verifyOtp => 'Code verifiëren';

  @override
  String get enterOtp => 'Voer de code in die we hebben gestuurd naar';

  @override
  String get resendOtp => 'Code opnieuw versturen';

  @override
  String resendOtpIn(int seconds) {
    return 'Code opnieuw versturen over ${seconds}s';
  }

  @override
  String get invalidOtp => 'Ongeldige verificatiecode';

  @override
  String get invalidCredentials => 'Onjuist telefoonnummer of wachtwoord.';

  @override
  String get otpSent => 'Verificatiecode verstuurd';

  @override
  String get errorsAuthPhoneAlreadyRegistered =>
      'Dit nummer is al geregistreerd.';

  @override
  String get email => 'E-mail';

  @override
  String get enterEmail => 'Voer je e-mail in';

  @override
  String get signUpWithApple => 'Registreren met Apple';

  @override
  String get signUpWithGoogle => 'Registreren met Google';

  @override
  String get forgotPassword => 'Wachtwoord vergeten';

  @override
  String get password => 'Wachtwoord';

  @override
  String get enterPassword => 'Voer je wachtwoord in';

  @override
  String get signIn => 'Inloggen';

  @override
  String get passwordRequiredForDriver =>
      'Inloggen met wachtwoord is vereist voor chauffeursaccounts.';

  @override
  String get checkingSignInMethod => 'Inlogmethode controleren…';

  @override
  String get configFallback =>
      'Kan inloginstellingen niet vernieuwen. Inloggen met wachtwoord wordt gebruikt.';

  @override
  String get updateRequiredTitle => 'Update vereist';

  @override
  String get updateRequiredMessage =>
      'Installeer de nieuwste versie van TaybGo Driver om door te gaan.';

  @override
  String latestVersionLabel(String version) {
    return 'Nieuwste versie: $version';
  }

  @override
  String get updateNow => 'Nu updaten';

  @override
  String get checkAgain => 'Opnieuw controleren';

  @override
  String get invalidUpdateUrl =>
      'De updatelink is niet beschikbaar. Probeer het opnieuw.';

  @override
  String get couldNotOpenLink => 'Kan deze link niet openen.';

  @override
  String get driverApplication => 'Chauffeur aanmelding';

  @override
  String get personalInfo => 'Persoonlijke informatie';

  @override
  String get vehicleInfo => 'Voertuiginformatie';

  @override
  String get documents => 'Documenten';

  @override
  String get otherDocuments => 'Overige documenten';

  @override
  String get reviewSubmit => 'Controleren & Verzenden';

  @override
  String get fullName => 'Volledige naam';

  @override
  String get age => 'Geboortedatum';

  @override
  String get dateOfBirth => 'Geboortedatum';

  @override
  String get address => 'Adres';

  @override
  String get addressStepTitle => 'Opgeslagen adres';

  @override
  String get addressStepSubtitle =>
      'Zoek je thuisadres en kies het juiste resultaat van Google.';

  @override
  String get addressOptionalSubtitle =>
      'Vereist — kies een adres via Google zodat we je bezorggebied kunnen controleren.';

  @override
  String get addressRequired => 'Zoek en selecteer je adres.';

  @override
  String get searchForAddress => 'Zoek je adres';

  @override
  String get searchAddressHint =>
      'Begin met typen van een straat, gebouw of plaatsnaam';

  @override
  String get addressSelected => 'Adres geselecteerd';

  @override
  String get addressDetails => 'Adresgegevens';

  @override
  String get addressSearchUnavailable =>
      'Adreszoeken is niet geconfigureerd voor deze build.';

  @override
  String get addressSearchError =>
      'Kan adresresultaten niet laden. Controleer je verbinding en probeer opnieuw.';

  @override
  String get noAddressResults =>
      'Geen overeenkomende adressen gevonden. Voeg eventueel een stad of postcode toe.';

  @override
  String get selectAddressSuggestion =>
      'Selecteer een adres uit de Google-suggesties.';

  @override
  String get addressCoordinatesMissing =>
      'Dit resultaat mist locatiegegevens. Kies een ander adres.';

  @override
  String get clearAddress => 'Adres wissen';

  @override
  String get addressLabel => 'Adreslabel';

  @override
  String get addressLabelHint => 'bijv. Thuis';

  @override
  String get fullAddress => 'Volledig adres';

  @override
  String get fullAddressHint => 'bijv. Hoofdstraat 12, Amsterdam';

  @override
  String get latitude => 'Breedtegraad';

  @override
  String get latitudeHint => 'bijv. 52.367600';

  @override
  String get longitude => 'Lengtegraad';

  @override
  String get longitudeHint => 'bijv. 4.904100';

  @override
  String get useCurrentLocation => 'Huidige locatie gebruiken';

  @override
  String get streetName => 'Straatnaam';

  @override
  String get streetNameHint => 'bijv. Hoofdstraat';

  @override
  String get houseNumber => 'Huisnummer';

  @override
  String get houseNumberHint => 'bijv. 12';

  @override
  String get city => 'Stad';

  @override
  String get cityHint => 'bijv. Amsterdam';

  @override
  String get postalCode => 'Postcode';

  @override
  String get postalCodeHint => 'bijv. 1012AB';

  @override
  String get country => 'Land';

  @override
  String get countryHint => 'bijv. NL';

  @override
  String get addressRequiredFields =>
      'Label, breedtegraad, lengtegraad en volledig adres zijn samen vereist.';

  @override
  String get invalidLatitude =>
      'Voer een geldige breedtegraad in tussen -90 en 90.';

  @override
  String get invalidLongitude =>
      'Voer een geldige lengtegraad in tussen -180 en 180.';

  @override
  String get locationFetchFailed => 'Kan je huidige locatie niet bepalen.';

  @override
  String get vehicleType => 'Voertuigtype';

  @override
  String get selectVehicleType => 'Selecteer voertuigtype';

  @override
  String get car => 'Auto';

  @override
  String get van => 'Bestelwagen';

  @override
  String get motorcycle => 'Motor';

  @override
  String get bicycle => 'Fiets';

  @override
  String get scooter => 'Scooter';

  @override
  String get licensePlate => 'Kenteken';

  @override
  String get vehicleModel => 'Voertuigmodel';

  @override
  String get vehicleYear => 'Voertuigjaar';

  @override
  String get vehicleColor => 'Voertuigkleur';

  @override
  String get serviceType => 'Servicetype';

  @override
  String get selectServiceType => 'Welke diensten bied je aan?';

  @override
  String get foodDelivery => 'Maaltijdbezorging';

  @override
  String get shipping => 'Pakketbezorging';

  @override
  String get taxi => 'Taxi';

  @override
  String get foodOrder => 'Maaltijdopdracht';

  @override
  String get shippingOrder => 'Verzendopdracht';

  @override
  String get taxiRide => 'Taxirit';

  @override
  String get allOrders => 'Alle';

  @override
  String get uploadDocuments => 'Documenten uploaden';

  @override
  String get driversLicense => 'Rijbewijs';

  @override
  String get nationalId => 'Identiteitskaart';

  @override
  String get healthInsuranceDocument => 'Zorgverzekeringsdocument';

  @override
  String get addressDocument => 'Adresdocument';

  @override
  String get bankDocument => 'Bankdocument';

  @override
  String get vehicleRegistration => 'Kentekenbewijs';

  @override
  String get insurance => 'Verzekering';

  @override
  String get profilePhoto => 'Profielfoto';

  @override
  String get uploadPhoto => 'Foto uploaden';

  @override
  String get takePhoto => 'Foto maken';

  @override
  String get chooseFromGallery => 'Kies uit galerij';

  @override
  String get submitApplication => 'Aanmelding verzenden';

  @override
  String get applicationSubmitted => 'Aanmelding verzonden';

  @override
  String get applicationPending => 'Je aanmelding wordt beoordeeld';

  @override
  String get applicationApproved => 'Aanmelding goedgekeurd';

  @override
  String get applicationRejected => 'Aanmelding afgewezen';

  @override
  String get pendingApprovalMessage =>
      'We beoordelen je documenten. Dit duurt meestal 24-48 uur.';

  @override
  String get vehicleChangeWarningTitle =>
      'Voertuigwijzigingen vereisen goedkeuring';

  @override
  String get vehicleChangeWarningMessage =>
      'Als je je voertuiggegevens wijzigt, wordt je account gepauzeerd totdat de administratie de update controleert en goedkeurt.';

  @override
  String get vehicleChangeWarningNote =>
      'Tijdens deze beoordeling kun je niet online gaan of nieuwe opdrachten ontvangen.';

  @override
  String get vehicleChangeWarningConfirm => 'Bevestigen en opslaan';

  @override
  String get home => 'Home';

  @override
  String get orders => 'Bestellingen';

  @override
  String get recentOrders => 'Recente bestellingen';

  @override
  String get earnings => 'Verdiensten';

  @override
  String get profile => 'Profiel';

  @override
  String get search => 'Zoeken';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get goOnline => 'Online gaan';

  @override
  String get goOffline => 'Offline gaan';

  @override
  String get tapToGoOnline => 'Tik om online te gaan';

  @override
  String get tapToGoOffline => 'Tik om offline te gaan';

  @override
  String get youAreOnline =>
      'Je bent online en klaar om bestellingen te ontvangen';

  @override
  String get youAreOffline =>
      'Je bent offline. Ga online om bestellingen te ontvangen';

  @override
  String get newOrder => 'Nieuwe bestelling';

  @override
  String get newOrderTitle => 'Nieuwe bestelling!';

  @override
  String get newOrderSubtitle => 'Accepteer voordat de tijd afloopt';

  @override
  String get orderDetails => 'Besteldetails';

  @override
  String get navigate => 'Navigeren';

  @override
  String get details => 'Details';

  @override
  String get acceptOrder => 'Bestelling accepteren';

  @override
  String get rejectOrder => 'Bestelling weigeren';

  @override
  String get accept => 'Accepteren';

  @override
  String get reject => 'Weigeren';

  @override
  String acceptIn(int seconds) {
    return 'Accepteren over ${seconds}s';
  }

  @override
  String get orderAccepted => 'Bestelling geaccepteerd';

  @override
  String get items => 'artikelen';

  @override
  String get time => 'Tijd';

  @override
  String get orderRejected => 'Bestelling geweigerd';

  @override
  String get orderCompleted => 'Bestelling voltooid';

  @override
  String get orderCancelled => 'Bestelling geannuleerd';

  @override
  String get pending => 'In afwachting';

  @override
  String get searchingForDriver => 'Chauffeur wordt gezocht';

  @override
  String get driverNotificationSent => 'Chauffeursmelding verzonden';

  @override
  String get rejected => 'Geweigerd';

  @override
  String get cancelled => 'Geannuleerd';

  @override
  String get delivered => 'Bezorgd';

  @override
  String get expired => 'Verlopen';

  @override
  String get restaurantDelivered => 'Afgeleverd door restaurant';

  @override
  String get pickup => 'Ophalen';

  @override
  String get dropoff => 'Afleveren';

  @override
  String get pickupLocation => 'Ophaallocatie';

  @override
  String get dropoffLocation => 'Afleverlocatie';

  @override
  String get route => 'Route';

  @override
  String get inProgress => 'Bezig';

  @override
  String get headingToPickup => 'Onderweg naar ophaallocatie';

  @override
  String get headingToDropoff => 'Onderweg naar afleverlocatie';

  @override
  String get atPickupLocation => 'Bij ophaallocatie';

  @override
  String get atDropoffLocation => 'Bij afleverlocatie';

  @override
  String get orderId => 'Bestelnummer';

  @override
  String get customer => 'Klant';

  @override
  String get itemsOrdered => 'Artikelen';

  @override
  String get callCustomer => 'Klant bellen';

  @override
  String get distance => 'Afstand';

  @override
  String get estimatedTime => 'Geschatte tijd';

  @override
  String get yourDistanceTo => 'Jouw afstand tot';

  @override
  String get km => 'km';

  @override
  String get min => 'min';

  @override
  String get startNavigation => 'Navigatie starten';

  @override
  String get arrivedAtPickup => 'Aangekomen bij ophaallocatie';

  @override
  String get startDelivery => 'Bezorging starten';

  @override
  String get arrivedAtDropoff => 'Aangekomen bij afleverlocatie';

  @override
  String get completeOrder => 'Bestelling voltooien';

  @override
  String get markAsDelivered => 'Markeer als bezorgd';

  @override
  String get acceptOrderConfirmation =>
      'Weet je zeker dat je deze bestelling wilt accepteren?';

  @override
  String get rejectOrderConfirmation =>
      'Weet je zeker dat je deze bestelling wilt weigeren?';

  @override
  String get startDeliveryConfirmation =>
      'Bevestig dat je de bestelling hebt opgehaald en de bezorging start?';

  @override
  String get arrivedAtDropoffConfirmation =>
      'Bevestig dat je bent aangekomen bij de afleverlocatie?';

  @override
  String get completeOrderConfirmation =>
      'Bevestig dat je deze bezorging hebt voltooid?';

  @override
  String get updatingStatus => 'Status bijwerken...';

  @override
  String get tip => 'Fooi';

  @override
  String get earnings_label => 'Verdiensten';

  @override
  String get deliveryFee => 'Bezorgkosten';

  @override
  String get driverDeliveryFee => 'Chauffeurs-bezorgvergoeding';

  @override
  String get requiredVehicle => 'Vereist voertuig';

  @override
  String get packageDetails => 'Pakketgegevens';

  @override
  String get packageSize => 'Formaat';

  @override
  String get packageWeight => 'Gewicht';

  @override
  String get packageContents => 'Inhoud';

  @override
  String get rideDetails => 'Ritgegevens';

  @override
  String get deliveryInstructions => 'Instructies';

  @override
  String get typeDetailsUnavailable =>
      'Aanvullende gegevens verschijnen zodra ze door dispatch zijn opgegeven.';

  @override
  String get headToPassenger => 'Rijd naar passagier';

  @override
  String get passengerDroppedOff => 'Passagier afgezet';

  @override
  String get completeRide => 'Rit voltooien';

  @override
  String get acceptRide => 'Rit accepteren';

  @override
  String get acceptShippingOrder => 'Zending accepteren';

  @override
  String get total => 'Totaal';

  @override
  String get currentOrders => 'Huidige bestellingen';

  @override
  String get orderHistory => 'Bestelgeschiedenis';

  @override
  String get noOrdersYet => 'Nog geen bestellingen';

  @override
  String get noActiveOrders => 'Geen actieve bestellingen';

  @override
  String get waitingForOrders => 'Wachten op nieuwe bestellingen...';

  @override
  String get totalOrders => 'Totaal bestellingen';

  @override
  String get totalEarnings => 'Totale verdiensten';

  @override
  String get avgTripTime => 'Gem. rijtijd';

  @override
  String get completionRate => 'Voltooiingspercentage';

  @override
  String get rating => 'Beoordeling';

  @override
  String get todayEarnings => 'Verdiensten vandaag';

  @override
  String get weeklyEarnings => 'Wekelijkse verdiensten';

  @override
  String get monthlyEarnings => 'Maandelijkse verdiensten';

  @override
  String get lastMonthEarnings => 'Verdiensten vorige maand';

  @override
  String get viewPayslips => 'Loonstroken bekijken';

  @override
  String get payslipsSentEmail => 'Loonstroken worden per e-mail verzonden';

  @override
  String get settings => 'Instellingen';

  @override
  String get language => 'Taal';

  @override
  String get english => 'Engels';

  @override
  String get german => 'Duits';

  @override
  String get french => 'Frans';

  @override
  String get arabic => 'Arabisch';

  @override
  String get luxembourgish => 'Luxemburgs';

  @override
  String get italian => 'Italiaans';

  @override
  String get dutch => 'Nederlands';

  @override
  String get swedish => 'Zweeds';

  @override
  String get norwegian => 'Noors';

  @override
  String get danish => 'Deens';

  @override
  String get finnish => 'Fins';

  @override
  String get theme => 'Thema';

  @override
  String get lightMode => 'Lichte modus';

  @override
  String get darkMode => 'Donkere modus';

  @override
  String get systemDefault => 'Systeemstandaard';

  @override
  String get notifications => 'Meldingen';

  @override
  String get orderNotifications => 'Bestelmeldingen';

  @override
  String get promotionalNotifications => 'Promotiemeldingen';

  @override
  String get soundEnabled => 'Geluid aan';

  @override
  String get vibrationEnabled => 'Trillen aan';

  @override
  String get notificationSoundRepeats => 'Meldingsgeluid herhalen';

  @override
  String notificationSoundRepeatsEnabledDesc(int count) {
    return 'Speel het signaalgeluid $count keer af voor elke melding.';
  }

  @override
  String get notificationSoundRepeatsDisabledDesc =>
      'Schakel eerst geluid in om te kiezen hoe vaak het signaal wordt herhaald.';

  @override
  String get notificationSoundRepeatsPickerDesc =>
      'Kies hoe vaak het signaalgeluid voor elke melding moet worden herhaald.';

  @override
  String get notificationRepeatTime => '1 keer';

  @override
  String notificationRepeatTimes(int count) {
    return '$count keer';
  }

  @override
  String get noNotifications => 'Nog geen meldingen';

  @override
  String get noNotificationsDesc => 'Je meldingen verschijnen hier';

  @override
  String get today => 'Vandaag';

  @override
  String get yesterday => 'Gisteren';

  @override
  String get earlier => 'Eerder';

  @override
  String get markAllRead => 'Alles als gelezen markeren';

  @override
  String get clearAll => 'Alles wissen';

  @override
  String get newOrderReceived => 'Nieuwe bestelling ontvangen';

  @override
  String get orderAcceptedNotif => 'Bestelling succesvol geaccepteerd';

  @override
  String get orderDeliveredNotif => 'Bestelling succesvol bezorgd';

  @override
  String get earningsReceived => 'Verdiensten ontvangen';

  @override
  String get weeklyReportReady => 'Wekelijks rapport is klaar';

  @override
  String get accountUpdated => 'Account bijgewerkt';

  @override
  String get account => 'Account';

  @override
  String get editProfile => 'Profiel bewerken';

  @override
  String get currentAddress => 'Huidig adres';

  @override
  String get editAddress => 'Adres bewerken';

  @override
  String get saveAddress => 'Adres opslaan';

  @override
  String get noAddressAdded => 'Nog geen adres toegevoegd';

  @override
  String get addressUpdatedSuccessfully => 'Adres succesvol bijgewerkt';

  @override
  String get failedToUpdateAddress => 'Adres bijwerken mislukt';

  @override
  String get changePassword => 'Wachtwoord wijzigen';

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get termsOfService => 'Servicevoorwaarden';

  @override
  String get helpSupport => 'Hulp & Ondersteuning';

  @override
  String get contactUs => 'Neem contact op';

  @override
  String get logout => 'Uitloggen';

  @override
  String get logoutConfirm => 'Weet je zeker dat je wilt uitloggen?';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountConfirm =>
      'Weet je zeker dat je je account wilt verwijderen? Deze actie kan niet ongedaan worden gemaakt.';

  @override
  String get networkError => 'Netwerkfout. Controleer je verbinding.';

  @override
  String get somethingWentWrong => 'Er is iets misgegaan. Probeer het opnieuw.';

  @override
  String get sessionExpired => 'Sessie verlopen. Log opnieuw in.';

  @override
  String get locationPermissionDenied => 'Locatietoestemming geweigerd';

  @override
  String get enableLocationServices =>
      'Schakel locatieservices in om door te gaan';

  @override
  String version(String version) {
    return 'Versie $version';
  }

  @override
  String get goodMorning => 'Goedemorgen';

  @override
  String get goodAfternoon => 'Goedemiddag';

  @override
  String get goodEvening => 'Goedenavond';

  @override
  String get locationRequired => 'Locatie vereist';

  @override
  String get enableLocationAccess =>
      'Schakel locatietoegang in om bestellingen te ontvangen.';

  @override
  String get enable => 'Inschakelen';

  @override
  String get pleaseEnableLocationInSettings =>
      'Schakel locatie in bij instellingen.';

  @override
  String get backgroundLocationTitle => 'Achtergrondlocatie toestaan';

  @override
  String get backgroundLocationMessage =>
      'Zodat TaybGo je locatie kan blijven versturen wanneer de app op de achtergrond draait, open de instellingen en kies „Altijd toestaan“.';

  @override
  String get gpsDisabled => 'GPS uitgeschakeld';

  @override
  String get pleaseEnableGps => 'Schakel GPS in om bestellingen te ontvangen.';

  @override
  String get failedToUpdateStatus => 'Status bijwerken mislukt';

  @override
  String get ok => 'OK';

  @override
  String get accountUnderReview => 'Account wordt beoordeeld';

  @override
  String get accountBeingVerified =>
      'Je account wordt geverifieerd. Je wordt op de hoogte gesteld wanneer goedgekeurd.';

  @override
  String get receivingOrders => 'Bestellingen ontvangen';

  @override
  String get goOnlineToStart => 'Ga online om te starten';

  @override
  String get noRecentOrders => 'Geen recente bestellingen';

  @override
  String get headToPickup => 'Ga naar ophaallocatie';

  @override
  String get onTheWay => 'Onderweg';

  @override
  String get atDelivery => 'Bij bezorging';

  @override
  String get continueText => 'Doorgaan';

  @override
  String get week => 'Week';

  @override
  String get month => 'Maand';

  @override
  String get avgPerOrder => 'Gem./Bestelling';

  @override
  String get allTime => 'Totaal';

  @override
  String get noEarningsData => 'Geen verdienstengegevens';

  @override
  String get completeOrdersToSeeEarnings =>
      'Voltooi bestellingen om je verdiensten te zien';

  @override
  String get verified => 'Geverifieerd';

  @override
  String get approved => 'Goedgekeurd';

  @override
  String joinedOn(Object date) {
    return 'Lid sinds $date';
  }

  @override
  String get driver => 'Chauffeur';

  @override
  String get knowledgeBase => 'Kennisbank';

  @override
  String get searchForHelp => 'Zoek hulp...';

  @override
  String get noArticlesFound => 'Geen artikelen gevonden';

  @override
  String get tryDifferentSearch => 'Probeer een andere zoekterm';

  @override
  String get noCategoriesAvailable => 'Geen categorieën beschikbaar';

  @override
  String articlesCount(int count) {
    return '$count artikelen';
  }

  @override
  String get articleNotFound => 'Artikel niet gevonden';

  @override
  String get wasArticleHelpful => 'Was dit artikel nuttig?';

  @override
  String get thankYouFeedback => 'Bedankt voor je feedback!';

  @override
  String get willImproveArticle => 'We zullen dit artikel verbeteren.';

  @override
  String get relatedArticles => 'Gerelateerde artikelen';

  @override
  String get kbTip => 'Tip';

  @override
  String get kbWarning => 'Waarschuwing';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get article => 'Artikel';

  @override
  String get browseKnowledgeBase => 'Kennisbank doorzoeken';

  @override
  String sectionsCount(int count) {
    return '$count secties';
  }

  @override
  String minRead(int count) {
    return '$count min leestijd';
  }

  @override
  String get tourAccountUnderReviewTitle => 'Account wordt beoordeeld';

  @override
  String get tourAccountUnderReviewDesc =>
      'Je account wordt geverifieerd. Je kunt de app verkennen terwijl je wacht op goedkeuring.';

  @override
  String get tourGoOnlineTitle => 'Ga online om bestellingen te ontvangen';

  @override
  String get tourGoOnlineDesc =>
      'Schakel deze schakelaar in wanneer je klaar bent om bezorgingen te accepteren. Je kunt op elk moment offline gaan.';

  @override
  String get tourDailyStatsTitle => 'Je dagelijkse statistieken';

  @override
  String get tourDailyStatsDesc =>
      'Volg je bestellingen, verdiensten en beoordeling hier. Statistieken worden in realtime bijgewerkt.';

  @override
  String get tourNewOrderTitle => 'Nieuwe bestelling ontvangen!';

  @override
  String get tourNewOrderDesc =>
      'Zo verschijnen nieuwe bestellingen. Bekijk het ophalen, bezorgen, afstand en betaling.';

  @override
  String get tourOrdersTabTitle => 'Bestellingen tab';

  @override
  String get tourOrdersTabDesc =>
      'Wissel tussen huidige bestellingen en bestelgeschiedenis.';

  @override
  String get tourTotalEarningsTitle => 'Je totale verdiensten';

  @override
  String get tourTotalEarningsDesc =>
      'Volg al je verdiensten hier — basisloon, fooien en bonussen.';

  @override
  String get tourEarningsBreakdownTitle => 'Verdienstenoverzicht';

  @override
  String get tourEarningsBreakdownDesc =>
      'Bekijk je totale bestellingen en gemiddelde verdiensten per bestelling.';

  @override
  String get tourRouteDetailsTitle => 'Routedetails';

  @override
  String get tourRouteDetailsDesc =>
      'Bekijk de volledige ophaal- en bezorgroute met adressen, afstand en geschatte tijd.';

  @override
  String get tourYourEarningsTitle => 'Je verdiensten';

  @override
  String get tourYourEarningsDesc =>
      'Bekijk de volledige betalingsoverzicht — bezorgkosten, fooi en totale uitbetaling.';

  @override
  String get tourNavActionsTitle => 'Navigatie & Acties';

  @override
  String get tourNavActionsDesc =>
      'Navigeer naar ophaal-/afleverlocatie of werk de bestelstatus bij tijdens het rijden.';

  @override
  String get tourTurnByTurnTitle => 'Stap-voor-stap navigatie';

  @override
  String get tourTurnByTurnDesc =>
      'Volg realtime aanwijzingen naar je ophaal- of afleverlocatie.';

  @override
  String get tourTripControlsTitle => 'Ritbesturing';

  @override
  String get tourTripControlsDesc =>
      'Wissel tussen ophaal- en bezorgroutes, bekijk bestemmingsdetails en verdiensten.';

  @override
  String get tourUpdateStatusTitle => 'Status bijwerken';

  @override
  String get tourUpdateStatusDesc =>
      'Tik om belangrijke mijlpalen te markeren — Onderweg, Bezorgd of Voltooid.';

  @override
  String get tourAppSettingsTitle => 'App-instellingen';

  @override
  String get tourAppSettingsDesc =>
      'Wijzig je taal, thema en ga naar de kennisbank voor hulp.';

  @override
  String get tourKnowledgeBaseTitle => 'Kennisbank';

  @override
  String get tourKnowledgeBaseDesc =>
      'Doorzoek stap-voor-stap handleidingen, tips en antwoorden op veelgestelde vragen.';

  @override
  String get tourSkipBtn => 'Overslaan';

  @override
  String get tourBackBtn => 'Terug';

  @override
  String get tourNextBtn => 'Volgende';

  @override
  String get tourDoneBtn => 'Klaar';

  @override
  String get tourWelcomeTitle => 'Welkom bij TaybGo!';

  @override
  String get tourWelcomeDesc =>
      'Maak een snelle rondleiding om te leren hoe je de app gebruikt';

  @override
  String get tourSkipForNow => 'Nu overslaan';

  @override
  String get tourStartBtn => 'Start rondleiding';

  @override
  String get tourCompleteTitle => 'Rondleiding voltooid!';

  @override
  String get tourCompleteDesc =>
      'Je bent helemaal klaar om bestellingen te accepteren en te verdienen met TaybGo!';

  @override
  String get tourBrowseKb => 'Kennisbank doorzoeken';

  @override
  String get tourGetStarted => 'Aan de slag';

  @override
  String get selectCountry => 'Selecteer land';

  @override
  String get searchCountry => 'Zoek land...';

  @override
  String get secure => 'Beveiligd';

  @override
  String get wellSendVerificationCode => 'We sturen je een verificatiecode';

  @override
  String get byConsentTerms =>
      'Door verder te gaan, ga je akkoord met onze Voorwaarden & Privacy';

  @override
  String get otpSentSuccessfully => 'Verificatiecode succesvol verzonden';

  @override
  String resendIn(int seconds) {
    return 'Opnieuw versturen over ${seconds}s';
  }

  @override
  String get resendCode => 'Code opnieuw versturen';

  @override
  String get verify => 'Verifiëren';

  @override
  String get tellUsAboutYourself => 'Vertel ons over jezelf';

  @override
  String get basicInfoSubtitle =>
      'We hebben wat basisinformatie nodig om je chauffeuraccount in te stellen';

  @override
  String get enterYourFullName => 'Voer je volledige naam in';

  @override
  String get notAvailable => 'Niet beschikbaar';

  @override
  String get verifiedViaOtp => 'Geverifieerd via OTP';

  @override
  String get selectYourVehicle => 'Selecteer je voertuig';

  @override
  String get vehicleStepSubtitle =>
      'Kies het type voertuig dat je voor bezorgingen gebruikt';

  @override
  String get chooseYourServices => 'Kies je diensten';

  @override
  String get servicesStepSubtitle =>
      'Selecteer de soorten bezorgingen die je wilt accepteren';

  @override
  String get deliverFoodDesc => 'Bezorg eten van restaurants';

  @override
  String get deliverPackagesDesc => 'Bezorg pakketten en pakjes';

  @override
  String get transportPassengersDesc => 'Vervoer passagiers';

  @override
  String get changeServiceLater =>
      'Je kunt je servicevoorkeuren later wijzigen in instellingen';

  @override
  String get back => 'Terug';

  @override
  String get completeRegistration => 'Registratie voltooien';

  @override
  String get pleaseEnterYourName => 'Voer je naam in';

  @override
  String get pleaseSelectService => 'Selecteer minimaal één servicetype';

  @override
  String get pleaseUploadDriversLicense => 'Upload uw rijbewijs';

  @override
  String get pleaseUploadNationalId => 'Upload uw identiteitsbewijs';

  @override
  String pleaseUploadDocument(Object documentName) {
    return 'Upload $documentName';
  }

  @override
  String get registrationFailed => 'Registratie mislukt. Probeer het opnieuw.';

  @override
  String get stepPersonal => 'Persoonlijk';

  @override
  String get stepVehicle => 'Voertuig';

  @override
  String get stepServices => 'Diensten';

  @override
  String applicationStepProgress(int current, int total) {
    return 'Stap $current van $total';
  }

  @override
  String applicationNextStep(String step) {
    return 'Volgende: $step';
  }

  @override
  String get ecoFriendlyOption => 'Milieuvriendelijke optie';

  @override
  String get fastAndAgile => 'Snel en wendbaar';

  @override
  String get mostVersatile => 'Meest veelzijdig';

  @override
  String get largeDeliveries => 'Grote bezorgingen';

  @override
  String get deleteDataWarning =>
      'Dit verwijdert permanent al je gegevens inclusief profiel, beoordelingen en bestelgeschiedenis.';

  @override
  String get finalConfirmation => 'Laatste bevestiging';

  @override
  String get finalDeleteWarning =>
      'Weet je het absoluut zeker? Deze actie is onomkeerbaar en je verliest al je gegevens.';

  @override
  String get deleteMyAccount => 'Mijn account verwijderen';

  @override
  String get deletingAccount => 'Account verwijderen...';

  @override
  String get accountDeletedSuccessfully => 'Account succesvol verwijderd';

  @override
  String failedToDeleteAccount(String error) {
    return 'Account verwijderen mislukt: $error';
  }

  @override
  String get justNow => 'Zojuist';

  @override
  String minutesAgo(int minutes) {
    return '${minutes}m geleden';
  }

  @override
  String hoursAgo(int hours) {
    return '${hours}u geleden';
  }

  @override
  String daysAgo(int days) {
    return '${days}d geleden';
  }

  @override
  String get clearAllNotificationsConfirm =>
      'Weet je zeker dat je alle meldingen wilt wissen?';

  @override
  String get failedToLoadNotifications => 'Meldingen laden mislukt';

  @override
  String get calculatingRoute => 'Route berekenen...';

  @override
  String get orderNotFound => 'Bestelling niet gevonden';

  @override
  String get goBack => 'Ga terug';

  @override
  String get gpsUnavailableTapRetry =>
      'GPS niet beschikbaar. Tik om opnieuw te proberen.';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get fetchingLocation => 'Locatie ophalen...';

  @override
  String secondsAgo(int seconds) {
    return '${seconds}s geleden';
  }

  @override
  String get subtotal => 'Subtotaal';

  @override
  String get orderType => 'Type';

  @override
  String get created => 'Aangemaakt';

  @override
  String get accepted => 'Geaccepteerd';

  @override
  String get completed => 'Voltooid';

  @override
  String get orderPaid => 'Betaald';

  @override
  String get orderPaidDescription => 'Geen contant geld te innen';

  @override
  String get collectCash => 'Contant innen';

  @override
  String get collectCashReminder =>
      'Vergeet niet de betaling van de klant te innen';

  @override
  String collectCashAmountReminder(String amount) {
    return 'Inkomsten: incasseer $amount bij de klant voordat je afrondt.';
  }

  @override
  String get locationPermissionLostWhileOnline =>
      'Locatietoegang is uitgeschakeld. U ontvangt geen bestellingen totdat dit is ingeschakeld.';

  @override
  String get batteryOptimizationTitle => 'Batterijoptimalisatie uitschakelen';

  @override
  String get batteryOptimizationMessage =>
      'Om live locatie op de achtergrond actief te houden, stel TaybGo Driver in de Android-instellingen in op onbeperkt batterijgebruik.';

  @override
  String get batteryOptimizationBannerMessage =>
      'Batterijoptimalisatie kan live locatie pauzeren terwijl u online bent. Stel TaybGo Driver in op onbeperkt batterijgebruik.';

  @override
  String get profileUpdatedSuccessfully => 'Profiel succesvol bijgewerkt';

  @override
  String get failedToUpdateProfile => 'Profiel bijwerken mislukt';

  @override
  String get supportTickets => 'Supporttickets';

  @override
  String get supportFilterAll => 'Alle';

  @override
  String get supportFilterOpen => 'Open';

  @override
  String get supportFilterInProgress => 'In behandeling';

  @override
  String get supportFilterClosed => 'Gesloten';

  @override
  String get supportStatusOpen => 'Open';

  @override
  String get supportStatusInProgress => 'In behandeling';

  @override
  String get supportStatusClosed => 'Gesloten';

  @override
  String get supportPriorityLow => 'Laag';

  @override
  String get supportPriorityMedium => 'Gemiddeld';

  @override
  String get supportPriorityHigh => 'Hoog';

  @override
  String get supportNoTickets => 'Nog geen tickets';

  @override
  String get supportNoTicketsDesc =>
      'Maak een ticket aan als je hulp nodig hebt';

  @override
  String get supportCreateTicket => 'Ticket aanmaken';

  @override
  String get supportTicketCreated => 'Ticket succesvol aangemaakt';

  @override
  String get supportRelatedOrder => 'Gerelateerde bestelling';

  @override
  String get supportSubject => 'Onderwerp';

  @override
  String get supportSubjectHint => 'Korte beschrijving van je probleem';

  @override
  String get supportSubjectRequired => 'Onderwerp is verplicht';

  @override
  String get supportMessage => 'Bericht';

  @override
  String get supportMessageHint => 'Beschrijf je probleem in detail...';

  @override
  String get supportMessageRequired => 'Bericht is verplicht';

  @override
  String get supportSubmitTicket => 'Ticket verzenden';

  @override
  String get supportSelectOrder => 'Selecteer een bestelling (optioneel)';

  @override
  String get supportNoOrder => 'Geen specifieke bestelling';

  @override
  String get supportTicketDetail => 'Ticketdetails';

  @override
  String get supportNoMessages => 'Nog geen berichten';

  @override
  String get supportTypeMessage => 'Typ een bericht...';

  @override
  String get supportTicketClosed => 'Dit ticket is gesloten';

  @override
  String get enterAge => 'Selecteer je geboortedatum';

  @override
  String get carSize => 'Autoklasse';

  @override
  String get selectCarSize => 'Kies autoklasse';

  @override
  String get carSizeX => 'Standaard (X)';

  @override
  String get carSizeComfort => 'Comfort';

  @override
  String get carSizeXL => 'XL';

  @override
  String get carSizeBlack => 'Black';

  @override
  String get vehicleMake => 'Voertuigmerk';

  @override
  String get enterVehicleMake => 'bijv. Toyota, BMW';

  @override
  String get enterVehicleModel => 'bijv. Corolla, 3-serie';

  @override
  String get enterVehiclePlateNumber => 'bijv. AB-123-C';

  @override
  String get enterVehicleColor => 'bijv. Wit, Zwart';

  @override
  String get enterVehicleYear => 'bijv. 2020';

  @override
  String get selectVehicleYear => 'Selecteer bouwjaar';

  @override
  String get vehicleDetailsTitle => 'Voertuiggegevens';

  @override
  String get vehicleDetailsSubtitle => 'Vertel ons meer over je voertuig';

  @override
  String get stepDetails => 'Gegevens';

  @override
  String get stepDocuments => 'Documenten';

  @override
  String get documentsTitle => 'Documenten uploaden';

  @override
  String get documentsSubtitle =>
      'Upload alle vereiste documenten om je aanmelding te voltooien';

  @override
  String get tapToUpload => 'Tik om te uploaden';

  @override
  String get uploadingFile => 'Uploaden...';

  @override
  String get uploadFailed => 'Uploaden mislukt. Tik om opnieuw te proberen.';

  @override
  String get uploaded => 'Geüpload';

  @override
  String get changePhoto => 'Wijzigen';

  @override
  String get camera => 'Camera';

  @override
  String get gallery => 'Galerij';

  @override
  String get file => 'Bestand';

  @override
  String get pleaseEnterAge => 'Selecteer je geboortedatum';

  @override
  String get invalidAge => 'Chauffeurs moeten tussen 18 en 80 jaar oud zijn';

  @override
  String get pleaseSelectCarSize => 'Kies een autoklasse';

  @override
  String get pleaseEnterPlateNumber => 'Voer je kenteken in';

  @override
  String get pleaseEnterVehicleColor => 'Voer de kleur van het voertuig in';

  @override
  String get pleaseEnterVehicleMake => 'Voer het merk van het voertuig in';

  @override
  String get pleaseEnterVehicleModel => 'Voer het model van het voertuig in';

  @override
  String get pleaseEnterVehicleYear => 'Voer het bouwjaar van het voertuig in';

  @override
  String get invalidVehicleYear => 'Selecteer een geldig bouwjaar';

  @override
  String get dropOrder => 'Opdracht loslaten';

  @override
  String get dropOrderDescription =>
      'Stuur deze geaccepteerde opdracht terug naar dispatch zodat een andere chauffeur hem kan aannemen.';

  @override
  String get dropOrderConfirmation =>
      'Weet je zeker dat je deze opdracht wilt loslaten? Hij wordt verwijderd uit je actieve opdrachten.';

  @override
  String get dropOrderWarning =>
      'Deze actie is alleen beschikbaar vóór het ophalen.';

  @override
  String get keepOrder => 'Opdracht behouden';

  @override
  String get orderDroppedSuccessfully => 'Opdracht teruggestuurd naar dispatch';

  @override
  String get failedToDropOrder =>
      'Kan opdracht niet loslaten. Probeer opnieuw.';

  @override
  String get orderAlreadyTaken =>
      'Deze opdracht is al aangenomen door een andere chauffeur';

  @override
  String get orderSuggestionExpired => 'Dit opdrachtvoorstel is verlopen';

  @override
  String get failedToAcceptOrder =>
      'Kan opdracht niet accepteren. Probeer opnieuw.';

  @override
  String get failedToRejectOrder => 'Kan opdracht niet weigeren';

  @override
  String get changelog => 'Wijzigingslogboek';

  @override
  String get changelogTitle => 'Wat is er nieuw?';

  @override
  String get changelogSubtitle =>
      'Bekijk snel de nieuwste verbeteringen in TaybGo Driver.';

  @override
  String get changelogCurrent => 'Huidig';

  @override
  String get changelogBuild => 'Build';

  @override
  String get changelogReleased => 'Uitgebracht';

  @override
  String get changelogReleaseNotes => 'Releaseopmerkingen';

  @override
  String get changelogHighlights => 'Hoogtepunten';

  @override
  String get changelogFixes => 'Oplossingen';

  @override
  String get changelogImprovements => 'Verbeteringen';

  @override
  String get changelogStability => 'Stabiliteit';

  @override
  String get changelogPlatform => 'Platform';

  @override
  String get changelogRelease => 'Release';

  @override
  String get changelogDateAug24 => '24 augustus 2026';

  @override
  String get changelogVersion101618WebPlaces =>
      'Adres-aanvulling op het web gebruikt nu Google Maps JavaScript API met compatibele fallback.';

  @override
  String get changelogVersion101618AddressConfig =>
      'Google Places-configuratie is gecentraliseerd via de build-omgeving.';

  @override
  String get changelogVersion101618ReleaseGuard =>
      'Android release-builds blokkeren voortaan ontbrekende of onjuiste Places-configuratie.';

  @override
  String get changelogVersion101618Release =>
      'TaybGo Driver versie 1.0.16+18 uitgebracht.';

  @override
  String get changelogVersion101517Authentication =>
      'Inloggen volgt nu het live backend-beleid en gebruikt automatisch wachtwoord of OTP.';

  @override
  String get changelogVersion101517Password =>
      'Veilige wachtwoord-login toegevoegd voor chauffeursaccounts naast optionele OTP.';

  @override
  String get changelogVersion101517Updates =>
      'Scherm voor verplichte updates toegevoegd voor oudere app-versies.';

  @override
  String get changelogVersion101517Legal =>
      'Links naar voorwaarden en privacy komen nu uit de publieke configuratie.';

  @override
  String get changelogVersion101517Reliability =>
      'Foutafhandeling, opstart-timeouts, validatiefeedback en kleine scherm-indeling verbeterd.';

  @override
  String get changelogVersion101517Release =>
      'TaybGo Driver versie 1.0.15+17 uitgebracht.';

  @override
  String get changelogDateAug20 => '20 augustus 2026';

  @override
  String get changelogVersion101416ApplicationFlow =>
      'Chauffeursaanmelding vernieuwd naar vijf duidelijke stappen met directe validatie.';

  @override
  String get changelogVersion101416Address =>
      'Verplichte Google Places-adreszoekfunctie met volledige gegevens en coördinaten.';

  @override
  String get changelogVersion101416ProfileAddress =>
      'Profiel bewerken toont het opgeslagen adres compact met directe bewerkknop.';

  @override
  String get changelogVersion101416Vehicle =>
      'Volledige voertuiggegevens en bouwjaar-kiezer vanaf 1960 toegevoegd.';

  @override
  String get changelogVersion101416Documents =>
      'Weergave van vereiste documenten, uploadstatus en foutmeldingen verbeterd.';

  @override
  String get changelogVersion101416DriverFee =>
      'Inkomende opdrachten tonen nu de chauffeursvergoeding en bij onbetaalde ritten het te innen bedrag.';

  @override
  String get changelogVersion101416OrderTypes =>
      'Specifieke weergave voor Maaltijden, Verzending en Taxi met alle typegegevens.';

  @override
  String get changelogVersion101416History =>
      'Filters voor Maaltijden, Verzending en Taxi toegevoegd in de bestelgeschiedenis.';

  @override
  String get changelogVersion101416Earnings =>
      'Home- en inkomstenoverzichten gekoppeld aan echte chauffeursgegevens met datum- en typefilters.';

  @override
  String get changelogVersion101416Reliability =>
      'Verbeterde verversing van actieve opdrachten en statusafhandeling.';

  @override
  String get changelogVersion101416Release =>
      'Chauffeurs-app versie 1.0.14+16 uitgebracht.';

  @override
  String get changelogDateAug9 => '9 augustus 2026';

  @override
  String get changelogDateAug11 => '11 augustus 2026';

  @override
  String get changelogVersion1013Address =>
      'Optionele, gestructureerde chauffeursadressen met coördinaten en volledige adresgegevens toegevoegd tijdens registratie en profielbewerking.';

  @override
  String get changelogVersion1013Status =>
      'Updates die alleen het adres wijzigen gebruiken nu gedeeltelijke PATCH-verzoeken en behouden de status van een goedgekeurde chauffeur.';

  @override
  String get changelogVersion1013Release =>
      'Chauffeursapp versie 1.0.13+15 uitgebracht.';

  @override
  String get changelogDateMay31 => '31 mei 2026';

  @override
  String get changelogDateMay24 => '24 mei 2026';

  @override
  String get changelogDateMay13 => '13 mei 2026';

  @override
  String get changelogDateMay11 => '11 mei 2026';

  @override
  String get changelogCurrentTaxi =>
      'De taxidienst kan nu alleen door automobilisten worden geselecteerd; fietskoeriers kunnen deze tijdens registratie en profielbewerking niet meer inschakelen.';

  @override
  String get changelogVersion1113Upload =>
      'Het geheugengebruik bij webuploads is verlaagd, zodat het uploaden van documenten betrouwbaarder is op minder krachtige apparaten.';

  @override
  String get changelogCurrentChangelog =>
      'Een gelokaliseerd, uitklapbaar wijzigingslogboek is aan Profiel toegevoegd met releasegeschiedenis, buildnummers, datums en releaseopmerkingen.';

  @override
  String get changelogVersion1113Version =>
      'De appversie en releasedatum worden nu getoond op het inlogscherm en het web-startscherm.';

  @override
  String get changelogCurrentRelease =>
      'De app is bijgewerkt naar versie 1.0.12+14 met de nieuwste verbeteringen voor de chauffeursapp.';

  @override
  String get changelogVersion1113Release =>
      'De Play Store-build is bijgewerkt naar versie 1.0.11+13 (versiecode 13).';

  @override
  String get changelogVersion1112Release =>
      'De chauffeursapp is uitgebracht als versie 1.0.11+12 en de releasemetadata is vastgelegd.';

  @override
  String get changelogVersion1011Documents =>
      'Validatie van verplichte documenten voor automobilisten is toegevoegd.';

  @override
  String get changelogVersion1011Uploads =>
      'Verplichte documenten zijn duidelijker gemarkeerd en de verwerking van de uploadstatus is verbeterd.';

  @override
  String get changelogVersion1011Feedback =>
      'Validatie en foutmeldingen bij het opslaan van profielwijzigingen zijn verbeterd.';

  @override
  String get changelogVersion1011Release =>
      'De chauffeursapp is uitgebracht als versie 1.0.10+11.';

  @override
  String get changelogVersion0910Crashlytics =>
      'Crashlytics-rapportage voor fatale fouten in release-builds is toegevoegd.';

  @override
  String get changelogVersion0910Notifications =>
      'De levenscyclus van meldingen, deduplicatie en de verwerking van ordermeldingen zijn verbeterd.';

  @override
  String get changelogVersion0910Platform =>
      'De releaseconfiguratie voor Android, iOS, macOS en web is vernieuwd met ontwikkel- en productieflavors.';

  @override
  String get changelogVersion0910Release =>
      'De chauffeursapp is uitgebracht als versie 1.0.9+10.';

  @override
  String get notificationsAllRead => 'Alles gelezen';

  @override
  String notificationsNewCount(String count) {
    return '$count nieuw';
  }

  @override
  String notificationsUnreadCount(int count) {
    return '$count ongelezen meldingen';
  }

  @override
  String get enterYourEmail => 'Voer uw e-mailadres in';

  @override
  String get pleaseEnterYourEmail => 'Voer alstublieft uw e-mailadres in';

  @override
  String get pleaseEnterValidEmail =>
      'Voer alstublieft een geldig e-mailadres in';

  @override
  String get emailRequiredTitle => 'Voeg uw e-mailadres toe';

  @override
  String get emailRequiredMessage =>
      'Een geldig e-mailadres is nu verplicht voor alle TaybGo-chauffeurs. Voeg uw e-mailadres toe om door te gaan.';

  @override
  String get saveEmail => 'E-mail opslaan';

  @override
  String get cashToCollect => 'Contant te ontvangen';

  @override
  String cashToCollectAmount(String amount) {
    return 'Contant te ontvangen: $amount';
  }

  @override
  String get paidViaGiftCard => 'Betaald met cadeaukaart';

  @override
  String get paidInFullViaWallet => 'Betaald via cadeaukaart-wallet';

  @override
  String get ordersWillAppearHere => 'Je opdrachten verschijnen hier';

  @override
  String get improveLiveLocationTitle => 'Live-locatie verbeteren';

  @override
  String improveLiveLocationMessage(String permission) {
    return 'Je bent nu online. Stel voor betrouwbare ritaanbiedingen en tracking de locatietoegang in op \"$permission\".';
  }

  @override
  String get locationPermissionAlways => 'Altijd';

  @override
  String get locationPermissionAllowAllTime => 'Altijd toestaan';

  @override
  String get improveLiveLocationStepsIos =>
      'Open Instellingen, kies Locatie en selecteer Altijd.';

  @override
  String get improveLiveLocationStepsAndroid =>
      'Open App-instellingen, kies Machtigingen > Locatie en selecteer Altijd toestaan.';

  @override
  String get later => 'Later';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get pendingApprovalWhatHappensNext => 'Wat gebeurt er nu';

  @override
  String get pendingApprovalStepReview => 'Wij beoordelen je aanmelding';

  @override
  String get pendingApprovalStepNotified =>
      'Je krijgt bericht zodra je bent goedgekeurd';

  @override
  String get pendingApprovalStepStartEarning =>
      'Begin met verdienen met bezorgingen';

  @override
  String get selectLanguage => 'Taal selecteren';

  @override
  String get orderIdCopied => 'Bestel-ID gekopieerd';

  @override
  String get adminSupport => 'Beheerdersondersteuning';

  @override
  String get navTurnLeft => 'Sla linksaf';

  @override
  String get navTurnRight => 'Sla rechtsaf';

  @override
  String get navSlightLeft => 'Flauw links';

  @override
  String get navSlightRight => 'Flauw rechts';

  @override
  String navTurnDirection(String direction) {
    return 'Sla $direction';
  }

  @override
  String get navContinueStraight => 'Rijd rechtdoor';

  @override
  String get navEnterRoundabout => 'Ga de rotonde op';

  @override
  String get navArriveAtDestination => 'Aangekomen op bestemming';

  @override
  String get navHeadTowards => 'Rijd richting';

  @override
  String get navContinue => 'Ga verder';

  @override
  String navOntoRoad(String instruction, String roadName) {
    return '$instruction de $roadName op';
  }

  @override
  String get navHeadTowardsDestination => 'Rijd richting bestemming';

  @override
  String get couldNotGetLocation => 'Kan locatie niet ophalen';

  @override
  String get navDemoInstruction => 'Sla rechtsaf naar Main Street';

  @override
  String get generalMarket => 'General Market';

  @override
  String get orderUpdatedByStoreTitle => 'Bestelling bijgewerkt door winkel';

  @override
  String orderUpdatedByStoreCashNotice(String amount) {
    return 'Deze bestelling is vóór het ophalen door de winkel aangepast. Incasseer $amount bij de klant.';
  }

  @override
  String get newOfferAvailableBanner => 'Nieuw bezorgaanbod beschikbaar';

  @override
  String get viewOffer => 'Bekijken';

  @override
  String get changelogDateDec2 => '2 december 2026';

  @override
  String get changelogDateOct17 => '17 oktober 2026';

  @override
  String get changelogDateOct14 => '14 oktober 2026';

  @override
  String get changelogVersion101923EmailGate =>
      'Geldig e-mailadres vereist bij aanmelding en profielbewerking, beveiligd met een verplichte e-mailcontrole op tabbladen en losse routes.';

  @override
  String get changelogVersion101923SplitAndMarket =>
      'Algemene Markt-badges, contant te innen bedragen na wallet/cadeaukaart, meldingen voor verkoperprijsaanpassingen, bevestigde bezorgacties en gesynchroniseerde bezorgvergoeding + fooi toegevoegd.';

  @override
  String get changelogVersion101923Notifications =>
      'Live verversen van meldingen en tiknavigatie toegevoegd voor bestellingen, ritaanbiedingen, chauffeursverificatie en supporttickets.';

  @override
  String get changelogVersion101923NavigationUx =>
      'Veilige terugnavigatie, manoeuvre-gebaseerde gelokaliseerde afslaginstructies, responsieve supporttoegang tijdens goedkeuring en RTL-veilige marges toegevoegd.';

  @override
  String get changelogVersion101923Translations =>
      '100% vertaalpariteit bereikt voor alle 11 ondersteunde chauffeurstalen.';

  @override
  String get changelogVersion101923Release =>
      'TaybGo Driver versie 1.0.19+23 uitgebracht.';

  @override
  String get changelogVersion101822Euros =>
      'Euro’s consequent weergegeven op het startscherm, bestellingsregels, bezorgkosten, fooien, inkomsten en profieltotalen.';

  @override
  String get changelogVersion101822Release =>
      'TaybGo Driver versie 1.0.18+22 uitgebracht.';

  @override
  String get changelogVersion101721Inbox =>
      'Live teller voor ongelezen meldingen, blijvende leesstatus-synchronisatie, uniforme afmeldingsopschoning en meldingsgeluid-instellingen toegevoegd.';

  @override
  String get changelogVersion101721Release =>
      'TaybGo Driver versie 1.0.17+21 uitgebracht.';

  @override
  String legalConsentLabel(String terms, String privacy) {
    return 'Ik ga akkoord met de $terms en het $privacy.';
  }

  @override
  String get legalConsentRequired =>
      'Ga akkoord met de servicevoorwaarden en het privacybeleid om door te gaan.';
}
