// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian Bokmål (`nb`).
class AppLocalizationsNb extends AppLocalizations {
  AppLocalizationsNb([String locale = 'nb']) : super(locale);

  @override
  String get appName => 'TaybGo Sjåfør';

  @override
  String get welcome => 'Velkommen';

  @override
  String get getStarted => 'Kom i gang';

  @override
  String get next => 'Neste';

  @override
  String get skip => 'Hopp over';

  @override
  String get done => 'Ferdig';

  @override
  String get cancel => 'Avbryt';

  @override
  String get confirm => 'Bekreft';

  @override
  String get save => 'Lagre';

  @override
  String get edit => 'Rediger';

  @override
  String get delete => 'Slett';

  @override
  String get retry => 'Prøv igjen';

  @override
  String get loading => 'Laster...';

  @override
  String get error => 'Feil';

  @override
  String get success => 'Suksess';

  @override
  String get seeAll => 'Se alle';

  @override
  String get or => 'ELLER';

  @override
  String get onboardingTitle1 => 'Begynn å tjene i dag';

  @override
  String get onboardingDesc1 =>
      'Bli med tusenvis av sjåfører som tjener etter sin egen timeplan';

  @override
  String get onboardingTitle2 => 'Aksepter bestillinger enkelt';

  @override
  String get onboardingDesc2 =>
      'Bli varslet om nye bestillinger og aksepter med ett trykk';

  @override
  String get onboardingTitle3 => 'Naviger & Lever';

  @override
  String get onboardingDesc3 =>
      'Innebygd navigasjon hjelper deg å nå destinasjoner raskere';

  @override
  String get phoneNumber => 'Telefonnummer';

  @override
  String get enterPhoneNumber => 'Skriv inn telefonnummeret ditt';

  @override
  String get phoneHint => '+47 123 45 678';

  @override
  String get sendOtp => 'Send kode';

  @override
  String get verifyOtp => 'Bekreft kode';

  @override
  String get enterOtp => 'Skriv inn koden vi sendte til';

  @override
  String get resendOtp => 'Send kode på nytt';

  @override
  String resendOtpIn(int seconds) {
    return 'Send kode på nytt om ${seconds}s';
  }

  @override
  String get invalidOtp => 'Ugyldig bekreftelseskode';

  @override
  String get invalidCredentials => 'Feil telefonnummer eller passord.';

  @override
  String get otpSent => 'Bekreftelseskode sendt';

  @override
  String get errorsAuthPhoneAlreadyRegistered =>
      'Dette nummeret er allerede registrert.';

  @override
  String get email => 'E-post';

  @override
  String get enterEmail => 'Skriv inn e-posten din';

  @override
  String get signUpWithApple => 'Registrer med Apple';

  @override
  String get signUpWithGoogle => 'Registrer med Google';

  @override
  String get forgotPassword => 'Glemt passord';

  @override
  String get password => 'Passord';

  @override
  String get enterPassword => 'Skriv inn passordet ditt';

  @override
  String get signIn => 'Logg inn';

  @override
  String get passwordRequiredForDriver =>
      'Innlogging med passord er påkrevd for sjåførkontoer.';

  @override
  String get checkingSignInMethod => 'Sjekker innloggingsmetode…';

  @override
  String get configFallback =>
      'Kunne ikke oppdatere innloggingsinnstillinger. Bruker innlogging med passord.';

  @override
  String get updateRequiredTitle => 'Oppdatering påkrevd';

  @override
  String get updateRequiredMessage =>
      'Installer nyeste versjon av TaybGo Driver for å fortsette.';

  @override
  String latestVersionLabel(String version) {
    return 'Nyeste versjon: $version';
  }

  @override
  String get updateNow => 'Oppdater nå';

  @override
  String get checkAgain => 'Sjekk på nytt';

  @override
  String get invalidUpdateUrl =>
      'Oppdateringslenken er utilgjengelig. Prøv igjen.';

  @override
  String get couldNotOpenLink => 'Kunne ikke åpne denne lenken.';

  @override
  String get driverApplication => 'Sjåførsøknad';

  @override
  String get personalInfo => 'Personlig informasjon';

  @override
  String get vehicleInfo => 'Kjøretøyinformasjon';

  @override
  String get documents => 'Dokumenter';

  @override
  String get otherDocuments => 'Andre dokumenter';

  @override
  String get reviewSubmit => 'Gjennomgå & Send';

  @override
  String get fullName => 'Fullt navn';

  @override
  String get age => 'Fødselsdato';

  @override
  String get dateOfBirth => 'Fødselsdato';

  @override
  String get address => 'Adresse';

  @override
  String get addressStepTitle => 'Lagret adresse';

  @override
  String get addressStepSubtitle =>
      'Søk etter hjemmeadressen din og velg riktig resultat fra Google.';

  @override
  String get addressOptionalSubtitle =>
      'Påkrevd — velg en adresse fra Google så vi kan bekrefte dekningsområdet ditt.';

  @override
  String get addressRequired => 'Søk etter og velg adressen din.';

  @override
  String get searchForAddress => 'Søk etter adressen din';

  @override
  String get searchAddressHint => 'Begynn å skrive gate, bygning eller sted';

  @override
  String get addressSelected => 'Adresse valgt';

  @override
  String get addressDetails => 'Adressedetaljer';

  @override
  String get addressSearchUnavailable =>
      'Adressesøk er ikke konfigurert for denne versjonen.';

  @override
  String get addressSearchError =>
      'Kunne ikke laste adresseresultater. Sjekk tilkoblingen og prøv igjen.';

  @override
  String get noAddressResults =>
      'Ingen matchende adresser funnet. Prøv å legge til by eller postnummer.';

  @override
  String get selectAddressSuggestion =>
      'Vennligst velg en adresse fra Google-forslagene.';

  @override
  String get addressCoordinatesMissing =>
      'Dette resultatet mangler posisjonsdata. Velg en annen adresse.';

  @override
  String get clearAddress => 'Tøm adresse';

  @override
  String get addressLabel => 'Adresseetikett';

  @override
  String get addressLabelHint => 'f.eks. Hjem';

  @override
  String get fullAddress => 'Fullstendig adresse';

  @override
  String get fullAddressHint => 'f.eks. Storgata 12, Oslo';

  @override
  String get latitude => 'Breddegrad';

  @override
  String get latitudeHint => 'f.eks. 59.913900';

  @override
  String get longitude => 'Lengdegrad';

  @override
  String get longitudeHint => 'f.eks. 10.752200';

  @override
  String get useCurrentLocation => 'Bruk nåværende posisjon';

  @override
  String get streetName => 'Gatenavn';

  @override
  String get streetNameHint => 'f.eks. Storgata';

  @override
  String get houseNumber => 'Husnummer';

  @override
  String get houseNumberHint => 'f.eks. 12';

  @override
  String get city => 'By';

