// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String get appName => 'TaybGo Chauffør';

  @override
  String get welcome => 'Velkommen';

  @override
  String get getStarted => 'Kom i gang';

  @override
  String get next => 'Næste';

  @override
  String get skip => 'Spring over';

  @override
  String get done => 'Færdig';

  @override
  String get cancel => 'Annuller';

  @override
  String get confirm => 'Bekræft';

  @override
  String get save => 'Gem';

  @override
  String get edit => 'Rediger';

  @override
  String get delete => 'Slet';

  @override
  String get retry => 'Prøv igen';

  @override
  String get loading => 'Indlæser...';

  @override
  String get error => 'Fejl';

  @override
  String get success => 'Succes';

  @override
  String get seeAll => 'Se alle';

  @override
  String get or => 'ELLER';

  @override
  String get onboardingTitle1 => 'Begynd at tjene i dag';

  @override
  String get onboardingDesc1 =>
      'Slut dig til tusindvis af chauffører, der tjener efter deres egen tidsplan';

  @override
  String get onboardingTitle2 => 'Accepter ordrer nemt';

  @override
  String get onboardingDesc2 =>
      'Bliv underrettet om nye ordrer og accepter med et tryk';

  @override
  String get onboardingTitle3 => 'Naviger & Lever';

  @override
  String get onboardingDesc3 =>
      'Indbygget navigation hjælper dig med at nå destinationer hurtigere';

  @override
  String get phoneNumber => 'Telefonnummer';

  @override
  String get enterPhoneNumber => 'Indtast dit telefonnummer';

  @override
  String get phoneHint => '+45 12 34 56 78';

  @override
  String get sendOtp => 'Send kode';

  @override
  String get verifyOtp => 'Bekræft kode';

  @override
  String get enterOtp => 'Indtast koden vi sendte til';

  @override
  String get resendOtp => 'Gensend kode';

  @override
  String resendOtpIn(int seconds) {
    return 'Gensend kode om ${seconds}s';
  }

  @override
  String get invalidOtp => 'Ugyldig bekræftelseskode';

  @override
  String get invalidCredentials => 'Forkert telefonnummer eller adgangskode.';

  @override
  String get otpSent => 'Bekræftelseskode sendt';

  @override
  String get errorsAuthPhoneAlreadyRegistered =>
      'Dette nummer er allerede registreret.';

  @override
  String get email => 'E-mail';

  @override
  String get enterEmail => 'Indtast din e-mail';

  @override
  String get signUpWithApple => 'Tilmeld med Apple';

  @override
  String get signUpWithGoogle => 'Tilmeld med Google';

  @override
  String get forgotPassword => 'Glemt adgangskode';

  @override
  String get password => 'Adgangskode';

  @override
  String get enterPassword => 'Indtast din adgangskode';

  @override
  String get signIn => 'Log ind';

  @override
  String get passwordRequiredForDriver =>
      'Login med adgangskode er påkrævet for chaufførkonti.';

  @override
  String get checkingSignInMethod => 'Tjekker loginmetode…';

  @override
  String get configFallback =>
      'Kunne ikke opdatere loginindstillinger. Bruger login med adgangskode.';

  @override
  String get updateRequiredTitle => 'Opdatering påkrævet';

  @override
  String get updateRequiredMessage =>
      'Installer den nyeste version af TaybGo Driver for at fortsætte.';

  @override
  String latestVersionLabel(String version) {
    return 'Nyeste version: $version';
  }

  @override
  String get updateNow => 'Opdater nu';

  @override
  String get checkAgain => 'Tjek igen';

  @override
  String get invalidUpdateUrl =>
      'Opdateringslinket er utilgængeligt. Prøv igen.';

  @override
  String get couldNotOpenLink => 'Kunne ikke åbne dette link.';

  @override
  String get driverApplication => 'Chauffør ansøgning';

  @override
  String get personalInfo => 'Personlige oplysninger';

  @override
  String get vehicleInfo => 'Køretøjsoplysninger';

  @override
  String get documents => 'Dokumenter';

  @override
  String get otherDocuments => 'Andre dokumenter';

  @override
  String get reviewSubmit => 'Gennemse & Indsend';

  @override
  String get fullName => 'Fulde navn';

  @override
  String get age => 'Fødselsdato';

  @override
  String get dateOfBirth => 'Fødselsdato';

  @override
  String get address => 'Adresse';

  @override
  String get addressStepTitle => 'Gemt adresse';

  @override
  String get addressStepSubtitle =>
      'Søg efter din hjemmeadresse, og vælg det rigtige Google-resultat.';

  @override
  String get addressOptionalSubtitle =>
      'Påkrævet — vælg en adresse fra Google, så vi kan bekræfte dit serviceområde.';

  @override
  String get addressRequired => 'Søg efter og vælg din adresse.';

  @override
  String get searchForAddress => 'Søg efter din adresse';

  @override
  String get searchAddressHint => 'Begynd at skrive gade, bygning eller sted';

  @override
  String get addressSelected => 'Adresse valgt';

  @override
  String get addressDetails => 'Adressedetaljer';

  @override
  String get addressSearchUnavailable =>
      'Adressesøgning er ikke konfigureret for denne build.';

  @override
  String get addressSearchError =>
      'Kunne ikke hente adresseresultater. Tjek forbindelsen og prøv igen.';

  @override
  String get noAddressResults =>
      'Ingen matchende adresser fundet. Prøv at tilføje by eller postnummer.';

  @override
  String get selectAddressSuggestion =>
      'Vælg en adresse fra Google-forslagene.';

  @override
  String get addressCoordinatesMissing =>
      'Dette resultat mangler placeringsdata. Vælg en anden adresse.';

  @override
  String get clearAddress => 'Ryd adresse';

  @override
  String get addressLabel => 'Adresselabel';

  @override
  String get addressLabelHint => 'f.eks. Hjem';

  @override
  String get fullAddress => 'Fulde adresse';

  @override
  String get fullAddressHint => 'f.eks. Hovedgaden 12, København';

  @override
  String get latitude => 'Breddegrad';

  @override
  String get latitudeHint => 'f.eks. 55.676100';

  @override
  String get longitude => 'Længdegrad';

  @override
  String get longitudeHint => 'f.eks. 12.568300';

  @override
  String get useCurrentLocation => 'Brug nuværende placering';

  @override
  String get streetName => 'Vejnavn';

  @override
  String get streetNameHint => 'f.eks. Hovedgaden';

  @override
  String get houseNumber => 'Husnummer';

  @override
  String get houseNumberHint => 'f.eks. 12';

  @override
  String get city => 'By';

  @override
  String get cityHint => 'f.eks. København';

  @override
  String get postalCode => 'Postnummer';

  @override
  String get postalCodeHint => 'f.eks. 1050';

  @override
  String get country => 'Land';

  @override
  String get countryHint => 'f.eks. DK';

  @override
  String get addressRequiredFields =>
      'Label, breddegrad, længdegrad og fuld adresse kræves samlet.';

  @override
  String get invalidLatitude =>
      'Indtast en gyldig breddegrad mellem -90 og 90.';

  @override
  String get invalidLongitude =>
      'Indtast en gyldig længdegrad mellem -180 og 180.';

  @override
  String get locationFetchFailed => 'Kunne ikke finde din nuværende placering.';

  @override
  String get vehicleType => 'Køretøjstype';

  @override
  String get selectVehicleType => 'Vælg køretøjstype';

  @override
  String get car => 'Bil';

  @override
  String get van => 'Varevogn';

  @override
  String get motorcycle => 'Motorcykel';

  @override
  String get bicycle => 'Cykel';

  @override
  String get scooter => 'Scooter';

  @override
  String get licensePlate => 'Nummerplade';

  @override
  String get vehicleModel => 'Køretøjsmodel';

  @override
  String get vehicleYear => 'Køretøjsår';

  @override
  String get vehicleColor => 'Køretøjsfarve';

  @override
  String get serviceType => 'Servicetype';

  @override
  String get selectServiceType => 'Hvilke tjenester vil du tilbyde?';

  @override
  String get foodDelivery => 'Madlevering';

  @override
  String get shipping => 'Fragt';

  @override
  String get taxi => 'Taxa';

  @override
  String get foodOrder => 'Madordre';

  @override
  String get shippingOrder => 'Forsendelsesordre';

  @override
  String get taxiRide => 'Taxatur';

  @override
  String get allOrders => 'Alle';

  @override
  String get uploadDocuments => 'Upload dokumenter';

  @override
  String get driversLicense => 'Kørekort';

  @override
  String get nationalId => 'Identitetskort';

  @override
  String get healthInsuranceDocument => 'Sygesikringsdokument';

  @override
  String get addressDocument => 'Adressedokument';

  @override
  String get bankDocument => 'Bankdokument';

  @override
  String get vehicleRegistration => 'Registreringsattest';

  @override
  String get insurance => 'Forsikring';

  @override
  String get profilePhoto => 'Profilbillede';

  @override
  String get uploadPhoto => 'Upload billede';

  @override
  String get takePhoto => 'Tag billede';

  @override
  String get chooseFromGallery => 'Vælg fra galleri';

  @override
  String get submitApplication => 'Indsend ansøgning';

  @override
  String get applicationSubmitted => 'Ansøgning indsendt';

  @override
  String get applicationPending => 'Din ansøgning er under gennemgang';

  @override
  String get applicationApproved => 'Ansøgning godkendt';

  @override
  String get applicationRejected => 'Ansøgning afvist';

  @override
  String get pendingApprovalMessage =>
      'Vi gennemgår dine dokumenter. Det tager normalt 24-48 timer.';

  @override
  String get vehicleChangeWarningTitle =>
      'Køretøjsændringer kræver godkendelse';

  @override
  String get vehicleChangeWarningMessage =>
      'Hvis du ændrer dine køretøjsoplysninger, sættes din konto på pause, indtil administrationen godkender opdateringen.';

  @override
  String get vehicleChangeWarningNote =>
      'Du kan ikke gå online eller modtage nye ordrer under denne gennemgang.';

  @override
  String get vehicleChangeWarningConfirm => 'Bekræft og gem';

  @override
  String get home => 'Hjem';

  @override
  String get orders => 'Ordrer';

  @override
  String get recentOrders => 'Seneste ordrer';

  @override
  String get earnings => 'Indtjening';

  @override
  String get profile => 'Profil';

  @override
  String get search => 'Søg';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get goOnline => 'Gå online';

  @override
  String get goOffline => 'Gå offline';

  @override
  String get tapToGoOnline => 'Tryk for at gå online';

  @override
  String get tapToGoOffline => 'Tryk for at gå offline';

  @override
  String get youAreOnline => 'Du er online og klar til at modtage ordrer';

  @override
  String get youAreOffline => 'Du er offline. Gå online for at modtage ordrer';

  @override
  String get newOrder => 'Ny ordre';

  @override
  String get newOrderTitle => 'Ny ordre!';

  @override
  String get newOrderSubtitle => 'Accepter før tiden løber ud';

  @override
  String get orderDetails => 'Ordredetaljer';

  @override
  String get navigate => 'Naviger';

  @override
  String get details => 'Detaljer';

  @override
  String get acceptOrder => 'Accepter ordre';

  @override
  String get rejectOrder => 'Afvis ordre';

  @override
  String get accept => 'Accepter';

  @override
  String get reject => 'Afvis';

  @override
  String acceptIn(int seconds) {
    return 'Accepter om ${seconds}s';
  }

  @override
  String get orderAccepted => 'Ordre accepteret';

  @override
  String get items => 'varer';

  @override
  String get time => 'Tid';

  @override
  String get orderRejected => 'Ordre afvist';

  @override
  String get orderCompleted => 'Ordre afsluttet';

  @override
  String get orderCancelled => 'Ordre annulleret';

  @override
  String get pending => 'Afventer';

  @override
  String get searchingForDriver => 'Søger chauffør';

  @override
  String get driverNotificationSent => 'Chaufførnotifikation sendt';

  @override
  String get rejected => 'Afvist';

  @override
  String get cancelled => 'Annulleret';

  @override
  String get delivered => 'Leveret';

  @override
  String get expired => 'Udløbet';

  @override
  String get restaurantDelivered => 'Leveret fra restaurant';

  @override
  String get pickup => 'Afhentning';

  @override
  String get dropoff => 'Levering';

  @override
  String get pickupLocation => 'Afhentningssted';

  @override
  String get dropoffLocation => 'Leveringssted';

  @override
  String get route => 'Rute';

  @override
  String get inProgress => 'I gang';

  @override
  String get headingToPickup => 'På vej til afhentningssted';

  @override
  String get headingToDropoff => 'På vej til leveringssted';

  @override
  String get atPickupLocation => 'Ved afhentningssted';

  @override
  String get atDropoffLocation => 'Ved leveringssted';

  @override
  String get orderId => 'Ordre-ID';

  @override
  String get customer => 'Kunde';

  @override
  String get itemsOrdered => 'Varer';

  @override
  String get callCustomer => 'Ring til kunde';

  @override
  String get distance => 'Afstand';

  @override
  String get estimatedTime => 'Anslået tid';

  @override
  String get yourDistanceTo => 'Din afstand til';

  @override
  String get km => 'km';

  @override
  String get min => 'min';

  @override
  String get startNavigation => 'Start navigation';

  @override
  String get arrivedAtPickup => 'Ankommet til afhentning';

  @override
  String get startDelivery => 'Start levering';

  @override
  String get arrivedAtDropoff => 'Ankommet til levering';

  @override
  String get completeOrder => 'Afslut ordre';

  @override
  String get markAsDelivered => 'Marker som leveret';

  @override
  String get acceptOrderConfirmation =>
      'Er du sikker på, at du vil acceptere denne ordre?';

  @override
  String get rejectOrderConfirmation =>
      'Er du sikker på, at du vil afvise denne ordre?';

  @override
  String get startDeliveryConfirmation =>
      'Bekræft at du har afhentet ordren og påbegynder leveringen?';

  @override
  String get arrivedAtDropoffConfirmation =>
      'Bekræft at du er ankommet til leveringsstedet?';

  @override
  String get completeOrderConfirmation =>
      'Bekræft at du har afsluttet denne levering?';

  @override
  String get updatingStatus => 'Opdaterer status...';

  @override
  String get tip => 'Drikkepenge';

  @override
  String get earnings_label => 'Indtjening';

  @override
  String get deliveryFee => 'Leveringsgebyr';

  @override
  String get driverDeliveryFee => 'Chaufførens leveringsgebyr';

  @override
  String get requiredVehicle => 'Påkrævet køretøj';

  @override
  String get packageDetails => 'Pakkedetaljer';

  @override
  String get packageSize => 'Størrelse';

  @override
  String get packageWeight => 'Vægt';

  @override
  String get packageContents => 'Indhold';

  @override
  String get rideDetails => 'Turdetaljer';

  @override
  String get deliveryInstructions => 'Instruktioner';

  @override
  String get typeDetailsUnavailable =>
      'Yderligere detaljer vises, når de leveres af dispatch.';

  @override
  String get headToPassenger => 'Kør til passager';

  @override
  String get passengerDroppedOff => 'Passager sat af';

  @override
  String get completeRide => 'Afslut tur';

  @override
  String get acceptRide => 'Accepter tur';

  @override
  String get acceptShippingOrder => 'Accepter forsendelse';

  @override
  String get total => 'Total';

  @override
  String get currentOrders => 'Aktuelle ordrer';

  @override
  String get orderHistory => 'Ordrehistorik';

  @override
  String get noOrdersYet => 'Ingen ordrer endnu';

  @override
  String get noActiveOrders => 'Ingen aktive ordrer';

  @override
  String get waitingForOrders => 'Venter på nye ordrer...';

  @override
  String get totalOrders => 'Samlede ordrer';

  @override
  String get totalEarnings => 'Samlet indtjening';

  @override
  String get avgTripTime => 'Gns. rejsetid';

  @override
  String get completionRate => 'Fuldførelsesrate';

  @override
  String get rating => 'Bedømmelse';

  @override
  String get todayEarnings => 'Dagens indtjening';

  @override
  String get weeklyEarnings => 'Ugentlig indtjening';

  @override
  String get monthlyEarnings => 'Månedlig indtjening';

  @override
  String get lastMonthEarnings => 'Sidste måneds indtjening';

  @override
  String get viewPayslips => 'Se lønsedler';

  @override
  String get payslipsSentEmail => 'Lønsedler sendes til din e-mail';

  @override
  String get settings => 'Indstillinger';

  @override
  String get language => 'Sprog';

  @override
  String get english => 'Engelsk';

  @override
  String get german => 'Tysk';

  @override
  String get french => 'Fransk';

  @override
  String get arabic => 'Arabisk';

  @override
  String get luxembourgish => 'Luxembourgsk';

  @override
  String get italian => 'Italiensk';

  @override
  String get dutch => 'Hollandsk';

  @override
  String get swedish => 'Svensk';

  @override
  String get norwegian => 'Norsk';

  @override
  String get danish => 'Dansk';

  @override
  String get finnish => 'Finsk';

  @override
  String get theme => 'Tema';

  @override
  String get lightMode => 'Lys tilstand';

  @override
  String get darkMode => 'Mørk tilstand';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get notifications => 'Notifikationer';

  @override
  String get orderNotifications => 'Ordrenotifikationer';

  @override
  String get promotionalNotifications => 'Kampagnenotifikationer';

  @override
  String get soundEnabled => 'Lyd aktiveret';

  @override
  String get vibrationEnabled => 'Vibration aktiveret';

  @override
  String get notificationSoundRepeats => 'Gentagelser af notifikationslyd';

  @override
  String notificationSoundRepeatsEnabledDesc(int count) {
    return 'Afspil signallyden $count gang(e) for hver notifikation.';
  }

  @override
  String get notificationSoundRepeatsDisabledDesc =>
      'Aktiv?r lyd f?rst for at v?lge, hvor mange gange signalet skal gentages.';

  @override
  String get notificationSoundRepeatsPickerDesc =>
      'V?lg, hvor mange gange signallyden skal gentages for hver notifikation.';

  @override
  String get notificationRepeatTime => '1 gang';

  @override
  String notificationRepeatTimes(int count) {
    return '$count gange';
  }

  @override
  String get noNotifications => 'Ingen notifikationer endnu';

  @override
  String get noNotificationsDesc => 'Dine notifikationer vises her';

  @override
  String get today => 'I dag';

  @override
  String get yesterday => 'I går';

  @override
  String get earlier => 'Tidligere';

  @override
  String get markAllRead => 'Marker alle som læst';

  @override
  String get clearAll => 'Ryd alle';

  @override
  String get newOrderReceived => 'Ny ordre modtaget';

  @override
  String get orderAcceptedNotif => 'Ordre accepteret';

  @override
  String get orderDeliveredNotif => 'Ordre leveret';

  @override
  String get earningsReceived => 'Indtjening modtaget';

  @override
  String get weeklyReportReady => 'Ugerapporten er klar';

  @override
  String get accountUpdated => 'Konto opdateret';

  @override
  String get account => 'Konto';

  @override
  String get editProfile => 'Rediger profil';

  @override
  String get currentAddress => 'Nuværende adresse';

  @override
  String get editAddress => 'Rediger adresse';

  @override
  String get saveAddress => 'Gem adresse';

  @override
  String get noAddressAdded => 'Ingen adresse tilføjet endnu';

  @override
  String get addressUpdatedSuccessfully => 'Adresse opdateret';

  @override
  String get failedToUpdateAddress => 'Kunne ikke opdatere adresse';

  @override
  String get changePassword => 'Skift adgangskode';

  @override
  String get privacyPolicy => 'Privatlivspolitik';

  @override
  String get termsOfService => 'Servicevilkår';

  @override
  String get helpSupport => 'Hjælp & Support';

  @override
  String get contactUs => 'Kontakt os';

  @override
  String get logout => 'Log ud';

  @override
  String get logoutConfirm => 'Er du sikker på, at du vil logge ud?';

  @override
  String get deleteAccount => 'Slet konto';

  @override
  String get deleteAccountConfirm =>
      'Er du sikker på, at du vil slette din konto? Denne handling kan ikke fortrydes.';

  @override
  String get networkError => 'Netværksfejl. Tjek din forbindelse.';

  @override
  String get somethingWentWrong => 'Noget gik galt. Prøv igen.';

  @override
  String get sessionExpired => 'Session udløbet. Log ind igen.';

  @override
  String get locationPermissionDenied => 'Placeringstilladelse nægtet';

  @override
  String get enableLocationServices =>
      'Aktivér placeringstjenester for at fortsætte';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get goodMorning => 'God morgen';

  @override
  String get goodAfternoon => 'God eftermiddag';

  @override
  String get goodEvening => 'God aften';

  @override
  String get locationRequired => 'Placering påkrævet';

  @override
  String get enableLocationAccess =>
      'Aktivér placeringsadgang for at modtage ordrer.';

  @override
  String get enable => 'Aktivér';

  @override
  String get pleaseEnableLocationInSettings =>
      'Aktivér placering i indstillingerne.';

  @override
  String get backgroundLocationTitle => 'Tillad placering i baggrunden';

  @override
  String get backgroundLocationMessage =>
      'For at TaybGo kan sende din placering, når appen er i baggrunden, skal du åbne indstillingerne og vælge „Tillad altid“.';

  @override
  String get gpsDisabled => 'GPS deaktiveret';

  @override
  String get pleaseEnableGps => 'Aktivér GPS for at modtage ordrer.';

  @override
  String get failedToUpdateStatus => 'Kunne ikke opdatere status';

  @override
  String get ok => 'OK';

  @override
  String get accountUnderReview => 'Konto under gennemgang';

  @override
  String get accountBeingVerified =>
      'Din konto verificeres. Du bliver underrettet, når den er godkendt.';

  @override
  String get receivingOrders => 'Modtager ordrer';

  @override
  String get goOnlineToStart => 'Gå online for at starte';

  @override
  String get noRecentOrders => 'Ingen seneste ordrer';

  @override
  String get headToPickup => 'Kør til afhentning';

  @override
  String get onTheWay => 'På vej';

  @override
  String get atDelivery => 'Ved levering';

  @override
  String get continueText => 'Fortsæt';

  @override
  String get week => 'Uge';

  @override
  String get month => 'Måned';

  @override
  String get avgPerOrder => 'Gns./Ordre';

  @override
  String get allTime => 'Samlet';

  @override
  String get noEarningsData => 'Ingen indtjeningsdata';

  @override
  String get completeOrdersToSeeEarnings =>
      'Afslut ordrer for at se din indtjening';

  @override
  String get verified => 'Verificeret';

  @override
  String get approved => 'Godkendt';

  @override
  String joinedOn(Object date) {
    return 'Tilmeldt $date';
  }

  @override
  String get driver => 'Chauffør';

  @override
  String get knowledgeBase => 'Vidensbase';

  @override
  String get searchForHelp => 'Søg efter hjælp...';

  @override
  String get noArticlesFound => 'Ingen artikler fundet';

  @override
  String get tryDifferentSearch => 'Prøv et andet søgeord';

  @override
  String get noCategoriesAvailable => 'Ingen kategorier tilgængelige';

  @override
  String articlesCount(int count) {
    return '$count artikler';
  }

  @override
  String get articleNotFound => 'Artikel ikke fundet';

  @override
  String get wasArticleHelpful => 'Var denne artikel nyttig?';

  @override
  String get thankYouFeedback => 'Tak for din feedback!';

  @override
  String get willImproveArticle =>
      'Vi vil arbejde på at forbedre denne artikel.';

  @override
  String get relatedArticles => 'Relaterede artikler';

  @override
  String get kbTip => 'Tip';

  @override
  String get kbWarning => 'Advarsel';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get article => 'Artikel';

  @override
  String get browseKnowledgeBase => 'Gennemse vidensbasen';

  @override
  String sectionsCount(int count) {
    return '$count sektioner';
  }

  @override
  String minRead(int count) {
    return '$count min læsning';
  }

  @override
  String get tourAccountUnderReviewTitle => 'Konto under gennemgang';

  @override
  String get tourAccountUnderReviewDesc =>
      'Din konto verificeres. Du kan udforske appen, mens du venter på godkendelse.';

  @override
  String get tourGoOnlineTitle => 'Gå online for at modtage ordrer';

  @override
  String get tourGoOnlineDesc =>
      'Slå denne kontakt til, når du er klar til at acceptere leveringer. Du kan gå offline når som helst.';

  @override
  String get tourDailyStatsTitle => 'Din daglige statistik';

  @override
  String get tourDailyStatsDesc =>
      'Følg dine ordrer, indtjening og bedømmelse her. Statistikken opdateres i realtid.';

  @override
  String get tourNewOrderTitle => 'Ny ordre modtaget!';

  @override
  String get tourNewOrderDesc =>
      'Sådan ser nye ordrer ud. Gennemse afhentning, levering, afstand og betaling.';

  @override
  String get tourOrdersTabTitle => 'Ordrer-fane';

  @override
  String get tourOrdersTabDesc =>
      'Skift mellem aktuelle ordrer og ordrehistorik.';

  @override
  String get tourTotalEarningsTitle => 'Din samlede indtjening';

  @override
  String get tourTotalEarningsDesc =>
      'Følg al din indtjening her — grundløn, drikkepenge og bonusser.';

  @override
  String get tourEarningsBreakdownTitle => 'Indtjeningsoversigt';

  @override
  String get tourEarningsBreakdownDesc =>
      'Se dine samlede ordrer og gennemsnitlige indtjening pr. ordre.';

  @override
  String get tourRouteDetailsTitle => 'Rutedetaljer';

  @override
  String get tourRouteDetailsDesc =>
      'Se den fulde afhentnings- og leveringsrute med adresser, afstand og anslået tid.';

  @override
  String get tourYourEarningsTitle => 'Din indtjening';

  @override
  String get tourYourEarningsDesc =>
      'Se den fulde betalingsoversigt — leveringsgebyr, drikkepenge og samlet udbetaling.';

  @override
  String get tourNavActionsTitle => 'Navigation & Handlinger';

  @override
  String get tourNavActionsDesc =>
      'Naviger til afhentning/levering eller opdater ordrestatus undervejs.';

  @override
  String get tourTurnByTurnTitle => 'Trin-for-trin navigation';

  @override
  String get tourTurnByTurnDesc =>
      'Følg realtidsanvisninger til dit afhentnings- eller leveringssted.';

  @override
  String get tourTripControlsTitle => 'Turkontroller';

  @override
  String get tourTripControlsDesc =>
      'Skift mellem afhentnings- og leveringsruter, se destinationsdetaljer og indtjening.';

  @override
  String get tourUpdateStatusTitle => 'Opdater status';

  @override
  String get tourUpdateStatusDesc =>
      'Tryk for at markere vigtige milepæle — På vej, Leveret eller Afsluttet.';

  @override
  String get tourAppSettingsTitle => 'App-indstillinger';

  @override
  String get tourAppSettingsDesc =>
      'Skift sprog, tema og få adgang til vidensbasen for hjælp.';

  @override
  String get tourKnowledgeBaseTitle => 'Vidensbase';

  @override
  String get tourKnowledgeBaseDesc =>
      'Gennemse trin-for-trin guider, tips og svar på ofte stillede spørgsmål.';

  @override
  String get tourSkipBtn => 'Spring over';

  @override
  String get tourBackBtn => 'Tilbage';

  @override
  String get tourNextBtn => 'Næste';

  @override
  String get tourDoneBtn => 'Færdig';

  @override
  String get tourWelcomeTitle => 'Velkommen til TaybGo!';

  @override
  String get tourWelcomeDesc =>
      'Tag en hurtig rundtur for at lære, hvordan appen bruges';

  @override
  String get tourSkipForNow => 'Spring over for nu';

  @override
  String get tourStartBtn => 'Start rundtur';

  @override
  String get tourCompleteTitle => 'Rundtur afsluttet!';

  @override
  String get tourCompleteDesc =>
      'Du er klar til at begynde at acceptere ordrer og tjene med TaybGo!';

  @override
  String get tourBrowseKb => 'Gennemse vidensbasen';

  @override
  String get tourGetStarted => 'Kom i gang';

  @override
  String get selectCountry => 'Vælg land';

  @override
  String get searchCountry => 'Søg land...';

  @override
  String get secure => 'Sikker';

  @override
  String get wellSendVerificationCode => 'Vi sender dig en bekræftelseskode';

  @override
  String get byConsentTerms =>
      'Ved at fortsætte accepterer du vores vilkår og privatlivspolitik';

  @override
  String get otpSentSuccessfully => 'Bekræftelseskode sendt';

  @override
  String resendIn(int seconds) {
    return 'Gensend om ${seconds}s';
  }

  @override
  String get resendCode => 'Gensend kode';

  @override
  String get verify => 'Bekræft';

  @override
  String get tellUsAboutYourself => 'Fortæl os om dig selv';

  @override
  String get basicInfoSubtitle =>
      'Vi har brug for nogle grundlæggende oplysninger for at oprette din chaufførkonto';

  @override
  String get enterYourFullName => 'Indtast dit fulde navn';

  @override
  String get notAvailable => 'Ikke tilgængelig';

  @override
  String get verifiedViaOtp => 'Verificeret via OTP';

  @override
  String get selectYourVehicle => 'Vælg dit køretøj';

  @override
  String get vehicleStepSubtitle =>
      'Vælg den køretøjstype, du vil bruge til leveringer';

  @override
  String get chooseYourServices => 'Vælg dine tjenester';

  @override
  String get servicesStepSubtitle => 'Vælg de leveringstyper, du vil acceptere';

  @override
  String get deliverFoodDesc => 'Lever mad fra restauranter';

  @override
  String get deliverPackagesDesc => 'Lever pakker og forsendelser';

  @override
  String get transportPassengersDesc => 'Transporter passagerer';

  @override
  String get changeServiceLater =>
      'Du kan ændre dine servicepræferencer senere i indstillingerne';

  @override
  String get back => 'Tilbage';

  @override
  String get completeRegistration => 'Afslut registrering';

  @override
  String get pleaseEnterYourName => 'Indtast dit navn';

  @override
  String get pleaseSelectService => 'Vælg mindst én servicetype';

  @override
  String get pleaseUploadDriversLicense => 'Upload dit kørekort';

  @override
  String get pleaseUploadNationalId => 'Upload dit nationale ID';

  @override
  String pleaseUploadDocument(Object documentName) {
    return 'Upload $documentName';
  }

  @override
  String get registrationFailed => 'Registrering mislykkedes. Prøv igen.';

  @override
  String get stepPersonal => 'Personligt';

  @override
  String get stepVehicle => 'Køretøj';

  @override
  String get stepServices => 'Tjenester';

  @override
  String applicationStepProgress(int current, int total) {
    return 'Trin $current af $total';
  }

  @override
  String applicationNextStep(String step) {
    return 'Næste: $step';
  }

  @override
  String get ecoFriendlyOption => 'Miljøvenlig mulighed';

  @override
  String get fastAndAgile => 'Hurtig og adræt';

  @override
  String get mostVersatile => 'Mest alsidig';

  @override
  String get largeDeliveries => 'Store leveringer';

  @override
  String get deleteDataWarning =>
      'Dette sletter permanent alle dine data, herunder profil, bedømmelser og ordrehistorik.';

  @override
  String get finalConfirmation => 'Sidste bekræftelse';

  @override
  String get finalDeleteWarning =>
      'Er du helt sikker? Denne handling er irreversibel, og du mister alle dine data.';

  @override
  String get deleteMyAccount => 'Slet min konto';

  @override
  String get deletingAccount => 'Sletter konto...';

  @override
  String get accountDeletedSuccessfully => 'Konto slettet';

  @override
  String failedToDeleteAccount(String error) {
    return 'Kunne ikke slette konto: $error';
  }

  @override
  String get justNow => 'Lige nu';

  @override
  String minutesAgo(int minutes) {
    return '${minutes}m siden';
  }

  @override
  String hoursAgo(int hours) {
    return '${hours}t siden';
  }

  @override
  String daysAgo(int days) {
    return '${days}d siden';
  }

  @override
  String get clearAllNotificationsConfirm =>
      'Er du sikker på, at du vil rydde alle notifikationer?';

  @override
  String get failedToLoadNotifications => 'Kunne ikke indlæse notifikationer';

  @override
  String get calculatingRoute => 'Beregner rute...';

  @override
  String get orderNotFound => 'Ordre ikke fundet';

  @override
  String get goBack => 'Gå tilbage';

  @override
  String get gpsUnavailableTapRetry =>
      'GPS utilgængelig. Tryk for at prøve igen.';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get fetchingLocation => 'Henter placering...';

  @override
  String secondsAgo(int seconds) {
    return '${seconds}s siden';
  }

  @override
  String get subtotal => 'Subtotal';

  @override
  String get orderType => 'Type';

  @override
  String get created => 'Oprettet';

  @override
  String get accepted => 'Accepteret';

  @override
  String get completed => 'Afsluttet';

  @override
  String get orderPaid => 'Betalt';

  @override
  String get orderPaidDescription => 'Ingen kontantopkrævning nødvendig';

  @override
  String get collectCash => 'Opkræv kontant';

  @override
  String get collectCashReminder => 'Husk at opkræve betaling fra kunden';

  @override
  String collectCashAmountReminder(String amount) {
    return 'Opkræv $amount fra kunden før afslutning.';
  }

  @override
  String get locationPermissionLostWhileOnline =>
      'Placeringsadgang er deaktiveret. Du modtager ikke ordrer, før den er aktiveret.';

  @override
  String get batteryOptimizationTitle => 'Slå batterioptimering fra';

  @override
  String get batteryOptimizationMessage =>
      'For at holde liveplacering aktiv i baggrunden skal du sætte TaybGo Driver til ubegrænset batteribrug i Android-indstillingerne.';

  @override
  String get batteryOptimizationBannerMessage =>
      'Batterioptimering kan sætte liveplacering på pause, mens du er online. Sæt TaybGo Driver til ubegrænset batteribrug.';

  @override
  String get profileUpdatedSuccessfully => 'Profil opdateret';

  @override
  String get failedToUpdateProfile => 'Kunne ikke opdatere profil';

  @override
  String get supportTickets => 'Supporthenvendelser';

  @override
  String get supportFilterAll => 'Alle';

  @override
  String get supportFilterOpen => 'Åben';

  @override
  String get supportFilterInProgress => 'I gang';

  @override
  String get supportFilterClosed => 'Lukket';

  @override
  String get supportStatusOpen => 'Åben';

  @override
  String get supportStatusInProgress => 'I gang';

  @override
  String get supportStatusClosed => 'Lukket';

  @override
  String get supportPriorityLow => 'Lav';

  @override
  String get supportPriorityMedium => 'Medium';

  @override
  String get supportPriorityHigh => 'Høj';

  @override
  String get supportNoTickets => 'Ingen henvendelser endnu';

  @override
  String get supportNoTicketsDesc =>
      'Opret en henvendelse, hvis du har brug for hjælp';

  @override
  String get supportCreateTicket => 'Opret henvendelse';

  @override
  String get supportTicketCreated => 'Henvendelse oprettet';

  @override
  String get supportRelatedOrder => 'Relateret ordre';

  @override
  String get supportSubject => 'Emne';

  @override
  String get supportSubjectHint => 'Kort beskrivelse af dit problem';

  @override
  String get supportSubjectRequired => 'Emne er påkrævet';

  @override
  String get supportMessage => 'Besked';

  @override
  String get supportMessageHint => 'Beskriv dit problem i detaljer...';

  @override
  String get supportMessageRequired => 'Besked er påkrævet';

  @override
  String get supportSubmitTicket => 'Indsend henvendelse';

  @override
  String get supportSelectOrder => 'Vælg en ordre (valgfrit)';

  @override
  String get supportNoOrder => 'Ingen specifik ordre';

  @override
  String get supportTicketDetail => 'Henvendelsesdetaljer';

  @override
  String get supportNoMessages => 'Ingen beskeder endnu';

  @override
  String get supportTypeMessage => 'Skriv en besked...';

  @override
  String get supportTicketClosed => 'Denne henvendelse er lukket';

  @override
  String get enterAge => 'Vælg din fødselsdato';

  @override
  String get carSize => 'Bilstørrelse';

  @override
  String get selectCarSize => 'Vælg bilstørrelse';

  @override
  String get carSizeX => 'Standard (X)';

  @override
  String get carSizeComfort => 'Comfort';

  @override
  String get carSizeXL => 'XL';

  @override
  String get carSizeBlack => 'Black';

  @override
  String get vehicleMake => 'Bilmærke';

  @override
  String get enterVehicleMake => 'f.eks. Toyota, VW';

  @override
  String get enterVehicleModel => 'f.eks. Corolla, Golf';

  @override
  String get enterVehiclePlateNumber => 'f.eks. AB 12 345';

  @override
  String get enterVehicleColor => 'f.eks. Hvid, Sort';

  @override
  String get enterVehicleYear => 'f.eks. 2020';

  @override
  String get selectVehicleYear => 'Vælg årgang';

  @override
  String get vehicleDetailsTitle => 'Køretøjsdetaljer';

  @override
  String get vehicleDetailsSubtitle => 'Fortæl os mere om dit køretøj';

  @override
  String get stepDetails => 'Detaljer';

  @override
  String get stepDocuments => 'Dokumenter';

  @override
  String get documentsTitle => 'Upload dokumenter';

  @override
  String get documentsSubtitle =>
      'Upload alle påkrævede dokumenter for at fuldføre din ansøgning';

  @override
  String get tapToUpload => 'Tryk for at uploade';

  @override
  String get uploadingFile => 'Uploader...';

  @override
  String get uploadFailed => 'Upload mislykkedes. Tryk for at prøve igen.';

  @override
  String get uploaded => 'Uploadet';

  @override
  String get changePhoto => 'Skift';

  @override
  String get camera => 'Kamera';

  @override
  String get gallery => 'Galleri';

  @override
  String get file => 'Fil';

  @override
  String get pleaseEnterAge => 'Vælg venligst din fødselsdato';

  @override
  String get invalidAge => 'Chauffører skal være mellem 18 og 80 år';

  @override
  String get pleaseSelectCarSize => 'Vælg en bilstørrelse';

  @override
  String get pleaseEnterPlateNumber => 'Indtast nummerplade';

  @override
  String get pleaseEnterVehicleColor => 'Indtast køretøjets farve';

  @override
  String get pleaseEnterVehicleMake => 'Indtast køretøjets mærke';

  @override
  String get pleaseEnterVehicleModel => 'Indtast køretøjets model';

  @override
  String get pleaseEnterVehicleYear => 'Indtast køretøjets årgang';

  @override
  String get invalidVehicleYear => 'Vælg en gyldig årgang';

  @override
  String get dropOrder => 'Slip ordre';

  @override
  String get dropOrderDescription =>
      'Returnér denne accepterede ordre til dispatch, så en anden chauffør kan tage den.';

  @override
  String get dropOrderConfirmation =>
      'Er du sikker på, at du vil slippe denne ordre? Den fjernes fra dine aktive ordrer.';

  @override
  String get dropOrderWarning =>
      'Denne handling er kun tilgængelig før afhentning.';

  @override
  String get keepOrder => 'Behold ordre';

  @override
  String get orderDroppedSuccessfully => 'Ordre returneret til dispatch';

  @override
  String get failedToDropOrder => 'Kunne ikke slippe ordren. Prøv igen.';

  @override
  String get orderAlreadyTaken =>
      'Denne ordre er allerede taget af en anden chauffør';

  @override
  String get orderSuggestionExpired => 'Dette ordretilbud er udløbet';

  @override
  String get failedToAcceptOrder => 'Kunne ikke acceptere ordre. Prøv igen.';

  @override
  String get failedToRejectOrder => 'Kunne ikke afvise ordre';

  @override
  String get changelog => 'Ændringslog';

  @override
  String get changelogTitle => 'Hvad er nyt';

  @override
  String get changelogSubtitle =>
      'Få et hurtigt overblik over de seneste forbedringer i TaybGo Driver.';

  @override
  String get changelogCurrent => 'Aktuel';

  @override
  String get changelogBuild => 'Build';

  @override
  String get changelogReleased => 'Udgivet';

  @override
  String get changelogReleaseNotes => 'Udgivelsesnoter';

  @override
  String get changelogHighlights => 'Højdepunkter';

  @override
  String get changelogFixes => 'Rettelser';

  @override
  String get changelogImprovements => 'Forbedringer';

  @override
  String get changelogStability => 'Stabilitet';

  @override
  String get changelogPlatform => 'Platform';

  @override
  String get changelogRelease => 'Udgivelse';

  @override
  String get changelogDateAug24 => '24. august 2026';

  @override
  String get changelogVersion101618WebPlaces =>
      'Adresse-autofuldførelse på web bruger nu Google Maps JavaScript API med kompatibilitetsfallback.';

  @override
  String get changelogVersion101618AddressConfig =>
      'Google Places-konfiguration er centraliseret via build-miljøet.';

  @override
  String get changelogVersion101618ReleaseGuard =>
      'Android release-builds blokerer nu manglende eller ugyldig Places-konfiguration.';

  @override
  String get changelogVersion101618Release =>
      'Udgivet TaybGo Driver version 1.0.16+18.';

  @override
  String get changelogVersion101517Authentication =>
      'Login følger nu live backend-politik og bruger automatisk adgangskode eller OTP.';

  @override
  String get changelogVersion101517Password =>
      'Tilføjet sikkert password-login for chaufførkonti med fortsat OTP-understøttelse.';

  @override
  String get changelogVersion101517Updates =>
      'Tilføjet skærm for påkrævet opdatering for ikke-understøttede appversioner.';

  @override
  String get changelogVersion101517Legal =>
      'Links til vilkår og privatliv hentes nu fra offentlig appkonfiguration.';

  @override
  String get changelogVersion101517Reliability =>
      'Forbedret fejlhåndtering, opstartstimeouts, validering og layout på små skærme.';

  @override
  String get changelogVersion101517Release =>
      'Udgivet TaybGo Driver version 1.0.15+17.';

  @override
  String get changelogDateAug20 => '20. august 2026';

  @override
  String get changelogVersion101416ApplicationFlow =>
      'Ansøgningsflowet opdelt i fem klare trin med bedre vejledning og validering.';

  @override
  String get changelogVersion101416Address =>
      'Påkrævet Google Places-adressesøgning med komplette koordinater og adressedata.';

  @override
  String get changelogVersion101416ProfileAddress =>
      'Rediger profil viser gemt adresse med direkte genvej til Google Places-editor.';

  @override
  String get changelogVersion101416Vehicle =>
      'Komplette køretøjsoplysninger og årgangsvælger fra 1960 til næste år.';

  @override
  String get changelogVersion101416Documents =>
      'Forbedret visning af påkrævede dokumenter, uploads og fejlfeedback.';

  @override
  String get changelogVersion101416DriverFee =>
      'Indgående ordrer viser nu chaufførens leveringsgebyr og evt. kontantbeløb til opkrævning.';

  @override
  String get changelogVersion101416OrderTypes =>
      'Tilpassede visninger til Mad, Forsendelse og Taxi med alle relevante detaljer.';

  @override
  String get changelogVersion101416History =>
      'Tilføjet filtre til Mad, Forsendelse og Taxi i ordrehistorikken.';

  @override
  String get changelogVersion101416Earnings =>
      'Startside og indtjeningsoversigter forbundet til reelle indtægtsdata med dato- og typefiltre.';

  @override
  String get changelogVersion101416Reliability =>
      'Forbedret opdatering af accepterede og aktive ordrer samt API-statushåndtering.';

  @override
  String get changelogVersion101416Release =>
      'Udgivet chaufførapp version 1.0.14+16.';

  @override
  String get changelogDateAug9 => '9. august 2026';

  @override
  String get changelogDateAug11 => '11. august 2026';

  @override
  String get changelogVersion1013Address =>
      'Tilføjede valgfri, strukturerede chaufføradresser med koordinater og komplette adresseoplysninger under registrering og profilredigering.';

  @override
  String get changelogVersion1013Status =>
      'Adresseændringer alene bruger nu delvise PATCH-anmodninger og bevarer en godkendt chaufførs status.';

  @override
  String get changelogVersion1013Release =>
      'Driver-appen blev udgivet i version 1.0.13+15.';

  @override
  String get changelogDateMay31 => '31. maj 2026';

  @override
  String get changelogDateMay24 => '24. maj 2026';

  @override
  String get changelogDateMay13 => '13. maj 2026';

  @override
  String get changelogDateMay11 => '11. maj 2026';

  @override
  String get changelogCurrentTaxi =>
      'Begrænsede valg af taxitjenesten til bildrivere og forhindrede cykeldrivere i at aktivere den under registrering og profilredigering.';

  @override
  String get changelogVersion1113Upload =>
      'Reducerede hukommelsesforbruget ved webuploads for at gøre dokumentuploads mere pålidelige på enheder med begrænsede ressourcer.';

  @override
  String get changelogCurrentChangelog =>
      'Tilføjede en lokaliseret, udvidelig ændringslog til Profil med udgivelseshistorik, buildnumre, datoer og udgivelsesnoter.';

  @override
  String get changelogVersion1113Version =>
      'Tilføjede appens version og udgivelsesdato til login-skærmen og webstartskærmen.';

  @override
  String get changelogCurrentRelease =>
      'Opdaterede appen til version 1.0.12+14 med de seneste forbedringer af driverappen.';

  @override
  String get changelogVersion1113Release =>
      'Opdaterede Play Store-buildet til version 1.0.11+13 (versionskode 13).';

  @override
  String get changelogVersion1112Release =>
      'Udgav driverappen i version 1.0.11+12 og registrerede dens udgivelsesmetadata.';

  @override
  String get changelogVersion1011Documents =>
      'Tilføjede validering af påkrævede dokumenter for bildrivere.';

  @override
  String get changelogVersion1011Uploads =>
      'Gjorde påkrævede dokumenter tydelige og forbedrede håndteringen af uploadstatus.';

  @override
  String get changelogVersion1011Feedback =>
      'Forbedrede validering og fejlfeedback ved lagring af profilændringer.';

  @override
  String get changelogVersion1011Release =>
      'Udgav driverappen i version 1.0.10+11.';

  @override
  String get changelogVersion0910Crashlytics =>
      'Tilføjede Crashlytics-rapportering af alvorlige fejl i release-builds.';

  @override
  String get changelogVersion0910Notifications =>
      'Forbedrede notifikationernes livscyklus, deduplikering og håndtering af ordre-notifikationer.';

  @override
  String get changelogVersion0910Platform =>
      'Opdaterede releasekonfigurationen for Android, iOS, macOS og web med udviklings- og produktionsflavors.';

  @override
  String get changelogVersion0910Release =>
      'Udgav driverappen i version 1.0.9+10.';

  @override
  String get notificationsAllRead => 'Alt læst';

  @override
  String notificationsNewCount(String count) {
    return '$count nye';
  }

  @override
  String notificationsUnreadCount(int count) {
    return '$count ulæste notifikationer';
  }

  @override
  String get enterYourEmail => 'Indtast din e-mailadresse';

  @override
  String get pleaseEnterYourEmail => 'Indtast venligst din e-mailadresse';

  @override
  String get pleaseEnterValidEmail =>
      'Indtast venligst en gyldig e-mailadresse';

  @override
  String get emailRequiredTitle => 'Tilføj din e-mailadresse';

  @override
  String get emailRequiredMessage =>
      'En gyldig e-mailadresse er nu påkrævet for alle TaybGo-chauffører. Tilføj venligst din e-mail for at fortsætte.';

  @override
  String get saveEmail => 'Gem e-mail';

  @override
  String get cashToCollect => 'Kontant at opkræve';

  @override
  String cashToCollectAmount(String amount) {
    return 'Kontant at opkræve: $amount';
  }

  @override
  String get paidViaGiftCard => 'Betalt med gavekort';

  @override
  String get paidInFullViaWallet => 'Betalt med gavekort-wallet';

  @override
  String get ordersWillAppearHere => 'Dine ordrer vises her';

  @override
  String get improveLiveLocationTitle => 'Forbedr live-lokation';

  @override
  String improveLiveLocationMessage(String permission) {
    return 'Du er online nu. For mest pålidelig ordre-matching og sporing skal du indstille lokationsadgang til \"$permission\".';
  }

  @override
  String get locationPermissionAlways => 'Altid';

  @override
  String get locationPermissionAllowAllTime => 'Tillad altid';

  @override
  String get improveLiveLocationStepsIos =>
      'Åbn Indstillinger, vælg Lokalitet, og vælg derefter Altid.';

  @override
  String get improveLiveLocationStepsAndroid =>
      'Åbn App-indstillinger, vælg Tilladelser > Placering, og vælg Tillad altid.';

  @override
  String get later => 'Senere';

  @override
  String get openSettings => 'Åbn indstillinger';

  @override
  String get pendingApprovalWhatHappensNext => 'Hvad sker der nu';

  @override
  String get pendingApprovalStepReview => 'Vi gennemgår din ansøgning';

  @override
  String get pendingApprovalStepNotified => 'Du får besked ved godkendelse';

  @override
  String get pendingApprovalStepStartEarning => 'Begynd at tjene på leveringer';

  @override
  String get selectLanguage => 'Vælg sprog';

  @override
  String get orderIdCopied => 'Ordre-ID kopieret';

  @override
  String get adminSupport => 'Admin Support';

  @override
  String get navTurnLeft => 'Drej til venstre';

  @override
  String get navTurnRight => 'Drej til højre';

  @override
  String get navSlightLeft => 'Hold svagt til venstre';

  @override
  String get navSlightRight => 'Hold svagt til højre';

  @override
  String navTurnDirection(String direction) {
    return 'Drej $direction';
  }

  @override
  String get navContinueStraight => 'Fortsæt ligeud';

  @override
  String get navEnterRoundabout => 'Kør ind i rundkørslen';

  @override
  String get navArriveAtDestination => 'Ankommet til destinationen';

  @override
  String get navHeadTowards => 'Kør mod';

  @override
  String get navContinue => 'Fortsæt';

  @override
  String navOntoRoad(String instruction, String roadName) {
    return '$instruction ad $roadName';
  }

  @override
  String get navHeadTowardsDestination => 'Kør mod destinationen';

  @override
  String get couldNotGetLocation => 'Kunne ikke hente lokation';

  @override
  String get navDemoInstruction => 'Drej til højre ad Main Street';

  @override
  String get generalMarket => 'Dagligvarebutik';

  @override
  String get orderUpdatedByStoreTitle => 'Ordre opdateret af butik';

  @override
  String orderUpdatedByStoreCashNotice(String amount) {
    return 'Denne ordre blev opdateret af butikken før afhentning. Opkræv $amount fra kunden.';
  }

  @override
  String get newOfferAvailableBanner => 'Nyt leveringstilbud tilgængeligt';

  @override
  String get viewOffer => 'Vis';

  @override
  String get changelogDateDec2 => '2. december 2026';

  @override
  String get changelogDateOct17 => '17. oktober 2026';

  @override
  String get changelogDateOct14 => '14. oktober 2026';

  @override
  String get changelogVersion101923EmailGate =>
      'Påkrævet gyldig e-mail ved ansøgning og profilredigering, beskyttet af en blokerende e-mail-kontrol på faner og enkeltstående ruter.';

  @override
  String get changelogVersion101923SplitAndMarket =>
      'Tilføjet mærker til dagligvarebutikker, kontantbeløb at opkræve efter gavekort/wallet, sælger-prisændringsbeskeder, bekræftede leveringshandlinger samt synkroniseret gebyr + drikkepenge-indtjening.';

  @override
  String get changelogVersion101923Notifications =>
      'Tilføjet live-opdatering af notifikationer og tryknavigation for ordrer, udsendelsestilbud, opdateringer om chaufførgodkendelse og supportsager.';

  @override
  String get changelogVersion101923NavigationUx =>
      'Tilføjet sikker tilbage-navigation, manøvrebaserede lokaliserede svinganvisninger, responsiv supportadgang ved afventende godkendelse samt RTL-tilpasset layout.';

  @override
  String get changelogVersion101923Translations =>
      'Opnået 100 % lokaliseringsparitet på tværs af alle 11 understøttede chaufførsprog.';

  @override
  String get changelogVersion101923Release =>
      'Udgivet TaybGo Driver version 1.0.19+23.';

  @override
  String get changelogVersion101822Euros =>
      'Viste euro ensartet på forsiden, ordrelinjer og totaler, leveringsgebyrer, drikkepenge, indtjeningsoversigter og profiltotaler.';

  @override
  String get changelogVersion101822Release =>
      'Udgivet TaybGo Driver version 1.0.18+22.';

  @override
  String get changelogVersion101721Inbox =>
      'Tilføjet live ulæst notifikationsmærke, vedvarende læst-statussynkronisering, samlet oprydning ved logud og lydindstillinger for notifikationer.';

  @override
  String get changelogVersion101721Release =>
      'Udgivet TaybGo Driver version 1.0.17+21.';

  @override
  String legalConsentLabel(String terms, String privacy) {
    return 'Jeg accepterer $terms og $privacy.';
  }

  @override
  String get legalConsentRequired =>
      'Accepter venligst servicevilkårene og privatlivspolitikken for at fortsætte.';
}
