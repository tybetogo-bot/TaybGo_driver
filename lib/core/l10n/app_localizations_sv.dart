// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get appName => 'TaybGo Förare';

  @override
  String get welcome => 'Välkommen';

  @override
  String get getStarted => 'Kom igång';

  @override
  String get next => 'Nästa';

  @override
  String get skip => 'Hoppa över';

  @override
  String get done => 'Klar';

  @override
  String get cancel => 'Avbryt';

  @override
  String get confirm => 'Bekräfta';

  @override
  String get save => 'Spara';

  @override
  String get edit => 'Redigera';

  @override
  String get delete => 'Radera';

  @override
  String get retry => 'Försök igen';

  @override
  String get loading => 'Laddar...';

  @override
  String get error => 'Fel';

  @override
  String get success => 'Lyckades';

  @override
  String get seeAll => 'Visa alla';

  @override
  String get or => 'ELLER';

  @override
  String get onboardingTitle1 => 'Börja tjäna idag';

  @override
  String get onboardingDesc1 =>
      'Gå med tusentals förare som tjänar på sitt eget schema';

  @override
  String get onboardingTitle2 => 'Acceptera beställningar enkelt';

  @override
  String get onboardingDesc2 =>
      'Få aviseringar om nya beställningar och acceptera med ett tryck';

  @override
  String get onboardingTitle3 => 'Navigera & Leverera';

  @override
  String get onboardingDesc3 =>
      'Inbyggd navigering hjälper dig att nå destinationer snabbare';

  @override
  String get phoneNumber => 'Telefonnummer';

  @override
  String get enterPhoneNumber => 'Ange ditt telefonnummer';

  @override
  String get phoneHint => '+46 70 123 45 67';

  @override
  String get sendOtp => 'Skicka kod';

  @override
  String get verifyOtp => 'Verifiera kod';

  @override
  String get enterOtp => 'Ange koden vi skickade till';

  @override
  String get resendOtp => 'Skicka kod igen';

  @override
  String resendOtpIn(int seconds) {
    return 'Skicka kod igen om ${seconds}s';
  }

  @override
  String get invalidOtp => 'Ogiltig verifieringskod';

  @override
  String get invalidCredentials => 'Fel telefonnummer eller lösenord.';

  @override
  String get otpSent => 'Verifieringskod skickad';

  @override
  String get errorsAuthPhoneAlreadyRegistered =>
      'Det här numret är redan registrerat.';

  @override
  String get email => 'E-post';

  @override
  String get enterEmail => 'Ange din e-post';

  @override
  String get signUpWithApple => 'Registrera med Apple';

  @override
  String get signUpWithGoogle => 'Registrera med Google';

  @override
  String get forgotPassword => 'Glömt lösenord';

  @override
  String get password => 'Lösenord';

  @override
  String get enterPassword => 'Ange ditt lösenord';

  @override
  String get signIn => 'Logga in';

  @override
  String get passwordRequiredForDriver =>
      'Inloggning med lösenord krävs för förarkonton.';

  @override
  String get checkingSignInMethod => 'Kontrollerar inloggningsmetod…';

  @override
  String get configFallback =>
      'Kunde inte uppdatera inloggningsinställningar. Använder lösenordsinloggning.';

  @override
  String get updateRequiredTitle => 'Uppdatering krävs';

  @override
  String get updateRequiredMessage =>
      'Installera den senaste versionen av TaybGo Driver för att fortsätta.';

  @override
  String latestVersionLabel(String version) {
    return 'Senaste version: $version';
  }

  @override
  String get updateNow => 'Uppdatera nu';

  @override
  String get checkAgain => 'Kontrollera igen';

  @override
  String get invalidUpdateUrl =>
      'Uppdateringslänken är inte tillgänglig. Försök igen.';

  @override
  String get couldNotOpenLink => 'Det gick inte att öppna den här länken.';

  @override
  String get driverApplication => 'Föraransökan';

  @override
  String get personalInfo => 'Personlig information';

  @override
  String get vehicleInfo => 'Fordonsinformation';

  @override
  String get documents => 'Dokument';

  @override
  String get otherDocuments => 'Övriga dokument';

  @override
  String get reviewSubmit => 'Granska & Skicka';

  @override
  String get fullName => 'Fullständigt namn';

  @override
  String get age => 'Födelsedatum';

  @override
  String get dateOfBirth => 'Födelsedatum';

  @override
  String get address => 'Adress';

  @override
  String get addressStepTitle => 'Sparad adress';

  @override
  String get addressStepSubtitle =>
      'Sök efter din hemadress och välj rätt resultat från Google.';

  @override
  String get addressOptionalSubtitle =>
      'Krävs — välj en adress från Google så vi kan bekräfta ditt serviceområde.';

  @override
  String get addressRequired => 'Sök efter och välj din adress.';

  @override
  String get searchForAddress => 'Sök efter din adress';

  @override
  String get searchAddressHint => 'Börja skriva gata, byggnad eller plats';

  @override
  String get addressSelected => 'Adress vald';

  @override
  String get addressDetails => 'Adressdetaljer';

  @override
  String get addressSearchUnavailable =>
      'Adresssökning är inte konfigurerad för den här versionen.';

  @override
  String get addressSearchError =>
      'Kunde inte hämta adressresultat. Kontrollera anslutningen och försök igen.';

  @override
  String get noAddressResults =>
      'Inga matchande adresser hittades. Prova att lägga till stad eller postnummer.';

  @override
  String get selectAddressSuggestion =>
      'Välj en adress bland Google-förslagen.';

  @override
  String get addressCoordinatesMissing =>
      'Detta resultat saknar platsdata. Välj en annan adress.';

  @override
  String get clearAddress => 'Rensa adress';

  @override
  String get addressLabel => 'Adressetikett';

  @override
  String get addressLabelHint => 't.ex. Hem';

  @override
  String get fullAddress => 'Fullständig adress';

  @override
  String get fullAddressHint => 't.ex. Kungsgatan 12, Stockholm';

  @override
  String get latitude => 'Latitud';

  @override
  String get latitudeHint => 't.ex. 59.329300';

  @override
  String get longitude => 'Longitud';

  @override
  String get longitudeHint => 't.ex. 18.068600';

  @override
  String get useCurrentLocation => 'Använd nuvarande plats';

  @override
  String get streetName => 'Gatunamn';

  @override
  String get streetNameHint => 't.ex. Kungsgatan';

  @override
  String get houseNumber => 'Husnummer';

  @override
  String get houseNumberHint => 't.ex. 12';

  @override
  String get city => 'Stad';

  @override
  String get cityHint => 't.ex. Stockholm';

  @override
  String get postalCode => 'Postnummer';

  @override
  String get postalCodeHint => 't.ex. 11122';

  @override
  String get country => 'Land';

  @override
  String get countryHint => 't.ex. SE';

  @override
  String get addressRequiredFields =>
      'Etikett, latitud, longitud och fullständig adress krävs tillsammans.';

  @override
  String get invalidLatitude => 'Ange en giltig latitud mellan -90 och 90.';

  @override
  String get invalidLongitude => 'Ange en giltig longitud mellan -180 och 180.';

  @override
  String get locationFetchFailed =>
      'Kunde inte fastställa din nuvarande plats.';

  @override
  String get vehicleType => 'Fordonstyp';

  @override
  String get selectVehicleType => 'Välj fordonstyp';

  @override
  String get car => 'Bil';

  @override
  String get van => 'Skåpbil';

  @override
  String get motorcycle => 'Motorcykel';

  @override
  String get bicycle => 'Cykel';

  @override
  String get scooter => 'Skoter';

  @override
  String get licensePlate => 'Registreringsskylt';

  @override
  String get vehicleModel => 'Fordonsmodell';

  @override
  String get vehicleYear => 'Fordonsår';

  @override
  String get vehicleColor => 'Fordonsfärg';

  @override
  String get serviceType => 'Tjänstetyp';

  @override
  String get selectServiceType => 'Vilka tjänster kommer du att erbjuda?';

  @override
  String get foodDelivery => 'Matleverans';

  @override
  String get shipping => 'Frakt';

  @override
  String get taxi => 'Taxi';

  @override
  String get foodOrder => 'Matbeställning';

  @override
  String get shippingOrder => 'Fraktorder';

  @override
  String get taxiRide => 'Taxiresa';

  @override
  String get allOrders => 'Alla';

  @override
  String get uploadDocuments => 'Ladda upp dokument';

  @override
  String get driversLicense => 'Körkort';

  @override
  String get nationalId => 'Identitetskort';

  @override
  String get healthInsuranceDocument => 'Sjukförsäkringsdokument';

  @override
  String get addressDocument => 'Adressdokument';

  @override
  String get bankDocument => 'Bankdokument';

  @override
  String get vehicleRegistration => 'Fordonsregistrering';

  @override
  String get insurance => 'Försäkring';

  @override
  String get profilePhoto => 'Profilbild';

  @override
  String get uploadPhoto => 'Ladda upp foto';

  @override
  String get takePhoto => 'Ta foto';

  @override
  String get chooseFromGallery => 'Välj från galleri';

  @override
  String get submitApplication => 'Skicka ansökan';

  @override
  String get applicationSubmitted => 'Ansökan skickad';

  @override
  String get applicationPending => 'Din ansökan granskas';

  @override
  String get applicationApproved => 'Ansökan godkänd';

  @override
  String get applicationRejected => 'Ansökan avvisad';

  @override
  String get pendingApprovalMessage =>
      'Vi granskar dina dokument. Det tar vanligtvis 24-48 timmar.';

  @override
  String get vehicleChangeWarningTitle => 'Fordonsändringar kräver godkännande';

  @override
  String get vehicleChangeWarningMessage =>
      'Om du ändrar dina fordonsuppgifter pausas ditt konto tills administrationen granskat och godkänt uppdateringen.';

  @override
  String get vehicleChangeWarningNote =>
      'Du kan inte gå online eller ta emot nya uppdrag under granskningen.';

  @override
  String get vehicleChangeWarningConfirm => 'Bekräfta och spara';

  @override
  String get home => 'Hem';

  @override
  String get orders => 'Beställningar';

  @override
  String get recentOrders => 'Senaste beställningar';

  @override
  String get earnings => 'Inkomster';

  @override
  String get profile => 'Profil';

  @override
  String get search => 'Sök';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get goOnline => 'Gå online';

  @override
  String get goOffline => 'Gå offline';

  @override
  String get tapToGoOnline => 'Tryck för att gå online';

  @override
  String get tapToGoOffline => 'Tryck för att gå offline';

  @override
  String get youAreOnline => 'Du är online och redo att ta emot beställningar';

  @override
  String get youAreOffline =>
      'Du är offline. Gå online för att ta emot beställningar';

  @override
  String get newOrder => 'Ny beställning';

  @override
  String get newOrderTitle => 'Ny beställning!';

  @override
  String get newOrderSubtitle => 'Acceptera innan tiden tar slut';

  @override
  String get orderDetails => 'Beställningsdetaljer';

  @override
  String get navigate => 'Navigera';

  @override
  String get details => 'Detaljer';

  @override
  String get acceptOrder => 'Acceptera beställning';

  @override
  String get rejectOrder => 'Avvisa beställning';

  @override
  String get accept => 'Acceptera';

  @override
  String get reject => 'Avvisa';

  @override
  String acceptIn(int seconds) {
    return 'Acceptera om ${seconds}s';
  }

  @override
  String get orderAccepted => 'Beställning accepterad';

  @override
  String get items => 'artiklar';

  @override
  String get time => 'Tid';

  @override
  String get orderRejected => 'Beställning avvisad';

  @override
  String get orderCompleted => 'Beställning slutförd';

  @override
  String get orderCancelled => 'Beställning avbruten';

  @override
  String get pending => 'Väntar';

  @override
  String get searchingForDriver => 'Söker förare';

  @override
  String get driverNotificationSent => 'Föraravisering skickad';

  @override
  String get rejected => 'Avvisad';

  @override
  String get cancelled => 'Avbruten';

  @override
  String get delivered => 'Levererad';

  @override
  String get expired => 'Utgången';

  @override
  String get restaurantDelivered => 'Levererad av restaurang';

  @override
  String get pickup => 'Upphämtning';

  @override
  String get dropoff => 'Avlämning';

  @override
  String get pickupLocation => 'Upphämtningsplats';

  @override
  String get dropoffLocation => 'Avlämningsplats';

  @override
  String get route => 'Rutt';

  @override
  String get inProgress => 'Pågår';

  @override
  String get headingToPickup => 'På väg till upphämtningsplats';

  @override
  String get headingToDropoff => 'På väg till avlämningsplats';

  @override
  String get atPickupLocation => 'Vid upphämtningsplats';

  @override
  String get atDropoffLocation => 'Vid avlämningsplats';

  @override
  String get orderId => 'Beställnings-ID';

  @override
  String get customer => 'Kund';

  @override
  String get itemsOrdered => 'Artiklar';

  @override
  String get callCustomer => 'Ring kund';

  @override
  String get distance => 'Avstånd';

  @override
  String get estimatedTime => 'Beräknad tid';

  @override
  String get yourDistanceTo => 'Ditt avstånd till';

  @override
  String get km => 'km';

  @override
  String get min => 'min';

  @override
  String get startNavigation => 'Starta navigering';

  @override
  String get arrivedAtPickup => 'Ankom till upphämtning';

  @override
  String get startDelivery => 'Starta leverans';

  @override
  String get arrivedAtDropoff => 'Ankom till avlämning';

  @override
  String get completeOrder => 'Slutför beställning';

  @override
  String get markAsDelivered => 'Markera som levererad';

  @override
  String get acceptOrderConfirmation =>
      'Är du säker på att du vill acceptera denna beställning?';

  @override
  String get rejectOrderConfirmation =>
      'Är du säker på att du vill avvisa denna beställning?';

  @override
  String get startDeliveryConfirmation =>
      'Bekräfta att du har hämtat beställningen och påbörjar leveransen?';

  @override
  String get arrivedAtDropoffConfirmation =>
      'Bekräfta att du har ankommit till avlämningsplatsen?';

  @override
  String get completeOrderConfirmation =>
      'Bekräfta att du har slutfört denna leverans?';

  @override
  String get updatingStatus => 'Uppdaterar status...';

  @override
  String get tip => 'Dricks';

  @override
  String get earnings_label => 'Inkomster';

  @override
  String get deliveryFee => 'Leveransavgift';

  @override
  String get driverDeliveryFee => 'Förarens leveransersättning';

  @override
  String get requiredVehicle => 'Krävt fordon';

  @override
  String get packageDetails => 'Paketdetaljer';

  @override
  String get packageSize => 'Storlek';

  @override
  String get packageWeight => 'Vikt';

  @override
  String get packageContents => 'Innehåll';

  @override
  String get rideDetails => 'Resedetaljer';

  @override
  String get deliveryInstructions => 'Instruktioner';

  @override
  String get typeDetailsUnavailable =>
      'Ytterligare detaljer visas när de tillhandahålls av dispatch.';

  @override
  String get headToPassenger => 'Kör till passagerare';

  @override
  String get passengerDroppedOff => 'Passagerare avsläppt';

  @override
  String get completeRide => 'Slutför resa';

  @override
  String get acceptRide => 'Acceptera resa';

  @override
  String get acceptShippingOrder => 'Acceptera sändning';

  @override
  String get total => 'Totalt';

  @override
  String get currentOrders => 'Aktuella beställningar';

  @override
  String get orderHistory => 'Beställningshistorik';

  @override
  String get noOrdersYet => 'Inga beställningar ännu';

  @override
  String get noActiveOrders => 'Inga aktiva beställningar';

  @override
  String get waitingForOrders => 'Väntar på nya beställningar...';

  @override
  String get totalOrders => 'Totala beställningar';

  @override
  String get totalEarnings => 'Totala inkomster';

  @override
  String get avgTripTime => 'Genomsn. restid';

  @override
  String get completionRate => 'Slutförandegrad';

  @override
  String get rating => 'Betyg';

  @override
  String get todayEarnings => 'Dagens inkomster';

  @override
  String get weeklyEarnings => 'Veckovis inkomster';

  @override
  String get monthlyEarnings => 'Månadsvis inkomster';

  @override
  String get lastMonthEarnings => 'Förra månadens inkomster';

  @override
  String get viewPayslips => 'Visa lönebesked';

  @override
  String get payslipsSentEmail => 'Lönebesked skickas till din e-post';

  @override
  String get settings => 'Inställningar';

  @override
  String get language => 'Språk';

  @override
  String get english => 'Engelska';

  @override
  String get german => 'Tyska';

  @override
  String get french => 'Franska';

  @override
  String get arabic => 'Arabiska';

  @override
  String get luxembourgish => 'Luxemburgska';

  @override
  String get italian => 'Italienska';

  @override
  String get dutch => 'Nederländska';

  @override
  String get swedish => 'Svenska';

  @override
  String get norwegian => 'Norska';

  @override
  String get danish => 'Danska';

  @override
  String get finnish => 'Finska';

  @override
  String get theme => 'Tema';

  @override
  String get lightMode => 'Ljust läge';

  @override
  String get darkMode => 'Mörkt läge';

  @override
  String get systemDefault => 'Systemstandard';

  @override
  String get notifications => 'Aviseringar';

  @override
  String get orderNotifications => 'Beställningsaviseringar';

  @override
  String get promotionalNotifications => 'Kampanjaviseringar';

  @override
  String get soundEnabled => 'Ljud aktiverat';

  @override
  String get vibrationEnabled => 'Vibration aktiverad';

  @override
  String get notificationSoundRepeats => 'Upprepa aviseringsljud';

  @override
  String notificationSoundRepeatsEnabledDesc(int count) {
    return 'Spela upp signalljudet $count g?ng(er) f?r varje avisering.';
  }

  @override
  String get notificationSoundRepeatsDisabledDesc =>
      'Aktivera ljud f?rst f?r att v?lja hur m?nga g?nger signalen ska upprepas.';

  @override
  String get notificationSoundRepeatsPickerDesc =>
      'V?lj hur m?nga g?nger signalljudet ska upprepas f?r varje avisering.';

  @override
  String get notificationRepeatTime => '1 g?ng';

  @override
  String notificationRepeatTimes(int count) {
    return '$count g?nger';
  }

  @override
  String get noNotifications => 'Inga aviseringar ännu';

  @override
  String get noNotificationsDesc => 'Dina aviseringar visas här';

  @override
  String get today => 'Idag';

  @override
  String get yesterday => 'Igår';

  @override
  String get earlier => 'Tidigare';

  @override
  String get markAllRead => 'Markera alla som lästa';

  @override
  String get clearAll => 'Rensa alla';

  @override
  String get newOrderReceived => 'Ny beställning mottagen';

  @override
  String get orderAcceptedNotif => 'Beställning accepterad';

  @override
  String get orderDeliveredNotif => 'Beställning levererad';

  @override
  String get earningsReceived => 'Inkomster mottagna';

  @override
  String get weeklyReportReady => 'Veckorapporten är klar';

  @override
  String get accountUpdated => 'Konto uppdaterat';

  @override
  String get account => 'Konto';

  @override
  String get editProfile => 'Redigera profil';

  @override
  String get currentAddress => 'Nuvarande adress';

  @override
  String get editAddress => 'Redigera adress';

  @override
  String get saveAddress => 'Spara adress';

  @override
  String get noAddressAdded => 'Ingen adress tillagd ännu';

  @override
  String get addressUpdatedSuccessfully => 'Adress uppdaterad';

  @override
  String get failedToUpdateAddress => 'Det gick inte att uppdatera adressen';

  @override
  String get changePassword => 'Ändra lösenord';

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get termsOfService => 'Användarvillkor';

  @override
  String get helpSupport => 'Hjälp & Support';

  @override
  String get contactUs => 'Kontakta oss';

  @override
  String get logout => 'Logga ut';

  @override
  String get logoutConfirm => 'Är du säker på att du vill logga ut?';

  @override
  String get deleteAccount => 'Radera konto';

  @override
  String get deleteAccountConfirm =>
      'Är du säker på att du vill radera ditt konto? Denna åtgärd kan inte ångras.';

  @override
  String get networkError => 'Nätverksfel. Kontrollera din anslutning.';

  @override
  String get somethingWentWrong => 'Något gick fel. Försök igen.';

  @override
  String get sessionExpired => 'Sessionen har gått ut. Logga in igen.';

  @override
  String get locationPermissionDenied => 'Platstillstånd nekad';

  @override
  String get enableLocationServices =>
      'Aktivera platstjänster för att fortsätta';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get goodMorning => 'God morgon';

  @override
  String get goodAfternoon => 'God eftermiddag';

  @override
  String get goodEvening => 'God kväll';

  @override
  String get locationRequired => 'Plats krävs';

  @override
  String get enableLocationAccess =>
      'Aktivera platsåtkomst för att ta emot beställningar.';

  @override
  String get enable => 'Aktivera';

  @override
  String get pleaseEnableLocationInSettings =>
      'Aktivera plats i inställningarna.';

  @override
  String get backgroundLocationTitle => 'Tillåt plats i bakgrunden';

  @override
  String get backgroundLocationMessage =>
      'För att TaybGo ska kunna skicka din plats när appen är i bakgrunden, öppna inställningarna och välj ”Tillåt alltid”.';

  @override
  String get gpsDisabled => 'GPS inaktiverad';

  @override
  String get pleaseEnableGps => 'Aktivera GPS för att ta emot beställningar.';

  @override
  String get failedToUpdateStatus => 'Kunde inte uppdatera status';

  @override
  String get ok => 'OK';

  @override
  String get accountUnderReview => 'Konto granskas';

  @override
  String get accountBeingVerified =>
      'Ditt konto verifieras. Du meddelas när det godkänns.';

  @override
  String get receivingOrders => 'Tar emot beställningar';

  @override
  String get goOnlineToStart => 'Gå online för att starta';

  @override
  String get noRecentOrders => 'Inga senaste beställningar';

  @override
  String get headToPickup => 'Åk till upphämtning';

  @override
  String get onTheWay => 'På väg';

  @override
  String get atDelivery => 'Vid leverans';

  @override
  String get continueText => 'Fortsätt';

  @override
  String get week => 'Vecka';

  @override
  String get month => 'Månad';

  @override
  String get avgPerOrder => 'Genomsn./Beställning';

  @override
  String get allTime => 'Totalt';

  @override
  String get noEarningsData => 'Inga inkomstdata';

  @override
  String get completeOrdersToSeeEarnings =>
      'Slutför beställningar för att se dina inkomster';

  @override
  String get verified => 'Verifierad';

  @override
  String get approved => 'Godkänd';

  @override
  String joinedOn(Object date) {
    return 'Medlem sedan $date';
  }

  @override
  String get driver => 'Förare';

  @override
  String get knowledgeBase => 'Kunskapsbank';

  @override
  String get searchForHelp => 'Sök efter hjälp...';

  @override
  String get noArticlesFound => 'Inga artiklar hittades';

  @override
  String get tryDifferentSearch => 'Prova en annan sökterm';

  @override
  String get noCategoriesAvailable => 'Inga kategorier tillgängliga';

  @override
  String articlesCount(int count) {
    return '$count artiklar';
  }

  @override
  String get articleNotFound => 'Artikel hittades inte';

  @override
  String get wasArticleHelpful => 'Var denna artikel hjälpsam?';

  @override
  String get thankYouFeedback => 'Tack för din feedback!';

  @override
  String get willImproveArticle => 'Vi kommer att förbättra denna artikel.';

  @override
  String get relatedArticles => 'Relaterade artiklar';

  @override
  String get kbTip => 'Tips';

  @override
  String get kbWarning => 'Varning';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nej';

  @override
  String get article => 'Artikel';

  @override
  String get browseKnowledgeBase => 'Bläddra i kunskapsbanken';

  @override
  String sectionsCount(int count) {
    return '$count avsnitt';
  }

  @override
  String minRead(int count) {
    return '$count min läsning';
  }

  @override
  String get tourAccountUnderReviewTitle => 'Konto granskas';

  @override
  String get tourAccountUnderReviewDesc =>
      'Ditt konto verifieras. Du kan utforska appen medan du väntar på godkännande.';

  @override
  String get tourGoOnlineTitle => 'Gå online för att ta emot beställningar';

  @override
  String get tourGoOnlineDesc =>
      'Aktivera denna knapp när du är redo att acceptera leveranser. Du kan gå offline när som helst.';

  @override
  String get tourDailyStatsTitle => 'Din dagliga statistik';

  @override
  String get tourDailyStatsDesc =>
      'Följ dina beställningar, inkomster och betyg här. Statistiken uppdateras i realtid.';

  @override
  String get tourNewOrderTitle => 'Ny beställning mottagen!';

  @override
  String get tourNewOrderDesc =>
      'Så här ser nya beställningar ut. Granska upphämtning, avlämning, avstånd och betalning.';

  @override
  String get tourOrdersTabTitle => 'Beställningsflik';

  @override
  String get tourOrdersTabDesc =>
      'Växla mellan aktuella beställningar och beställningshistorik.';

  @override
  String get tourTotalEarningsTitle => 'Dina totala inkomster';

  @override
  String get tourTotalEarningsDesc =>
      'Följ alla dina inkomster här — grundlön, dricks och bonusar.';

  @override
  String get tourEarningsBreakdownTitle => 'Inkomstöversikt';

  @override
  String get tourEarningsBreakdownDesc =>
      'Se dina totala beställningar och genomsnittliga inkomster per beställning.';

  @override
  String get tourRouteDetailsTitle => 'Ruttdetaljer';

  @override
  String get tourRouteDetailsDesc =>
      'Se den fullständiga upphämtnings- och avlämningsrutten med adresser, avstånd och beräknad tid.';

  @override
  String get tourYourEarningsTitle => 'Dina inkomster';

  @override
  String get tourYourEarningsDesc =>
      'Se den fullständiga betalningsöversikten — leveransavgift, dricks och total utbetalning.';

  @override
  String get tourNavActionsTitle => 'Navigering & Åtgärder';

  @override
  String get tourNavActionsDesc =>
      'Navigera till upphämtning/avlämning eller uppdatera beställningsstatus under resan.';

  @override
  String get tourTurnByTurnTitle => 'Steg-för-steg navigering';

  @override
  String get tourTurnByTurnDesc =>
      'Följ realtidsanvisningar till din upphämtnings- eller avlämningsplats.';

  @override
  String get tourTripControlsTitle => 'Reskontroller';

  @override
  String get tourTripControlsDesc =>
      'Växla mellan upphämtnings- och avlämningsrutter, se destinationsdetaljer och inkomster.';

  @override
  String get tourUpdateStatusTitle => 'Uppdatera status';

  @override
  String get tourUpdateStatusDesc =>
      'Tryck för att markera viktiga milstolpar — På väg, Levererad eller Slutförd.';

  @override
  String get tourAppSettingsTitle => 'Appinställningar';

  @override
  String get tourAppSettingsDesc =>
      'Ändra ditt språk, tema och få tillgång till kunskapsbanken för hjälp.';

  @override
  String get tourKnowledgeBaseTitle => 'Kunskapsbank';

  @override
  String get tourKnowledgeBaseDesc =>
      'Bläddra i steg-för-steg guider, tips och svar på vanliga frågor.';

  @override
  String get tourSkipBtn => 'Hoppa över';

  @override
  String get tourBackBtn => 'Tillbaka';

  @override
  String get tourNextBtn => 'Nästa';

  @override
  String get tourDoneBtn => 'Klar';

  @override
  String get tourWelcomeTitle => 'Välkommen till TaybGo!';

  @override
  String get tourWelcomeDesc =>
      'Ta en snabb rundtur för att lära dig använda appen';

  @override
  String get tourSkipForNow => 'Hoppa över för nu';

  @override
  String get tourStartBtn => 'Starta rundtur';

  @override
  String get tourCompleteTitle => 'Rundtur klar!';

  @override
  String get tourCompleteDesc =>
      'Du är redo att börja acceptera beställningar och tjäna med TaybGo!';

  @override
  String get tourBrowseKb => 'Bläddra i kunskapsbanken';

  @override
  String get tourGetStarted => 'Kom igång';

  @override
  String get selectCountry => 'Välj land';

  @override
  String get searchCountry => 'Sök land...';

  @override
  String get secure => 'Säker';

  @override
  String get wellSendVerificationCode => 'Vi skickar dig en verifieringskod';

  @override
  String get byConsentTerms =>
      'Genom att fortsätta godkänner du våra villkor och integritetspolicy';

  @override
  String get otpSentSuccessfully => 'Verifieringskod skickad';

  @override
  String resendIn(int seconds) {
    return 'Skicka igen om ${seconds}s';
  }

  @override
  String get resendCode => 'Skicka kod igen';

  @override
  String get verify => 'Verifiera';

  @override
  String get tellUsAboutYourself => 'Berätta om dig själv';

  @override
  String get basicInfoSubtitle =>
      'Vi behöver grundläggande information för att konfigurera ditt förarkonto';

  @override
  String get enterYourFullName => 'Ange ditt fullständiga namn';

  @override
  String get notAvailable => 'Inte tillgänglig';

  @override
  String get verifiedViaOtp => 'Verifierad via OTP';

  @override
  String get selectYourVehicle => 'Välj ditt fordon';

  @override
  String get vehicleStepSubtitle =>
      'Välj den fordonstyp du kommer att använda för leveranser';

  @override
  String get chooseYourServices => 'Välj dina tjänster';

  @override
  String get servicesStepSubtitle => 'Välj de leveranstyper du vill acceptera';

  @override
  String get deliverFoodDesc => 'Leverera mat från restauranger';

  @override
  String get deliverPackagesDesc => 'Leverera paket och försändelser';

  @override
  String get transportPassengersDesc => 'Transportera passagerare';

  @override
  String get changeServiceLater =>
      'Du kan ändra dina tjänstepreferenser senare i inställningarna';

  @override
  String get back => 'Tillbaka';

  @override
  String get completeRegistration => 'Slutför registrering';

  @override
  String get pleaseEnterYourName => 'Ange ditt namn';

  @override
  String get pleaseSelectService => 'Välj minst en tjänstetyp';

  @override
  String get pleaseUploadDriversLicense => 'Ladda upp ditt körkort';

  @override
  String get pleaseUploadNationalId => 'Ladda upp ditt nationella ID';

  @override
  String pleaseUploadDocument(Object documentName) {
    return 'Ladda upp $documentName';
  }

  @override
  String get registrationFailed => 'Registrering misslyckades. Försök igen.';

  @override
  String get stepPersonal => 'Personligt';

  @override
  String get stepVehicle => 'Fordon';

  @override
  String get stepServices => 'Tjänster';

  @override
  String applicationStepProgress(int current, int total) {
    return 'Steg $current av $total';
  }

  @override
  String applicationNextStep(String step) {
    return 'Nästa: $step';
  }

  @override
  String get ecoFriendlyOption => 'Miljövänligt alternativ';

  @override
  String get fastAndAgile => 'Snabb och smidig';

  @override
  String get mostVersatile => 'Mest mångsidig';

  @override
  String get largeDeliveries => 'Stora leveranser';

  @override
  String get deleteDataWarning =>
      'Detta raderar permanent all din data inklusive profil, betyg och beställningshistorik.';

  @override
  String get finalConfirmation => 'Sista bekräftelsen';

  @override
  String get finalDeleteWarning =>
      'Är du helt säker? Denna åtgärd är oåterkallelig och du förlorar all din data.';

  @override
  String get deleteMyAccount => 'Radera mitt konto';

  @override
  String get deletingAccount => 'Raderar konto...';

  @override
  String get accountDeletedSuccessfully => 'Konto raderat';

  @override
  String failedToDeleteAccount(String error) {
    return 'Kunde inte radera konto: $error';
  }

  @override
  String get justNow => 'Just nu';

  @override
  String minutesAgo(int minutes) {
    return '${minutes}m sedan';
  }

  @override
  String hoursAgo(int hours) {
    return '${hours}t sedan';
  }

  @override
  String daysAgo(int days) {
    return '${days}d sedan';
  }

  @override
  String get clearAllNotificationsConfirm =>
      'Är du säker på att du vill rensa alla aviseringar?';

  @override
  String get failedToLoadNotifications => 'Kunde inte ladda aviseringar';

  @override
  String get calculatingRoute => 'Beräknar rutt...';

  @override
  String get orderNotFound => 'Beställning hittades inte';

  @override
  String get goBack => 'Gå tillbaka';

  @override
  String get gpsUnavailableTapRetry =>
      'GPS otillgänglig. Tryck för att försöka igen.';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get fetchingLocation => 'Hämtar plats...';

  @override
  String secondsAgo(int seconds) {
    return '${seconds}s sedan';
  }

  @override
  String get subtotal => 'Delsumma';

  @override
  String get orderType => 'Typ';

  @override
  String get created => 'Skapad';

  @override
  String get accepted => 'Accepterad';

  @override
  String get completed => 'Slutförd';

  @override
  String get orderPaid => 'Betald';

  @override
  String get orderPaidDescription => 'Ingen kontantinsamling behövs';

  @override
  String get collectCash => 'Samla in kontanter';

  @override
  String get collectCashReminder =>
      'Kom ihåg att samla in betalningen från kunden';

  @override
  String collectCashAmountReminder(String amount) {
    return 'Ta betalt $amount av kunden innan du slutför.';
  }

  @override
  String get locationPermissionLostWhileOnline =>
      'Platsåtkomst är inaktiverad. Du kommer inte att ta emot beställningar förrän den är aktiverad.';

  @override
  String get batteryOptimizationTitle => 'Stäng av batterioptimering';

  @override
  String get batteryOptimizationMessage =>
      'För att hålla liveplats aktiv i bakgrunden, ställ in TaybGo Driver på obegränsad batterianvändning i Android-inställningarna.';

  @override
  String get batteryOptimizationBannerMessage =>
      'Batterioptimering kan pausa liveplats medan du är online. Ställ in TaybGo Driver på obegränsad batterianvändning.';

  @override
  String get profileUpdatedSuccessfully => 'Profil uppdaterad';

  @override
  String get failedToUpdateProfile => 'Kunde inte uppdatera profil';

  @override
  String get supportTickets => 'Supportärenden';

  @override
  String get supportFilterAll => 'Alla';

  @override
  String get supportFilterOpen => 'Öppna';

  @override
  String get supportFilterInProgress => 'Pågår';

  @override
  String get supportFilterClosed => 'Stängda';

  @override
  String get supportStatusOpen => 'Öppen';

  @override
  String get supportStatusInProgress => 'Pågår';

  @override
  String get supportStatusClosed => 'Stängd';

  @override
  String get supportPriorityLow => 'Låg';

  @override
  String get supportPriorityMedium => 'Medel';

  @override
  String get supportPriorityHigh => 'Hög';

  @override
  String get supportNoTickets => 'Inga ärenden ännu';

  @override
  String get supportNoTicketsDesc => 'Skapa ett ärende om du behöver hjälp';

  @override
  String get supportCreateTicket => 'Skapa ärende';

  @override
  String get supportTicketCreated => 'Ärende skapat';

  @override
  String get supportRelatedOrder => 'Relaterad beställning';

  @override
  String get supportSubject => 'Ämne';

  @override
  String get supportSubjectHint => 'Kort beskrivning av ditt problem';

  @override
  String get supportSubjectRequired => 'Ämne krävs';

  @override
  String get supportMessage => 'Meddelande';

  @override
  String get supportMessageHint => 'Beskriv ditt problem i detalj...';

  @override
  String get supportMessageRequired => 'Meddelande krävs';

  @override
  String get supportSubmitTicket => 'Skicka ärende';

  @override
  String get supportSelectOrder => 'Välj en beställning (valfritt)';

  @override
  String get supportNoOrder => 'Ingen specifik beställning';

  @override
  String get supportTicketDetail => 'Ärendedetaljer';

  @override
  String get supportNoMessages => 'Inga meddelanden ännu';

  @override
  String get supportTypeMessage => 'Skriv ett meddelande...';

  @override
  String get supportTicketClosed => 'Detta ärende är stängt';

  @override
  String get enterAge => 'Välj ditt födelsedatum';

  @override
  String get carSize => 'Bilstorlek';

  @override
  String get selectCarSize => 'Välj bilstorlek';

  @override
  String get carSizeX => 'Standard (X)';

  @override
  String get carSizeComfort => 'Comfort';

  @override
  String get carSizeXL => 'XL';

  @override
  String get carSizeBlack => 'Black';

  @override
  String get vehicleMake => 'Bilmärke';

  @override
  String get enterVehicleMake => 't.ex. Toyota, Volvo';

  @override
  String get enterVehicleModel => 't.ex. Corolla, V60';

  @override
  String get enterVehiclePlateNumber => 't.ex. ABC 123';

  @override
  String get enterVehicleColor => 't.ex. Vit, Svart';

  @override
  String get enterVehicleYear => 't.ex. 2020';

  @override
  String get selectVehicleYear => 'Välj årsmodell';

  @override
  String get vehicleDetailsTitle => 'Fordonsdetaljer';

  @override
  String get vehicleDetailsSubtitle => 'Berätta mer om ditt fordon';

  @override
  String get stepDetails => 'Detaljer';

  @override
  String get stepDocuments => 'Dokument';

  @override
  String get documentsTitle => 'Ladda upp dokument';

  @override
  String get documentsSubtitle =>
      'Ladda upp alla nödvändiga dokument för att slutföra din ansökan';

  @override
  String get tapToUpload => 'Tryck för att ladda upp';

  @override
  String get uploadingFile => 'Laddar upp...';

  @override
  String get uploadFailed =>
      'Uppladdning misslyckades. Tryck för att försöka igen.';

  @override
  String get uploaded => 'Uppladdad';

  @override
  String get changePhoto => 'Ändra';

  @override
  String get camera => 'Kamera';

  @override
  String get gallery => 'Galleri';

  @override
  String get file => 'Fil';

  @override
  String get pleaseEnterAge => 'Vänligen välj ditt födelsedatum';

  @override
  String get invalidAge => 'Förare måste vara mellan 18 och 80 år gamla';

  @override
  String get pleaseSelectCarSize => 'Vänligen välj en bilstorlek';

  @override
  String get pleaseEnterPlateNumber => 'Vänligen ange registreringsnummer';

  @override
  String get pleaseEnterVehicleColor => 'Vänligen ange fordonets färg';

  @override
  String get pleaseEnterVehicleMake => 'Vänligen ange fordonets märke';

  @override
  String get pleaseEnterVehicleModel => 'Vänligen ange fordonets modell';

  @override
  String get pleaseEnterVehicleYear => 'Vänligen ange fordonets årsmodell';

  @override
  String get invalidVehicleYear => 'Vänligen välj en giltig årsmodell';

  @override
  String get dropOrder => 'Släpp beställning';

  @override
  String get dropOrderDescription =>
      'Skicka tillbaka denna accepterade beställning till dispatch så en annan förare kan ta den.';

  @override
  String get dropOrderConfirmation =>
      'Är du säker på att du vill släppa den här beställningen? Den tas bort från dina aktiva beställningar.';

  @override
  String get dropOrderWarning =>
      'Denna åtgärd är endast tillgänglig före upphämtning.';

  @override
  String get keepOrder => 'Behåll beställning';

  @override
  String get orderDroppedSuccessfully => 'Beställning återlämnad till dispatch';

  @override
  String get failedToDropOrder =>
      'Det gick inte att släppa beställningen. Försök igen.';

  @override
  String get orderAlreadyTaken =>
      'Denna beställning har redan tagits av en annan förare';

  @override
  String get orderSuggestionExpired => 'Detta ordererbjudande har gått ut';

  @override
  String get failedToAcceptOrder =>
      'Det gick inte att acceptera beställningen. Försök igen.';

  @override
  String get failedToRejectOrder => 'Det gick inte att avvisa beställningen';

  @override
  String get changelog => 'Ändringslogg';

  @override
  String get changelogTitle => 'Vad är nytt?';

  @override
  String get changelogSubtitle =>
      'Se de senaste förbättringarna i TaybGo Driver.';

  @override
  String get changelogCurrent => 'Aktuell';

  @override
  String get changelogBuild => 'Build';

  @override
  String get changelogReleased => 'Släppt';

  @override
  String get changelogReleaseNotes => 'Versionsanteckningar';

  @override
  String get changelogHighlights => 'Höjdpunkter';

  @override
  String get changelogFixes => 'Rättningar';

  @override
  String get changelogImprovements => 'Förbättringar';

  @override
  String get changelogStability => 'Stabilitet';

  @override
  String get changelogPlatform => 'Plattform';

  @override
  String get changelogRelease => 'Release';

  @override
  String get changelogDateAug24 => '24 augusti 2026';

  @override
  String get changelogVersion101618WebPlaces =>
      'Adress-autokomplettering på webben använder nu Google Maps JavaScript API med kompatibilitetsfallback.';

  @override
  String get changelogVersion101618AddressConfig =>
      'Google Places-konfiguration är centraliserad via byggmiljön.';

  @override
  String get changelogVersion101618ReleaseGuard =>
      'Android release-byggen blockerar nu saknad eller felaktig Places-konfiguration.';

  @override
  String get changelogVersion101618Release =>
      'Släppt TaybGo Driver version 1.0.16+18.';

  @override
  String get changelogVersion101517Authentication =>
      'Inloggning följer nu backend-policy och använder automatiskt lösenord eller OTP.';

  @override
  String get changelogVersion101517Password =>
      'Säker lösenordsinloggning tillagd för förarkonton med fortsatt OTP-stöd.';

  @override
  String get changelogVersion101517Updates =>
      'Skärm för obligatorisk uppdatering tillagd för föråldrade appversioner.';

  @override
  String get changelogVersion101517Legal =>
      'Länkar till villkor och integritet hämtas nu från publik konfiguration.';

  @override
  String get changelogVersion101517Reliability =>
      'Förbättrad felhantering, start-timeouter, valideringsfeedback och layout för små skärmar.';

  @override
  String get changelogVersion101517Release =>
      'Släppt TaybGo Driver version 1.0.15+17.';

  @override
  String get changelogDateAug20 => '20 augusti 2026';

  @override
  String get changelogVersion101416ApplicationFlow =>
      'Föraransökan omarbetad i fem tydliga steg med direkt validering.';

  @override
  String get changelogVersion101416Address =>
      'Obligatorisk Google Places-adresssökning med fullständiga adressuppgifter och koordinater.';

  @override
  String get changelogVersion101416ProfileAddress =>
      'Redigera profil visar sparad adress kompakt med genväg till Google Places-redigeraren.';

  @override
  String get changelogVersion101416Vehicle =>
      'Fullständiga fordonsuppgifter och årsmodellväljare från 1960 tillagd.';

  @override
  String get changelogVersion101416Documents =>
      'Förbättrad visning av nödvändiga dokument, uppladdningar och felmeddelanden.';

  @override
  String get changelogVersion101416DriverFee =>
      'Inkommande beställningar visar nu förarens ersättning och ev. kontantbelopp att inkassera.';

  @override
  String get changelogVersion101416OrderTypes =>
      'Anpassade vyer för Mat, Frakt och Taxi med paket-, fordons- och instruktionsinfo.';

  @override
  String get changelogVersion101416History =>
      'Filter för Mat, Frakt och Taxi tillagda i orderhistoriken.';

  @override
  String get changelogVersion101416Earnings =>
      'Hem- och intäktsöversikter kopplade till riktiga intäktsdata med datum- och typfilter.';

  @override
  String get changelogVersion101416Reliability =>
      'Förbättrad uppdatering av aktiva beställningar och API-statushantering.';

  @override
  String get changelogVersion101416Release =>
      'Släppt förarapp version 1.0.14+16.';

  @override
  String get changelogDateAug9 => '9 augusti 2026';

  @override
  String get changelogDateAug11 => '11 augusti 2026';

  @override
  String get changelogVersion1013Address =>
      'Valfria, strukturerade föraradresser med koordinater och fullständiga adressuppgifter har lagts till vid registrering och profilredigering.';

  @override
  String get changelogVersion1013Status =>
      'Uppdateringar som bara gäller adressen använder nu partiella PATCH-begäranden och behåller en godkänd förares status.';

  @override
  String get changelogVersion1013Release =>
      'Förarappen version 1.0.13+15 har släppts.';

  @override
  String get changelogDateMay31 => '31 maj 2026';

  @override
  String get changelogDateMay24 => '24 maj 2026';

  @override
  String get changelogDateMay13 => '13 maj 2026';

  @override
  String get changelogDateMay11 => '11 maj 2026';

  @override
  String get changelogCurrentTaxi =>
      'Val av taxitjänsten begränsades till bilförare, och cykelförare kan inte längre aktivera den vid registrering eller profilredigering.';

  @override
  String get changelogVersion1113Upload =>
      'Minskade minnesanvändningen vid web uppladdningar så att dokumentuppladdningar blir mer tillförlitliga på mindre kraftfulla enheter.';

  @override
  String get changelogCurrentChangelog =>
      'En lokaliserad, utfällbar ändringslogg lades till i Profil med versionshistorik, buildnummer, datum och versionsanteckningar.';

  @override
  String get changelogVersion1113Version =>
      'Appens version och lanseringsdatum visas nu på inloggningsskärmen och webbens startskärm.';

  @override
  String get changelogCurrentRelease =>
      'Appen uppdaterades till version 1.0.12+14 med de senaste förbättringarna i förarappen.';

  @override
  String get changelogVersion1113Release =>
      'Play Store-versionen uppdaterades till 1.0.11+13 (versionskod 13).';

  @override
  String get changelogVersion1112Release =>
      'Förarappen släpptes i version 1.0.11+12 och dess versionsmetadata registrerades.';

  @override
  String get changelogVersion1011Documents =>
      'Validering av obligatoriska dokument för bilförare lades till.';

  @override
  String get changelogVersion1011Uploads =>
      'Obligatoriska dokument markeras tydligare och hanteringen av uppladdningsstatus förbättrades.';

  @override
  String get changelogVersion1011Feedback =>
      'Validering och felmeddelanden vid sparande av profiländringar förbättrades.';

  @override
  String get changelogVersion1011Release =>
      'Förarappen släpptes i version 1.0.10+11.';

  @override
  String get changelogVersion0910Crashlytics =>
      'Crashlytics-rapportering för allvarliga fel i releaseversioner lades till.';

  @override
  String get changelogVersion0910Notifications =>
      'Notifieringarnas livscykel, dubbletthantering och hanteringen av ordernotiser förbättrades.';

  @override
  String get changelogVersion0910Platform =>
      'Releasekonfigurationen för Android, iOS, macOS och webben uppdaterades med utvecklings- och produktionsflavors.';

  @override
  String get changelogVersion0910Release =>
      'Förarappen släpptes i version 1.0.9+10.';

  @override
  String get notificationsAllRead => 'Allt läst';

  @override
  String notificationsNewCount(String count) {
    return '$count nya';
  }

  @override
  String notificationsUnreadCount(int count) {
    return '$count olästa aviseringar';
  }

  @override
  String get enterYourEmail => 'Ange din e-postadress';

  @override
  String get pleaseEnterYourEmail => 'Vänligen ange din e-postadress';

  @override
  String get pleaseEnterValidEmail => 'Vänligen ange en giltig e-postadress';

  @override
  String get emailRequiredTitle => 'Lägg till din e-postadress';

  @override
  String get emailRequiredMessage =>
      'En giltig e-postadress krävs nu för alla TaybGo-förare. Lägg till din e-post för att fortsätta.';

  @override
  String get saveEmail => 'Spara e-post';

  @override
  String get cashToCollect => 'Kontant att inkassera';

  @override
  String cashToCollectAmount(String amount) {
    return 'Kontant att inkassera: $amount';
  }

  @override
  String get paidViaGiftCard => 'Betald med presentkort';

  @override
  String get paidInFullViaWallet => 'Betald via presentkortsplånbok';

  @override
  String get ordersWillAppearHere => 'Dina beställningar visas här';

  @override
  String get improveLiveLocationTitle => 'Förbättra live-plats';

  @override
  String improveLiveLocationMessage(String permission) {
    return 'Du är online nu. För mest pålitlig matchning och spårning bör du ställa in platsåtkomst till \"$permission\".';
  }

  @override
  String get locationPermissionAlways => 'Alltid';

  @override
  String get locationPermissionAllowAllTime => 'Tillåt alltid';

  @override
  String get improveLiveLocationStepsIos =>
      'Öppna Inställningar, välj Plats och välj sedan Alltid.';

  @override
  String get improveLiveLocationStepsAndroid =>
      'Öppna Appinställningar, välj Behörigheter > Plats och välj Tillåt alltid.';

  @override
  String get later => 'Senare';

  @override
  String get openSettings => 'Öppna inställningar';

  @override
  String get pendingApprovalWhatHappensNext => 'Vad som händer härnäst';

  @override
  String get pendingApprovalStepReview => 'Vi granskar din ansökan';

  @override
  String get pendingApprovalStepNotified =>
      'Du får en avisering när den godkänns';

  @override
  String get pendingApprovalStepStartEarning =>
      'Börja tjäna pengar på leveranser';

  @override
  String get selectLanguage => 'Välj språk';

  @override
  String get orderIdCopied => 'Order-ID kopierat';

  @override
  String get adminSupport => 'Admin-support';

  @override
  String get navTurnLeft => 'Sväng vänster';

  @override
  String get navTurnRight => 'Sväng höger';

  @override
  String get navSlightLeft => 'Håll svagt vänster';

  @override
  String get navSlightRight => 'Håll svagt höger';

  @override
  String navTurnDirection(String direction) {
    return 'Sväng $direction';
  }

  @override
  String get navContinueStraight => 'Fortsätt rakt fram';

  @override
  String get navEnterRoundabout => 'Kör in i rondellen';

  @override
  String get navArriveAtDestination => 'Framme vid destinationen';

  @override
  String get navHeadTowards => 'Åk mot';

  @override
  String get navContinue => 'Fortsätt';

  @override
  String navOntoRoad(String instruction, String roadName) {
    return '$instruction in på $roadName';
  }

  @override
  String get navHeadTowardsDestination => 'Åk mot destinationen';

  @override
  String get couldNotGetLocation => 'Kunde inte hämta plats';

  @override
  String get navDemoInstruction => 'Sväng höger in på Main Street';

  @override
  String get generalMarket => 'Dagligvarubutik';

  @override
  String get orderUpdatedByStoreTitle => 'Beställning uppdaterad av butik';

  @override
  String orderUpdatedByStoreCashNotice(String amount) {
    return 'Denna beställning uppdaterades av butiken före upphämtning. Inkassera $amount från kunden.';
  }

  @override
  String get newOfferAvailableBanner => 'Nytt leveranserbjudande tillgängligt';

  @override
  String get viewOffer => 'Visa';

  @override
  String get changelogDateDec2 => '2 december 2026';

  @override
  String get changelogDateOct17 => '17 oktober 2026';

  @override
  String get changelogDateOct14 => '14 oktober 2026';

  @override
  String get changelogVersion101923EmailGate =>
      'Giltig e-postadress krävs vid ansökan och profilredigering, skyddad av en blockerande e-postkontroll på flikar och fristående rutter.';

  @override
  String get changelogVersion101923SplitAndMarket =>
      'Lade till dagligvarubutiksmärken, kontantbelopp att inkassera efter plånbok/presentkort, aviseringar om säljarprisändring, bekräftade leveransåtgärder och synkroniserad avgift + dricksintjäning.';

  @override
  String get changelogVersion101923Notifications =>
      'Lade till direktuppdatering av aviseringar och trycknavigering för ordrar, utkörningserbjudanden, förarverifiering och supportärenden.';

  @override
  String get changelogVersion101923NavigationUx =>
      'Lade till säker tillbakagång, manöverbaserade lokaliserade svänginstruktioner, responsiv supportåtkomst i väntan på godkännande och RTL-säkra marginaler.';

  @override
  String get changelogVersion101923Translations =>
      'Uppnådde 100 % översättningsparitet på alla 11 språk som stöds i förarappen.';

  @override
  String get changelogVersion101923Release =>
      'Släppt TaybGo Driver version 1.0.19+23.';

  @override
  String get changelogVersion101822Euros =>
      'Visade euro enhetligt på startsidan, orderrader, leveransavgifter, dricks, intjäningssammanfattningar och profiltotaler.';

  @override
  String get changelogVersion101822Release =>
      'Släppt TaybGo Driver version 1.0.18+22.';

  @override
  String get changelogVersion101721Inbox =>
      'Lade till direktbricka för olästa aviseringar, beständig lässtatussynk, enhetlig utloggningsrensning och ljudinställningar.';

  @override
  String get changelogVersion101721Release =>
      'Släppt TaybGo Driver version 1.0.17+21.';

  @override
  String legalConsentLabel(String terms, String privacy) {
    return 'Jag godkänner $terms och $privacy.';
  }

  @override
  String get legalConsentRequired =>
      'Godkänn användarvillkoren och integritetspolicyn för att fortsätta.';
}