  @override
  String get cityHint => 'f.eks. Oslo';

  @override
  String get postalCode => 'Postnummer';

  @override
  String get postalCodeHint => 'f.eks. 0155';

  @override
  String get country => 'Land';

  @override
  String get countryHint => 'f.eks. NO';

  @override
  String get addressRequiredFields =>
      'Etikett, breddegrad, lengdegrad og fullstendig adresse kreves samlet.';

  @override
  String get invalidLatitude =>
      'Skriv inn en gyldig breddegrad mellom -90 og 90.';

  @override
  String get invalidLongitude =>
      'Skriv inn en gyldig lengdegrad mellom -180 og 180.';

  @override
  String get locationFetchFailed =>
      'Kunne ikke fastslå din nåværende posisjon.';

  @override
  String get vehicleType => 'Kjøretøytype';

  @override
  String get selectVehicleType => 'Velg kjøretøytype';

  @override
  String get car => 'Bil';

  @override
  String get van => 'Varebil';

  @override
  String get motorcycle => 'Motorsykkel';

  @override
  String get bicycle => 'Sykkel';

  @override
  String get scooter => 'Scooter';

  @override
  String get licensePlate => 'Registreringsskilt';

  @override
  String get vehicleModel => 'Kjøretøymodell';

  @override
  String get vehicleYear => 'Kjøretøyår';

  @override
  String get vehicleColor => 'Kjøretøyfarge';

  @override
  String get serviceType => 'Tjenestetype';

  @override
  String get selectServiceType => 'Hvilke tjenester vil du tilby?';

  @override
  String get foodDelivery => 'Matlevering';

  @override
  String get shipping => 'Frakt';

  @override
  String get taxi => 'Taxi';

  @override
  String get foodOrder => 'Matbestilling';

  @override
  String get shippingOrder => 'Fraktordre';

  @override
  String get taxiRide => 'Taxitur';

  @override
  String get allOrders => 'Alle';

  @override
  String get uploadDocuments => 'Last opp dokumenter';

  @override
  String get driversLicense => 'Førerkort';

  @override
  String get nationalId => 'Identitetskort';

  @override
  String get healthInsuranceDocument => 'Helseforsikringsdokument';

  @override
  String get addressDocument => 'Adressedokument';

  @override
  String get bankDocument => 'Bankdokument';

  @override
  String get vehicleRegistration => 'Vognkort';

  @override
  String get insurance => 'Forsikring';

  @override
  String get profilePhoto => 'Profilbilde';

  @override
  String get uploadPhoto => 'Last opp bilde';

  @override
  String get takePhoto => 'Ta bilde';

  @override
  String get chooseFromGallery => 'Velg fra galleri';

  @override
  String get submitApplication => 'Send søknad';

  @override
  String get applicationSubmitted => 'Søknad sendt';

  @override
  String get applicationPending => 'Søknaden din er under vurdering';

  @override
  String get applicationApproved => 'Søknad godkjent';

  @override
  String get applicationRejected => 'Søknad avslått';

  @override
  String get pendingApprovalMessage =>
      'Vi gjennomgår dokumentene dine. Dette tar vanligvis 24-48 timer.';

  @override
  String get vehicleChangeWarningTitle =>
      'Endringer på kjøretøy krever godkjenning';

  @override
  String get vehicleChangeWarningMessage =>
      'Hvis du endrer kjøretøydetaljene dine, settes kontoen på vent til administrasjonen godkjenner oppdateringen.';

  @override
  String get vehicleChangeWarningNote =>
      'Du kan ikke gå på nett eller motta nye bestillinger mens gjennomgangen pågår.';

  @override
  String get vehicleChangeWarningConfirm => 'Bekreft og lagre';

  @override
  String get home => 'Hjem';

  @override
  String get orders => 'Bestillinger';

  @override
  String get recentOrders => 'Nylige bestillinger';

  @override
  String get earnings => 'Inntekter';

  @override
  String get profile => 'Profil';

  @override
  String get search => 'Søk';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get goOnline => 'Gå online';

  @override
  String get goOffline => 'Gå offline';

  @override
  String get tapToGoOnline => 'Trykk for å gå online';

  @override
  String get tapToGoOffline => 'Trykk for å gå offline';

  @override
  String get youAreOnline => 'Du er online og klar til å motta bestillinger';

  @override
  String get youAreOffline =>
      'Du er offline. Gå online for å motta bestillinger';

  @override
  String get newOrder => 'Ny bestilling';

  @override
  String get newOrderTitle => 'Ny bestilling!';

  @override
  String get newOrderSubtitle => 'Aksepter før tiden løper ut';

  @override
  String get orderDetails => 'Bestillingsdetaljer';

  @override
  String get navigate => 'Naviger';

  @override
  String get details => 'Detaljer';

  @override
  String get acceptOrder => 'Aksepter bestilling';

  @override
  String get rejectOrder => 'Avslå bestilling';

  @override
  String get accept => 'Aksepter';

  @override
  String get reject => 'Avslå';

  @override
  String acceptIn(int seconds) {
    return 'Aksepter om ${seconds}s';
  }

  @override
  String get orderAccepted => 'Bestilling akseptert';

  @override
  String get items => 'artikler';

  @override
  String get time => 'Tid';

  @override
  String get orderRejected => 'Bestilling avslått';

  @override
  String get orderCompleted => 'Bestilling fullført';

  @override
  String get orderCancelled => 'Bestilling kansellert';

  @override
  String get pending => 'Venter';

  @override
  String get searchingForDriver => 'Søker sjåfør';

  @override
  String get driverNotificationSent => 'Sjåføroppvarsel sendt';

  @override
  String get rejected => 'Avvist';

  @override
  String get cancelled => 'Kansellert';

  @override
  String get delivered => 'Levert';

  @override
  String get expired => 'Utløpt';

  @override
  String get restaurantDelivered => 'Levert av restaurant';

  @override
  String get pickup => 'Henting';

  @override
  String get dropoff => 'Levering';

  @override
  String get pickupLocation => 'Hentested';

  @override
  String get dropoffLocation => 'Leveringssted';

  @override
  String get route => 'Rute';

  @override
  String get inProgress => 'Pågår';

  @override
  String get headingToPickup => 'På vei til hentested';

  @override
  String get headingToDropoff => 'På vei til leveringssted';

  @override
  String get atPickupLocation => 'Ved hentested';

  @override
  String get atDropoffLocation => 'Ved leveringssted';

  @override
  String get orderId => 'Bestillings-ID';

  @override
  String get customer => 'Kunde';

  @override
  String get itemsOrdered => 'Artikler';

  @override
  String get callCustomer => 'Ring kunde';

  @override
  String get distance => 'Avstand';

  @override
  String get estimatedTime => 'Beregnet tid';

  @override
  String get yourDistanceTo => 'Din avstand til';

  @override
  String get km => 'km';

  @override
  String get min => 'min';

  @override
  String get startNavigation => 'Start navigasjon';

  @override
  String get arrivedAtPickup => 'Ankommet hentested';

  @override
  String get startDelivery => 'Start levering';

  @override
  String get arrivedAtDropoff => 'Ankommet leveringssted';

  @override
  String get completeOrder => 'Fullfør bestilling';

  @override
  String get markAsDelivered => 'Merk som levert';

  @override
  String get acceptOrderConfirmation =>
      'Er du sikker på at du vil akseptere denne bestillingen?';

  @override
  String get rejectOrderConfirmation =>
      'Er du sikker på at du vil avslå denne bestillingen?';

  @override
  String get startDeliveryConfirmation =>
      'Bekreft at du har hentet bestillingen og starter leveringen?';

  @override
  String get arrivedAtDropoffConfirmation =>
      'Bekreft at du har ankommet leveringsstedet?';

  @override
  String get completeOrderConfirmation =>
      'Bekreft at du har fullført denne leveringen?';

  @override
  String get updatingStatus => 'Oppdaterer status...';

  @override
  String get tip => 'Tips';

  @override
  String get earnings_label => 'Inntekter';

  @override
  String get deliveryFee => 'Leveringsgebyr';

  @override
  String get driverDeliveryFee => 'Sjåførens leveringshonorar';

  @override
  String get requiredVehicle => 'Påkrevd kjøretøy';

  @override
  String get packageDetails => 'Pakkedetaljer';

  @override
  String get packageSize => 'Størrelse';

  @override
  String get packageWeight => 'Vekt';

  @override
  String get packageContents => 'Innhold';

  @override
  String get rideDetails => 'Turdetaljer';

  @override
  String get deliveryInstructions => 'Instruksjoner';

  @override
  String get typeDetailsUnavailable =>
      'Ytterligere detaljer vises når de oppgis av utsending.';

  @override
  String get headToPassenger => 'Kjør til passasjer';

  @override
  String get passengerDroppedOff => 'Passasjer satt av';

  @override
  String get completeRide => 'Fullfør tur';

  @override
  String get acceptRide => 'Aksepter tur';

  @override
  String get acceptShippingOrder => 'Aksepter forsendelse';

  @override
  String get total => 'Totalt';

  @override
  String get currentOrders => 'Nåværende bestillinger';

  @override
  String get orderHistory => 'Bestillingshistorikk';

  @override
  String get noOrdersYet => 'Ingen bestillinger ennå';

  @override
  String get noActiveOrders => 'Ingen aktive bestillinger';

  @override
  String get waitingForOrders => 'Venter på nye bestillinger...';

  @override
  String get totalOrders => 'Totale bestillinger';

  @override
  String get totalEarnings => 'Totale inntekter';

  @override
  String get avgTripTime => 'Gjennomsnittlig reisetid';

  @override
  String get completionRate => 'Fullføringsrate';

  @override
  String get rating => 'Vurdering';

  @override
  String get todayEarnings => 'Dagens inntekter';

  @override
  String get weeklyEarnings => 'Ukentlige inntekter';

  @override
  String get monthlyEarnings => 'Månedlige inntekter';

  @override
  String get lastMonthEarnings => 'Forrige måneds inntekter';

  @override
  String get viewPayslips => 'Se lønnslipper';

  @override
  String get payslipsSentEmail => 'Lønnslipper sendes til e-posten din';

  @override
  String get settings => 'Innstillinger';

  @override
  String get language => 'Språk';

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
  String get dutch => 'Nederlandsk';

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
  String get lightMode => 'Lyst modus';

  @override
  String get darkMode => 'Mørkt modus';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get notifications => 'Varsler';

  @override
  String get orderNotifications => 'Bestillingsvarsler';

  @override
  String get promotionalNotifications => 'Kampanjevarsler';

  @override
  String get soundEnabled => 'Lyd aktivert';

  @override
  String get vibrationEnabled => 'Vibrasjon aktivert';

  @override
  String get notificationSoundRepeats => 'Gjenta varslingslyd';

  @override
  String notificationSoundRepeatsEnabledDesc(int count) {
    return 'Spill av signallyden $count gang(er) for hvert varsel.';
  }

  @override
  String get notificationSoundRepeatsDisabledDesc =>
      'Sl? p? lyd f?rst for ? velge hvor mange ganger signalet skal gjentas.';

  @override
  String get notificationSoundRepeatsPickerDesc =>
      'Velg hvor mange ganger signallyden skal gjentas for hvert varsel.';

  @override
  String get notificationRepeatTime => '1 gang';

  @override
  String notificationRepeatTimes(int count) {
    return '$count ganger';
  }

  @override
  String get noNotifications => 'Ingen varsler ennå';

  @override
  String get noNotificationsDesc => 'Varslene dine vises her';

  @override
  String get today => 'I dag';

  @override
  String get yesterday => 'I går';

  @override
  String get earlier => 'Tidligere';

  @override
  String get markAllRead => 'Merk alle som lest';

  @override
  String get clearAll => 'Fjern alle';

  @override
  String get newOrderReceived => 'Ny bestilling mottatt';

  @override
  String get orderAcceptedNotif => 'Bestilling akseptert';

  @override
  String get orderDeliveredNotif => 'Bestilling levert';

  @override
  String get earningsReceived => 'Inntekter mottatt';

  @override
  String get weeklyReportReady => 'Ukesrapporten er klar';

  @override
  String get accountUpdated => 'Konto oppdatert';

  @override
  String get account => 'Konto';

  @override
  String get editProfile => 'Rediger profil';

  @override
  String get currentAddress => 'Nåværende adresse';

  @override
  String get editAddress => 'Rediger adresse';

  @override
  String get saveAddress => 'Lagre adresse';

  @override
  String get noAddressAdded => 'Ingen adresse lagt til ennå';

  @override
  String get addressUpdatedSuccessfully => 'Adresse oppdatert';

  @override
  String get failedToUpdateAddress => 'Kunne ikke oppdatere adresse';

  @override
  String get changePassword => 'Endre passord';

  @override
  String get privacyPolicy => 'Personvernregler';

  @override
  String get termsOfService => 'Tjenestevilkår';

  @override
  String get helpSupport => 'Hjelp & Støtte';

  @override
  String get contactUs => 'Kontakt oss';

  @override
  String get logout => 'Logg ut';

  @override
  String get logoutConfirm => 'Er du sikker på at du vil logge ut?';

  @override
  String get deleteAccount => 'Slett konto';

  @override
  String get deleteAccountConfirm =>
      'Er du sikker på at du vil slette kontoen din? Denne handlingen kan ikke angres.';

  @override
  String get networkError => 'Nettverksfeil. Sjekk tilkoblingen din.';

  @override
  String get somethingWentWrong => 'Noe gikk galt. Prøv igjen.';

  @override
  String get sessionExpired => 'Økten er utløpt. Logg inn igjen.';

  @override
  String get locationPermissionDenied => 'Stedstillatelse nektet';

  @override
  String get enableLocationServices => 'Aktiver stedstjenester for å fortsette';

  @override
  String version(String version) {
    return 'Versjon $version';
  }

  @override
  String get goodMorning => 'God morgen';

  @override
  String get goodAfternoon => 'God ettermiddag';

  @override
  String get goodEvening => 'God kveld';

  @override
  String get locationRequired => 'Sted kreves';

  @override
  String get enableLocationAccess =>
      'Aktiver stedstilgang for å motta bestillinger.';

  @override
  String get enable => 'Aktiver';

  @override
  String get pleaseEnableLocationInSettings => 'Aktiver sted i innstillingene.';

  @override
  String get backgroundLocationTitle => 'Tillat posisjon i bakgrunnen';

  @override
  String get backgroundLocationMessage =>
      'For at TaybGo skal kunne sende posisjonen din når appen er i bakgrunnen, åpne innstillingene og velg «Tillat alltid».';

  @override
  String get gpsDisabled => 'GPS deaktivert';

  @override
  String get pleaseEnableGps => 'Aktiver GPS for å motta bestillinger.';

  @override
  String get failedToUpdateStatus => 'Kunne ikke oppdatere status';

  @override
  String get ok => 'OK';

  @override
  String get accountUnderReview => 'Konto under vurdering';

  @override
  String get accountBeingVerified =>
      'Kontoen din verifiseres. Du blir varslet når den er godkjent.';

  @override
  String get receivingOrders => 'Mottar bestillinger';

  @override
  String get goOnlineToStart => 'Gå online for å starte';

  @override
  String get noRecentOrders => 'Ingen nylige bestillinger';

  @override
  String get headToPickup => 'Dra til henting';

  @override
  String get onTheWay => 'På vei';

  @override
  String get atDelivery => 'Ved levering';

  @override
  String get continueText => 'Fortsett';

  @override
  String get week => 'Uke';

  @override
  String get month => 'Måned';

  @override
  String get avgPerOrder => 'Gjennomsnitt/Bestilling';

  @override
  String get allTime => 'Totalt';

  @override
  String get noEarningsData => 'Ingen inntektsdata';

  @override
  String get completeOrdersToSeeEarnings =>
      'Fullfør bestillinger for å se inntektene dine';

  @override
  String get verified => 'Verifisert';

  @override
  String get approved => 'Godkjent';

  @override
  String joinedOn(Object date) {
    return 'Medlem siden $date';
  }

  @override
  String get driver => 'Sjåfør';

  @override
  String get knowledgeBase => 'Kunnskapsbase';

  @override
  String get searchForHelp => 'Søk etter hjelp...';

  @override
  String get noArticlesFound => 'Ingen artikler funnet';

  @override
  String get tryDifferentSearch => 'Prøv et annet søkeord';

  @override
  String get noCategoriesAvailable => 'Ingen kategorier tilgjengelig';

  @override
  String articlesCount(int count) {
    return '$count artikler';
  }

  @override
  String get articleNotFound => 'Artikkel ikke funnet';

  @override
  String get wasArticleHelpful => 'Var denne artikkelen nyttig?';

  @override
  String get thankYouFeedback => 'Takk for tilbakemeldingen!';

  @override
  String get willImproveArticle =>
      'Vi vil jobbe med å forbedre denne artikkelen.';

  @override
  String get relatedArticles => 'Relaterte artikler';

  @override
  String get kbTip => 'Tips';

  @override
  String get kbWarning => 'Advarsel';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nei';

  @override
  String get article => 'Artikkel';

  @override
  String get browseKnowledgeBase => 'Bla i kunnskapsbasen';

  @override
  String sectionsCount(int count) {
    return '$count seksjoner';
  }

  @override
  String minRead(int count) {
    return '$count min lesing';
  }

  @override
  String get tourAccountUnderReviewTitle => 'Konto under vurdering';

  @override
  String get tourAccountUnderReviewDesc =>
      'Kontoen din verifiseres. Du kan utforske appen mens du venter på godkjenning.';

  @override
  String get tourGoOnlineTitle => 'Gå online for å motta bestillinger';

  @override
  String get tourGoOnlineDesc =>
      'Slå på denne bryteren når du er klar til å akseptere leveringer. Du kan gå offline når som helst.';

  @override
  String get tourDailyStatsTitle => 'Din daglige statistikk';

  @override
  String get tourDailyStatsDesc =>
      'Følg bestillingene, inntektene og vurderingen din her. Statistikken oppdateres i sanntid.';

  @override
  String get tourNewOrderTitle => 'Ny bestilling mottatt!';

  @override
  String get tourNewOrderDesc =>
      'Slik ser nye bestillinger ut. Gjennomgå henting, levering, avstand og betaling.';

  @override
  String get tourOrdersTabTitle => 'Bestillinger-fane';

  @override
  String get tourOrdersTabDesc =>
      'Bytt mellom nåværende bestillinger og bestillingshistorikk.';

  @override
  String get tourTotalEarningsTitle => 'Dine totale inntekter';

  @override
  String get tourTotalEarningsDesc =>
      'Følg alle inntektene dine her — grunnlønn, tips og bonuser.';

  @override
  String get tourEarningsBreakdownTitle => 'Inntektsoversikt';

  @override
  String get tourEarningsBreakdownDesc =>
      'Se totale bestillinger og gjennomsnittlige inntekter per bestilling.';

  @override
  String get tourRouteDetailsTitle => 'Rutedetaljer';

  @override
  String get tourRouteDetailsDesc =>
      'Se den fullstendige hente- og leveringsruten med adresser, avstand og beregnet tid.';

  @override
  String get tourYourEarningsTitle => 'Dine inntekter';

  @override
  String get tourYourEarningsDesc =>
      'Se den fullstendige betalingsoversikten — leveringsgebyr, tips og total utbetaling.';

  @override
  String get tourNavActionsTitle => 'Navigasjon & Handlinger';

  @override
  String get tourNavActionsDesc =>
      'Naviger til henting/levering eller oppdater bestillingsstatus underveis.';

  @override
  String get tourTurnByTurnTitle => 'Steg-for-steg navigasjon';

  @override
  String get tourTurnByTurnDesc =>
      'Følg sanntidsanvisninger til hente- eller leveringsstedet ditt.';

  @override
  String get tourTripControlsTitle => 'Turkontroller';

  @override
  String get tourTripControlsDesc =>
      'Bytt mellom hente- og leveringsruter, se destinasjonsdetaljer og inntekter.';

  @override
  String get tourUpdateStatusTitle => 'Oppdater status';

  @override
  String get tourUpdateStatusDesc =>
      'Trykk for å markere viktige milepæler — På vei, Levert eller Fullført.';

  @override
  String get tourAppSettingsTitle => 'Appinnstillinger';

  @override
  String get tourAppSettingsDesc =>
      'Endre språk, tema og få tilgang til kunnskapsbasen for hjelp.';

  @override
  String get tourKnowledgeBaseTitle => 'Kunnskapsbase';

  @override
  String get tourKnowledgeBaseDesc =>
      'Bla gjennom steg-for-steg guider, tips og svar på vanlige spørsmål.';

  @override
  String get tourSkipBtn => 'Hopp over';

  @override
  String get tourBackBtn => 'Tilbake';

  @override
  String get tourNextBtn => 'Neste';

  @override
  String get tourDoneBtn => 'Ferdig';

  @override
  String get tourWelcomeTitle => 'Velkommen til TaybGo!';

  @override
  String get tourWelcomeDesc =>
      'Ta en rask tur for å lære hvordan appen brukes';

  @override
  String get tourSkipForNow => 'Hopp over for nå';

  @override
  String get tourStartBtn => 'Start tur';

  @override
  String get tourCompleteTitle => 'Tur fullført!';

  @override
  String get tourCompleteDesc =>
      'Du er klar til å begynne å akseptere bestillinger og tjene med TaybGo!';

  @override
  String get tourBrowseKb => 'Bla i kunnskapsbasen';

  @override
  String get tourGetStarted => 'Kom i gang';

  @override
  String get selectCountry => 'Velg land';

  @override
  String get searchCountry => 'Søk land...';

  @override
  String get secure => 'Sikker';

  @override
  String get wellSendVerificationCode => 'Vi sender deg en bekreftelseskode';

  @override
  String get byConsentTerms =>
      'Ved å fortsette godtar du våre vilkår og personvernregler';

  @override
  String get otpSentSuccessfully => 'Bekreftelseskode sendt';

  @override
  String resendIn(int seconds) {
    return 'Send på nytt om ${seconds}s';
  }

  @override
  String get resendCode => 'Send kode på nytt';

  @override
  String get verify => 'Bekreft';

  @override
  String get tellUsAboutYourself => 'Fortell oss om deg selv';

  @override
  String get basicInfoSubtitle =>
      'Vi trenger grunnleggende informasjon for å sette opp sjåførkontoen din';

  @override
  String get enterYourFullName => 'Skriv inn ditt fulle navn';

  @override
  String get notAvailable => 'Ikke tilgjengelig';

  @override
  String get verifiedViaOtp => 'Verifisert via OTP';

  @override
  String get selectYourVehicle => 'Velg kjøretøyet ditt';

  @override
  String get vehicleStepSubtitle =>
      'Velg kjøretøytypen du vil bruke for leveringer';

  @override
  String get chooseYourServices => 'Velg dine tjenester';

  @override
  String get servicesStepSubtitle => 'Velg leveringstypene du vil akseptere';

  @override
  String get deliverFoodDesc => 'Lever mat fra restauranter';

  @override
  String get deliverPackagesDesc => 'Lever pakker og forsendelser';

  @override
  String get transportPassengersDesc => 'Transporter passasjerer';

  @override
  String get changeServiceLater =>
      'Du kan endre tjenestepreferansene dine senere i innstillingene';

  @override
  String get back => 'Tilbake';

  @override
  String get completeRegistration => 'Fullfør registrering';

  @override
  String get pleaseEnterYourName => 'Skriv inn navnet ditt';

  @override
  String get pleaseSelectService => 'Velg minst én tjenestetype';

  @override
  String get pleaseUploadDriversLicense => 'Last opp førerkortet ditt';

  @override
  String get pleaseUploadNationalId => 'Last opp ditt nasjonale ID';

  @override
  String pleaseUploadDocument(Object documentName) {
    return 'Last opp $documentName';
  }

  @override
  String get registrationFailed => 'Registrering mislyktes. Prøv igjen.';

  @override
  String get stepPersonal => 'Personlig';

  @override
  String get stepVehicle => 'Kjøretøy';

  @override
  String get stepServices => 'Tjenester';

  @override
  String applicationStepProgress(int current, int total) {
    return 'Steg $current av $total';
  }

  @override
  String applicationNextStep(String step) {
    return 'Neste: $step';
  }

  @override
  String get ecoFriendlyOption => 'Miljøvennlig alternativ';

  @override
  String get fastAndAgile => 'Rask og smidig';

  @override
  String get mostVersatile => 'Mest allsidig';

  @override
  String get largeDeliveries => 'Store leveringer';

  @override
  String get deleteDataWarning =>
      'Dette vil permanent slette alle dataene dine, inkludert profil, vurderinger og bestillingshistorikk.';

  @override
  String get finalConfirmation => 'Siste bekreftelse';

  @override
  String get finalDeleteWarning =>
      'Er du helt sikker? Denne handlingen er irreversibel og du mister alle dataene dine.';

  @override
  String get deleteMyAccount => 'Slett kontoen min';

  @override
  String get deletingAccount => 'Sletter konto...';

  @override
  String get accountDeletedSuccessfully => 'Konto slettet';

  @override
  String failedToDeleteAccount(String error) {
    return 'Kunne ikke slette konto: $error';
  }

  @override
  String get justNow => 'Akkurat nå';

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
      'Er du sikker på at du vil fjerne alle varsler?';

  @override
  String get failedToLoadNotifications => 'Kunne ikke laste varsler';

  @override
  String get calculatingRoute => 'Beregner rute...';

  @override
  String get orderNotFound => 'Bestilling ikke funnet';

  @override
  String get goBack => 'Gå tilbake';

  @override
  String get gpsUnavailableTapRetry =>
      'GPS utilgjengelig. Trykk for å prøve igjen.';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get fetchingLocation => 'Henter plassering...';

  @override
  String secondsAgo(int seconds) {
    return '${seconds}s siden';
  }

  @override
  String get subtotal => 'Delsum';

  @override
  String get orderType => 'Type';

  @override
  String get created => 'Opprettet';

  @override
  String get accepted => 'Akseptert';

  @override
  String get completed => 'Fullført';

  @override
  String get orderPaid => 'Betalt';

  @override
  String get orderPaidDescription => 'Ingen kontantinnsamling nødvendig';

  @override
  String get collectCash => 'Samle inn kontanter';

  @override
  String get collectCashReminder => 'Husk å samle inn betalingen fra kunden';

  @override
  String collectCashAmountReminder(String amount) {
    return 'Krev inn $amount fra kunden før du fullfører.';
  }

  @override
  String get locationPermissionLostWhileOnline =>
      'Posisjonstilgang er deaktivert. Du vil ikke motta bestillinger før den er aktivert.';

  @override
  String get batteryOptimizationTitle => 'Slå av batterioptimalisering';

  @override
  String get batteryOptimizationMessage =>
      'For å holde live-posisjon aktiv i bakgrunnen, sett TaybGo Driver til ubegrenset batteribruk i Android-innstillingene.';

  @override
  String get batteryOptimizationBannerMessage =>
      'Batterioptimalisering kan sette live-posisjon på pause mens du er online. Sett TaybGo Driver til ubegrenset batteribruk.';

  @override
  String get profileUpdatedSuccessfully => 'Profil oppdatert';

  @override
  String get failedToUpdateProfile => 'Kunne ikke oppdatere profil';

  @override
  String get supportTickets => 'Supporthenvendelser';

  @override
  String get supportFilterAll => 'Alle';

  @override
  String get supportFilterOpen => 'Åpne';

  @override
  String get supportFilterInProgress => 'Pågår';

  @override
  String get supportFilterClosed => 'Lukket';

  @override
  String get supportStatusOpen => 'Åpen';

  @override
  String get supportStatusInProgress => 'Pågår';

  @override
  String get supportStatusClosed => 'Lukket';

  @override
  String get supportPriorityLow => 'Lav';

  @override
  String get supportPriorityMedium => 'Middels';

  @override
  String get supportPriorityHigh => 'Høy';

  @override
  String get supportNoTickets => 'Ingen henvendelser ennå';

  @override
  String get supportNoTicketsDesc =>
      'Opprett en henvendelse hvis du trenger hjelp';

  @override
  String get supportCreateTicket => 'Opprett henvendelse';

  @override
  String get supportTicketCreated => 'Henvendelse opprettet';

  @override
  String get supportRelatedOrder => 'Relatert bestilling';

  @override
  String get supportSubject => 'Emne';

  @override
  String get supportSubjectHint => 'Kort beskrivelse av problemet ditt';

  @override
  String get supportSubjectRequired => 'Emne er påkrevd';

  @override
  String get supportMessage => 'Melding';

  @override
  String get supportMessageHint => 'Beskriv problemet ditt i detalj...';

  @override
  String get supportMessageRequired => 'Melding er påkrevd';

  @override
  String get supportSubmitTicket => 'Send henvendelse';

  @override
  String get supportSelectOrder => 'Velg en bestilling (valgfritt)';

  @override
  String get supportNoOrder => 'Ingen spesifikk bestilling';

  @override
  String get supportTicketDetail => 'Henvendelsesdetaljer';

  @override
  String get supportNoMessages => 'Ingen meldinger ennå';

  @override
  String get supportTypeMessage => 'Skriv en melding...';

  @override
  String get supportTicketClosed => 'Denne henvendelsen er lukket';

  @override
  String get enterAge => 'Velg fødselsdato';

  @override
  String get carSize => 'Bilstørrelse';

  @override
  String get selectCarSize => 'Velg bilstørrelse';

  @override
  String get carSizeX => 'Standard (X)';

  @override
  String get carSizeComfort => 'Comfort';

  @override
  String get carSizeXL => 'XL';

  @override
  String get carSizeBlack => 'Black';

  @override
  String get vehicleMake => 'Kjøretøymerke';

  @override
  String get enterVehicleMake => 'f.eks. Toyota, VW';

  @override
  String get enterVehicleModel => 'f.eks. Corolla, Golf';

  @override
  String get enterVehiclePlateNumber => 'f.eks. AB 12345';

  @override
  String get enterVehicleColor => 'f.eks. Hvit, Svart';

  @override
  String get enterVehicleYear => 'f.eks. 2020';

  @override
  String get selectVehicleYear => 'Velg årsmodell';

  @override
  String get vehicleDetailsTitle => 'Kjøretøydetaljer';

  @override
  String get vehicleDetailsSubtitle => 'Fortell oss mer om kjøretøyet ditt';

  @override
  String get stepDetails => 'Detaljer';

  @override
  String get stepDocuments => 'Dokumenter';

  @override
  String get documentsTitle => 'Last opp dokumenter';

  @override
  String get documentsSubtitle =>
      'Last opp alle påkrevde dokumenter for å fullføre søknaden';

  @override
  String get tapToUpload => 'Trykk for å laste opp';

  @override
  String get uploadingFile => 'Laster opp...';

  @override
  String get uploadFailed => 'Opplasting mislyktes. Trykk for å prøve på nytt.';

  @override
  String get uploaded => 'Lastet opp';

  @override
  String get changePhoto => 'Endre';

  @override
  String get camera => 'Kamera';

  @override
  String get gallery => 'Galleri';

  @override
  String get file => 'Fil';

  @override
  String get pleaseEnterAge => 'Vennligst velg fødselsdato';

  @override
  String get invalidAge => 'Sjåfører må være mellom 18 og 80 år';

  @override
  String get pleaseSelectCarSize => 'Vennligst velg bilstørrelse';

  @override
  String get pleaseEnterPlateNumber =>
      'Vennligst skriv inn registreringsnummer';

  @override
  String get pleaseEnterVehicleColor =>
      'Vennligst skriv inn farge på kjøretøyet';

  @override
  String get pleaseEnterVehicleMake => 'Vennligst skriv inn kjøretøymerke';

  @override
  String get pleaseEnterVehicleModel => 'Vennligst skriv inn kjøretøymodell';

  @override
  String get pleaseEnterVehicleYear => 'Vennligst skriv inn årsmodell';

  @override
  String get invalidVehicleYear => 'Vennligst velg en gyldig årsmodell';

  @override
  String get dropOrder => 'Frasi bestilling';

  @override
  String get dropOrderDescription =>
      'Returner denne aksepterte bestillingen til utsending slik at en annen sjåfør kan ta den.';

  @override
  String get dropOrderConfirmation =>
      'Er du sikker på at du vil frasi deg denne bestillingen? Den blir fjernet fra aktive bestillinger.';

  @override
  String get dropOrderWarning =>
      'Denne handlingen er bare tilgjengelig før henting.';

  @override
  String get keepOrder => 'Behold bestilling';

  @override
  String get orderDroppedSuccessfully => 'Bestilling returnert til utsending';

  @override
  String get failedToDropOrder => 'Kunne ikke frasi bestillingen. Prøv igjen.';

  @override
  String get orderAlreadyTaken =>
      'Denne bestillingen ble allerede tatt av en annen sjåfør';

  @override
  String get orderSuggestionExpired => 'Dette bestillingstilbudet har utløpt';

  @override
  String get failedToAcceptOrder =>
      'Kunne ikke akseptere bestilling. Prøv igjen.';

  @override
  String get failedToRejectOrder => 'Kunne ikke avslå bestilling';

  @override
  String get changelog => 'Endringslogg';

  @override
  String get changelogTitle => 'Hva er nytt?';

  @override
  String get changelogSubtitle =>
      'En rask oversikt over de siste forbedringene i TaybGo Driver.';

  @override
  String get changelogCurrent => 'Gjeldende';

  @override
  String get changelogBuild => 'Build';

  @override
  String get changelogReleased => 'Utgitt';

  @override
  String get changelogReleaseNotes => 'Versjonsnotater';

  @override
  String get changelogHighlights => 'Høydepunkter';

  @override
  String get changelogFixes => 'Feilrettinger';

  @override
  String get changelogImprovements => 'Forbedringer';

  @override
  String get changelogStability => 'Stabilitet';

  @override
  String get changelogPlatform => 'Plattform';

  @override
  String get changelogRelease => 'Utgivelse';

  @override
  String get changelogDateAug24 => '24. august 2026';

  @override
  String get changelogVersion101618WebPlaces =>
      'Adresseautofullføring på nett bruker nå støttet Google Maps JavaScript API med reservehåndtering.';

  @override
  String get changelogVersion101618AddressConfig =>
      'Google Places-konfigurasjon er sentralisert gjennom byggmiljøet.';

  @override
  String get changelogVersion101618ReleaseGuard =>
      'Android release-bygg blokkerer nå manglende eller feilaktig Places-konfigurasjon.';

  @override
  String get changelogVersion101618Release =>
      'Lansert TaybGo Driver versjon 1.0.16+18.';

  @override
  String get changelogVersion101517Authentication =>
      'Innlogging følger nå backend-policy og bruker automatisk passord eller OTP.';

  @override
  String get changelogVersion101517Password =>
      'Lagt til sikker passordinnlogging for sjåførkontoer med støtte for OTP.';

  @override
  String get changelogVersion101517Updates =>
      'Lagt til skjerm for påkrevd oppdatering for eldre appversjoner.';

  @override
  String get changelogVersion101517Legal =>
      'Lenker til vilkår og personvern hentes nå fra offentlig appkonfigurasjon.';

  @override
  String get changelogVersion101517Reliability =>
      'Forbedret feilhåndtering, tidsavbrudd ved oppstart, validering og visning på små skjermer.';

  @override
  String get changelogVersion101517Release =>
      'Lansert TaybGo Driver versjon 1.0.15+17.';

  @override
  String get changelogDateAug20 => '20. august 2026';

  @override
  String get changelogVersion101416ApplicationFlow =>
      'Sjåførsøknaden redesignet til fem tydelige trinn med direkte validering.';

  @override
  String get changelogVersion101416Address =>
      'Påkrevd Google Places-adressesøk med fullstendige adressedata og koordinater.';

  @override
  String get changelogVersion101416ProfileAddress =>
      'Rediger profil viser lagret adresse med snarvei til Google Places-redigering.';

  @override
  String get changelogVersion101416Vehicle =>
      'Fullstendige kjøretøydetaljer og årsmodellvelger fra 1960 lagt til.';

  @override
  String get changelogVersion101416Documents =>
      'Forbedret visning av påkrevde dokumenter, opplastingsstatus og feilmeldinger.';

  @override
  String get changelogVersion101416DriverFee =>
      'Innkommende bestillinger viser nå sjåførens leveringshonorar og ev. kontantbeløp som skal kreves inn.';

  @override
  String get changelogVersion101416OrderTypes =>
      'Tilpassede visninger for Mat, Frakt og Taxi med pakke-, kjøretøy- og instruksjonsdetaljer.';

  @override
  String get changelogVersion101416History =>
      'Lagt til filtre for Mat, Frakt og Taxi i ordrehistorikken.';

  @override
  String get changelogVersion101416Earnings =>
      'Hjem- og inntjeningsoversikter koblet til ekte inntektsdata med dato- og typefiltre.';

  @override
  String get changelogVersion101416Reliability =>
      'Forbedret oppdatering av aksepterte og aktive bestillinger samt API-statushåndtering.';

  @override
  String get changelogVersion101416Release =>
      'Lansert sjåførapp versjon 1.0.14+16.';

  @override
  String get changelogDateAug9 => '9. august 2026';

  @override
  String get changelogDateAug11 => '11. august 2026';

  @override
  String get changelogVersion1013Address =>
      'La til valgfrie, strukturerte sjåføradresser med koordinater og fullstendige adressedetaljer under registrering og profilredigering.';

  @override
  String get changelogVersion1013Status =>
      'Oppdateringer som bare gjelder adresse, bruker nå delvise PATCH-forespørsler og beholder statusen til en godkjent sjåfør.';

  @override
  String get changelogVersion1013Release =>
      'Sjåførappen versjon 1.0.13+15 er lansert.';

  @override
  String get changelogDateMay31 => '31. mai 2026';

  @override
  String get changelogDateMay24 => '24. mai 2026';

  @override
  String get changelogDateMay13 => '13. mai 2026';

  @override
  String get changelogDateMay11 => '11. mai 2026';

  @override
  String get changelogCurrentTaxi =>
      'Valg av taxitjenesten er begrenset til bilsjåfører, og sykkelsjåfører kan ikke lenger aktivere den under registrering eller profilredigering.';

  @override
  String get changelogVersion1113Upload =>
      'Reduserte minnebruken ved opplastinger på nettet for å gjøre dokumentopplastinger mer pålitelige på enheter med lav ytelse.';

  @override
  String get changelogCurrentChangelog =>
      'La til en lokalisert, utvidbar endringslogg i Profil med utgivelseshistorikk, buildnumre, datoer og versjonsnotater.';

  @override
  String get changelogVersion1113Version =>
      'La til appversjon og utgivelsesdato på innloggingsskjermen og på web-startskjermen.';

  @override
  String get changelogCurrentRelease =>
      'Oppdaterte appen til versjon 1.0.12+14 med de nyeste forbedringene i sjåførapplikasjonen.';

  @override
  String get changelogVersion1113Release =>
      'Play Store-bygget ble oppdatert til versjon 1.0.11+13 (versjonskode 13).';

  @override
  String get changelogVersion1112Release =>
      'Sjåførapplikasjonen ble utgitt i versjon 1.0.11+12, og utgivelsesmetadataene ble registrert.';

  @override
  String get changelogVersion1011Documents =>
      'La til validering av obligatoriske dokumenter for bilsjåfører.';

  @override
  String get changelogVersion1011Uploads =>
      'Obligatoriske dokumenter markeres tydeligere, og håndteringen av opplastingsstatus er forbedret.';

  @override
  String get changelogVersion1011Feedback =>
      'Forbedret validering og feilmeldinger ved lagring av profilendringer.';

  @override
  String get changelogVersion1011Release =>
      'Sjåførapplikasjonen ble utgitt i versjon 1.0.10+11.';

  @override
  String get changelogVersion0910Crashlytics =>
      'La til Crashlytics-rapportering for alvorlige feil i release-bygg.';

  @override
  String get changelogVersion0910Notifications =>
      'Forbedret varslenes livssyklus, deduplisering og håndtering av ordremeldinger.';

  @override
  String get changelogVersion0910Platform =>
      'Oppdaterte release-konfigurasjonen for Android, iOS, macOS og web med utviklings- og produksjonsflavors.';

  @override
  String get changelogVersion0910Release =>
      'Sjåførapplikasjonen ble utgitt i versjon 1.0.9+10.';

  @override
  String get notificationsAllRead => 'Alt lest';

  @override
  String notificationsNewCount(String count) {
    return '$count nye';
  }

  @override
  String notificationsUnreadCount(int count) {
    return '$count uleste varsler';
  }

  @override
  String get enterYourEmail => 'Skriv inn e-postadressen din';

  @override
  String get pleaseEnterYourEmail => 'Vennligst skriv inn e-postadressen din';

  @override
  String get pleaseEnterValidEmail =>
      'Vennligst skriv inn en gyldig e-postadresse';

  @override
  String get emailRequiredTitle => 'Legg til e-postadressen din';

  @override
  String get emailRequiredMessage =>
      'En gyldig e-postadresse er nå påkrevd for alle TaybGo-sjåfører. Legg til e-posten din for å fortsette.';

  @override
  String get saveEmail => 'Lagre e-post';

  @override
  String get cashToCollect => 'Kontant å kreve inn';

  @override
  String cashToCollectAmount(String amount) {
    return 'Kontant å kreve inn: $amount';
  }

  @override
  String get paidViaGiftCard => 'Betalt med gavekort';

  @override
  String get paidInFullViaWallet => 'Betalt med gavekort-lommebok';

  @override
  String get ordersWillAppearHere => 'Bestillingene dine vises her';

  @override
  String get improveLiveLocationTitle => 'Forbedre sanntidsposisjon';

  @override
  String improveLiveLocationMessage(String permission) {
    return 'Du er på nett nå. For mest mulig pålitelig oppdragstildeling og sporing bør du sette posisjonstilgang til \"$permission\".';
  }

  @override
  String get locationPermissionAlways => 'Alltid';

  @override
  String get locationPermissionAllowAllTime => 'Tillat alltid';

  @override
  String get improveLiveLocationStepsIos =>
      'Åpne Innstillinger, velg Posisjon og deretter Alltid.';

  @override
  String get improveLiveLocationStepsAndroid =>
      'Åpne Appinnstillinger, velg Tillatelser > Posisjon og deretter Tillat alltid.';

  @override
  String get later => 'Senere';

  @override
  String get openSettings => 'Åpne innstillinger';

  @override
  String get pendingApprovalWhatHappensNext => 'Hva skjer videre';

  @override
  String get pendingApprovalStepReview => 'Vi gjennomgår søknaden din';

  @override
  String get pendingApprovalStepNotified =>
      'Du får beskjed når den er godkjent';

  @override
  String get pendingApprovalStepStartEarning => 'Begynn å tjene med leveringer';

  @override
  String get selectLanguage => 'Velg språk';

  @override
  String get orderIdCopied => 'Bestillings-ID kopiert';

  @override
  String get adminSupport => 'Admin-støtte';

  @override
  String get navTurnLeft => 'Sving til venstre';

  @override
  String get navTurnRight => 'Sving til høyre';

  @override
  String get navSlightLeft => 'Hold svakt til venstre';

  @override
  String get navSlightRight => 'Hold svakt til høyre';

  @override
  String navTurnDirection(String direction) {
    return 'Sving $direction';
  }

  @override
  String get navContinueStraight => 'Fortsett rett frem';

  @override
  String get navEnterRoundabout => 'Kjør inn i rundkjøringen';

  @override
  String get navArriveAtDestination => 'Ankommet målet';

  @override
  String get navHeadTowards => 'Kjør mot';

  @override
  String get navContinue => 'Fortsett';

  @override
  String navOntoRoad(String instruction, String roadName) {
    return '$instruction inn på $roadName';
  }

  @override
  String get navHeadTowardsDestination => 'Kjør mot destinasjonen';

  @override
  String get couldNotGetLocation => 'Kunne ikke hente posisjon';

  @override
  String get navDemoInstruction => 'Sving til høyre inn på Main Street';

  @override
  String get generalMarket => 'Dagligvarebutikk';

  @override
  String get orderUpdatedByStoreTitle => 'Bestilling oppdatert av butikk';

  @override
  String orderUpdatedByStoreCashNotice(String amount) {
    return 'Denne bestillingen ble endret av butikken før henting. Krev inn $amount fra kunden.';
  }

  @override
  String get newOfferAvailableBanner => 'Nytt leveringstilbud tilgjengelig';

  @override
  String get viewOffer => 'Vis';

  @override
  String get changelogDateDec2 => '2. desember 2026';

  @override
  String get changelogDateOct17 => '17. oktober 2026';

  @override
  String get changelogDateOct14 => '14. oktober 2026';

  @override
  String get changelogVersion101923EmailGate =>
      'Påkrevd gyldig e-post ved søknad og profilredigering, beskyttet av en blokkerende e-postkontroll på faner og frittstående ruter.';

  @override
  String get changelogVersion101923SplitAndMarket =>
      'Lagt til merker for dagligvaremarked, kontantbeløp å kreve inn etter lommebok/gavekort, varsler om selgers prisendring, bekreftede leveringshandlinger og synkronisert inntjening av gebyr + tips.';

  @override
  String get changelogVersion101923Notifications =>
      'Lagt til direkterefresh av varsler og trykknavigasjon for ordrer, tilbud, sjåførverifisering og supportsaker.';

  @override
  String get changelogVersion101923NavigationUx =>
      'Lagt til trygg tilbake-navigasjon, manøverbaserte lokaliserte svinginstruksjoner, responsiv supporttilgang ved ventende godkjenning og RTL-trygg avstand.';

  @override
  String get changelogVersion101923Translations =>
      'Oppnådd 100 % oversettelsesparitet på tvers av alle 11 støttede sjåførspråk.';

  @override
  String get changelogVersion101923Release =>
      'Lansert TaybGo Driver versjon 1.0.19+23.';

  @override
  String get changelogVersion101822Euros =>
      'Viste euro konsekvent på hjemmesiden, ordrelinjer og totaler, leveringsgebyrer, tips, inntjeningsoversikter og profiltotaler.';

  @override
  String get changelogVersion101822Release =>
      'Lansert TaybGo Driver versjon 1.0.18+22.';

  @override
  String get changelogVersion101721Inbox =>
      'Lagt til live merke for uleste varsler, vedvarende synkronisering av lest-status, samlet opprydding ved utlogging og lydinnstillinger.';

  @override
  String get changelogVersion101721Release =>
      'Lansert TaybGo Driver versjon 1.0.17+21.';

  @override
  String legalConsentLabel(String terms, String privacy) {
    return 'Jeg godtar $terms og $privacy.';
  }

  @override
  String get legalConsentRequired =>
      'Vennligst godta tjenestevilkårene og personvernreglene for å fortsette.';
}
