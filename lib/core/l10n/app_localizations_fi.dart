// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Finnish (`fi`).
class AppLocalizationsFi extends AppLocalizations {
  AppLocalizationsFi([String locale = 'fi']) : super(locale);

  @override
  String get appName => 'TaybGo Kuljettaja';

  @override
  String get welcome => 'Tervetuloa';

  @override
  String get getStarted => 'Aloita';

  @override
  String get next => 'Seuraava';

  @override
  String get skip => 'Ohita';

  @override
  String get done => 'Valmis';

  @override
  String get cancel => 'Peruuta';

  @override
  String get confirm => 'Vahvista';

  @override
  String get save => 'Tallenna';

  @override
  String get edit => 'Muokkaa';

  @override
  String get delete => 'Poista';

  @override
  String get retry => 'Yritä uudelleen';

  @override
  String get loading => 'Ladataan...';

  @override
  String get error => 'Virhe';

  @override
  String get success => 'Onnistui';

  @override
  String get seeAll => 'Näytä kaikki';

  @override
  String get or => 'TAI';

  @override
  String get onboardingTitle1 => 'Aloita ansaitseminen tänään';

  @override
  String get onboardingDesc1 =>
      'Liity tuhansien kuljettajien joukkoon, jotka ansaitsevat omaan tahtiinsa';

  @override
  String get onboardingTitle2 => 'Hyväksy tilauksia helposti';

  @override
  String get onboardingDesc2 =>
      'Saat ilmoituksen uusista tilauksista ja hyväksy yhdellä napautuksella';

  @override
  String get onboardingTitle3 => 'Navigoi & Toimita';

  @override
  String get onboardingDesc3 =>
      'Sisäänrakennettu navigointi auttaa sinua saavuttamaan kohteet nopeammin';

  @override
  String get phoneNumber => 'Puhelinnumero';

  @override
  String get enterPhoneNumber => 'Syötä puhelinnumerosi';

  @override
  String get phoneHint => '+358 40 123 4567';

  @override
  String get sendOtp => 'Lähetä koodi';

  @override
  String get verifyOtp => 'Vahvista koodi';

  @override
  String get enterOtp => 'Syötä lähettämämme koodi';

  @override
  String get resendOtp => 'Lähetä koodi uudelleen';

  @override
  String resendOtpIn(int seconds) {
    return 'Lähetä koodi uudelleen ${seconds}s kuluttua';
  }

  @override
  String get invalidOtp => 'Virheellinen vahvistuskoodi';

  @override
  String get invalidCredentials => 'Virheellinen puhelinnumero tai salasana.';

  @override
  String get otpSent => 'Vahvistuskoodi lähetetty';

  @override
  String get errorsAuthPhoneAlreadyRegistered =>
      'Tämä numero on jo rekisteröity.';

  @override
  String get email => 'Sähköposti';

  @override
  String get enterEmail => 'Syötä sähköpostisi';

  @override
  String get signUpWithApple => 'Rekisteröidy Applella';

  @override
  String get signUpWithGoogle => 'Rekisteröidy Googlella';

  @override
  String get forgotPassword => 'Unohtunut salasana';

  @override
  String get password => 'Salasana';

  @override
  String get enterPassword => 'Syötä salasanasi';

  @override
  String get signIn => 'Kirjaudu sisään';

  @override
  String get passwordRequiredForDriver =>
      'Salasanakirjautuminen vaaditaan kuljettajatileillä.';

  @override
  String get checkingSignInMethod => 'Tarkistetaan kirjautumistapaa…';

  @override
  String get configFallback =>
      'Kirjautumisasetuksia ei voitu päivittää. Käytetään salasanakirjautumista.';

  @override
  String get updateRequiredTitle => 'Päivitys vaaditaan';

  @override
  String get updateRequiredMessage =>
      'Asenna TaybGo Driverin uusin versio jatkaaksesi.';

  @override
  String latestVersionLabel(String version) {
    return 'Uusin versio: $version';
  }

  @override
  String get updateNow => 'Päivitä nyt';

  @override
  String get checkAgain => 'Tarkista uudelleen';

  @override
  String get invalidUpdateUrl =>
      'Päivityslinkki ei ole käytettävissä. Yritä uudelleen.';

  @override
  String get couldNotOpenLink => 'Linkkiä ei voitu avata.';

  @override
  String get driverApplication => 'Kuljettajahakemus';

  @override
  String get personalInfo => 'Henkilötiedot';

  @override
  String get vehicleInfo => 'Ajoneuvotiedot';

  @override
  String get documents => 'Asiakirjat';

  @override
  String get otherDocuments => 'Muut asiakirjat';

  @override
  String get reviewSubmit => 'Tarkista & Lähetä';

  @override
  String get fullName => 'Koko nimi';

  @override
  String get age => 'Syntymäaika';

  @override
  String get dateOfBirth => 'Syntymäaika';

  @override
  String get address => 'Osoite';

  @override
  String get addressStepTitle => 'Tallennettu osoite';

  @override
  String get addressStepSubtitle =>
      'Hae kotiosoitettasi ja valitse oikea tulos Google-ehdotuksista.';

  @override
  String get addressOptionalSubtitle =>
      'Pakollinen — valitse osoite Googlen kautta, jotta voimme vahvistaa toiminta-alueesi.';

  @override
  String get addressRequired => 'Hae ja valitse osoitteesi.';

  @override
  String get searchForAddress => 'Hae osoitettasi';

  @override
  String get searchAddressHint =>
      'Aloita kirjoittamalla katu, rakennus tai paikka';

  @override
  String get addressSelected => 'Osoite valittu';

  @override
  String get addressDetails => 'Osoitetiedot';

  @override
  String get addressSearchUnavailable =>
      'Osoitehakua ei ole määritetty tälle versiolle.';

  @override
  String get addressSearchError =>
      'Osoitetuloksia ei voitu ladata. Tarkista yhteys ja yritä uudelleen.';

  @override
  String get noAddressResults =>
      'Vastaavia osoitteita ei löytynyt. Kokeile lisätä kaupunki tai postinumero.';

  @override
  String get selectAddressSuggestion => 'Valitse osoite Googlen ehdotuksista.';

  @override
  String get addressCoordinatesMissing =>
      'Tästä tuloksesta puuttuvat sijaintitiedot. Valitse toinen osoite.';

  @override
  String get clearAddress => 'Tyhjennä osoite';

  @override
  String get addressLabel => 'Osoitteen nimi';

  @override
  String get addressLabelHint => 'esim. Koti';

  @override
  String get fullAddress => 'Koko osoite';

  @override
  String get fullAddressHint => 'esim. Mannerheimintie 12, Helsinki';

  @override
  String get latitude => 'Leveysaste';

  @override
  String get latitudeHint => 'esim. 60.169900';

  @override
  String get longitude => 'Pituusaste';

  @override
  String get longitudeHint => 'esim. 24.938400';

  @override
  String get useCurrentLocation => 'Käytä nykyistä sijaintia';

  @override
  String get streetName => 'Kadunnimi';

  @override
  String get streetNameHint => 'esim. Mannerheimintie';

  @override
  String get houseNumber => 'Talon numero';

  @override
  String get houseNumberHint => 'esim. 12';

  @override
  String get city => 'Kaupunki';

  @override
  String get cityHint => 'esim. Helsinki';

  @override
  String get postalCode => 'Postinumero';

  @override
  String get postalCodeHint => 'esim. 00100';

  @override
  String get country => 'Maa';

  @override
  String get countryHint => 'esim. FI';

  @override
  String get addressRequiredFields =>
      'Nimi, leveysaste, pituusaste ja koko osoite vaaditaan yhdessä.';

  @override
  String get invalidLatitude =>
      'Anna kelvollinen leveysaste väliltä -90 ja 90.';

  @override
  String get invalidLongitude =>
      'Anna kelvollinen pituusaste väliltä -180 ja 180.';

  @override
  String get locationFetchFailed => 'Nykyistä sijaintiasi ei voitu määrittää.';

  @override
  String get vehicleType => 'Ajoneuvotyyppi';

  @override
  String get selectVehicleType => 'Valitse ajoneuvotyyppi';

  @override
  String get car => 'Auto';

  @override
  String get van => 'Pakettiauto';

  @override
  String get motorcycle => 'Moottoripyörä';

  @override
  String get bicycle => 'Polkupyörä';

  @override
  String get scooter => 'Skootteri';

  @override
  String get licensePlate => 'Rekisterinumero';

  @override
  String get vehicleModel => 'Ajoneuvomalli';

  @override
  String get vehicleYear => 'Ajoneuvon vuosimalli';

  @override
  String get vehicleColor => 'Ajoneuvon väri';

  @override
  String get serviceType => 'Palvelutyyppi';

  @override
  String get selectServiceType => 'Mitä palveluja tarjoat?';

  @override
  String get foodDelivery => 'Ruokatoimitus';

  @override
  String get shipping => 'Kuljetus';

  @override
  String get taxi => 'Taksi';

  @override
  String get foodOrder => 'Ruokatilaus';

  @override
  String get shippingOrder => 'Lähetystilaus';

  @override
  String get taxiRide => 'Taksimatka';

  @override
  String get allOrders => 'Kaikki';

  @override
  String get uploadDocuments => 'Lataa asiakirjat';

  @override
  String get driversLicense => 'Ajokortti';

  @override
  String get nationalId => 'Henkilökortti';

  @override
  String get healthInsuranceDocument => 'Sairausvakuutustodistus';

  @override
  String get addressDocument => 'Osoitetodistus';

  @override
  String get bankDocument => 'Pankkitodistus';

  @override
  String get vehicleRegistration => 'Rekisteröintitodistus';

  @override
  String get insurance => 'Vakuutus';

  @override
  String get profilePhoto => 'Profiilikuva';

  @override
  String get uploadPhoto => 'Lataa kuva';

  @override
  String get takePhoto => 'Ota kuva';

  @override
  String get chooseFromGallery => 'Valitse galleriasta';

  @override
  String get submitApplication => 'Lähetä hakemus';

  @override
  String get applicationSubmitted => 'Hakemus lähetetty';

  @override
  String get applicationPending => 'Hakemuksesi on tarkistettavana';

  @override
  String get applicationApproved => 'Hakemus hyväksytty';

  @override
  String get applicationRejected => 'Hakemus hylätty';

  @override
  String get pendingApprovalMessage =>
      'Tarkistamme asiakirjojasi. Tämä kestää yleensä 24-48 tuntia.';

  @override
  String get vehicleChangeWarningTitle =>
      'Ajoneuvon muutokset vaativat hyväksynnän';

  @override
  String get vehicleChangeWarningMessage =>
      'Ajoneuvotietojen muuttaminen asettaa tilisi tauolle, kunnes hallinto tarkistaa ja hyväksyy päivityksen.';

  @override
  String get vehicleChangeWarningNote =>
      'Et voi siirtyä online-tilaan etkä vastaanottaa uusia tilauksia tarkistuksen aikana.';

  @override
  String get vehicleChangeWarningConfirm => 'Vahvista ja tallenna';

  @override
  String get home => 'Koti';

  @override
  String get orders => 'Tilaukset';

  @override
  String get recentOrders => 'Viimeaikaiset tilaukset';

  @override
  String get earnings => 'Ansiot';

  @override
  String get profile => 'Profiili';

  @override
  String get search => 'Haku';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get goOnline => 'Mene verkkoon';

  @override
  String get goOffline => 'Mene offline-tilaan';

  @override
  String get tapToGoOnline => 'Napauta mennäksesi verkkoon';

  @override
  String get tapToGoOffline => 'Napauta mennäksesi offline-tilaan';

  @override
  String get youAreOnline =>
      'Olet verkossa ja valmis vastaanottamaan tilauksia';

  @override
  String get youAreOffline =>
      'Olet offline-tilassa. Mene verkkoon vastaanottaaksesi tilauksia';

  @override
  String get newOrder => 'Uusi tilaus';

  @override
  String get newOrderTitle => 'Uusi tilaus!';

  @override
  String get newOrderSubtitle => 'Hyväksy ennen ajan loppumista';

  @override
  String get orderDetails => 'Tilauksen tiedot';

  @override
  String get navigate => 'Navigoi';

  @override
  String get details => 'Tiedot';

  @override
  String get acceptOrder => 'Hyväksy tilaus';

  @override
  String get rejectOrder => 'Hylkää tilaus';

  @override
  String get accept => 'Hyväksy';

  @override
  String get reject => 'Hylkää';

  @override
  String acceptIn(int seconds) {
    return 'Hyväksy ${seconds}s kuluttua';
  }

  @override
  String get orderAccepted => 'Tilaus hyväksytty';

  @override
  String get items => 'tuotetta';

  @override
  String get time => 'Aika';

  @override
  String get orderRejected => 'Tilaus hylätty';

  @override
  String get orderCompleted => 'Tilaus valmis';

  @override
  String get orderCancelled => 'Tilaus peruutettu';

  @override
  String get pending => 'Odottaa';

  @override
  String get searchingForDriver => 'Etsitään kuljettajaa';

  @override
  String get driverNotificationSent => 'Kuljettajan ilmoitus lähetetty';

  @override
  String get rejected => 'Hylätty';

  @override
  String get cancelled => 'Peruutettu';

  @override
  String get delivered => 'Toimitettu';

  @override
  String get expired => 'Vanhentunut';

  @override
  String get restaurantDelivered => 'Ravintola toimitti';

  @override
  String get pickup => 'Nouto';

  @override
  String get dropoff => 'Toimitus';

  @override
  String get pickupLocation => 'Noutopaikka';

  @override
  String get dropoffLocation => 'Toimituspaikka';

  @override
  String get route => 'Reitti';

  @override
  String get inProgress => 'Käynnissä';

  @override
  String get headingToPickup => 'Matkalla noutopaikkaan';

  @override
  String get headingToDropoff => 'Matkalla toimituspaikkaan';

  @override
  String get atPickupLocation => 'Noutopaikalla';

  @override
  String get atDropoffLocation => 'Toimituspaikalla';

  @override
  String get orderId => 'Tilaus-ID';

  @override
  String get customer => 'Asiakas';

  @override
  String get itemsOrdered => 'Tuotteet';

  @override
  String get callCustomer => 'Soita asiakkaalle';

  @override
  String get distance => 'Etäisyys';

  @override
  String get estimatedTime => 'Arvioitu aika';

  @override
  String get yourDistanceTo => 'Etäisyytesi kohteeseen';

  @override
  String get km => 'km';

  @override
  String get min => 'min';

  @override
  String get startNavigation => 'Aloita navigointi';

  @override
  String get arrivedAtPickup => 'Saavuit noutopaikkaan';

  @override
  String get startDelivery => 'Aloita toimitus';

  @override
  String get arrivedAtDropoff => 'Saavuit toimituspaikkaan';

  @override
  String get completeOrder => 'Suorita tilaus loppuun';

  @override
  String get markAsDelivered => 'Merkitse toimitetuksi';

  @override
  String get acceptOrderConfirmation =>
      'Haluatko varmasti hyväksyä tämän tilauksen?';

  @override
  String get rejectOrderConfirmation =>
      'Haluatko varmasti hylätä tämän tilauksen?';

  @override
  String get startDeliveryConfirmation =>
      'Vahvista, että olet noutanut tilauksen ja aloitat toimituksen?';

  @override
  String get arrivedAtDropoffConfirmation =>
      'Vahvista, että olet saapunut toimituspaikkaan?';

  @override
  String get completeOrderConfirmation =>
      'Vahvista, että olet suorittanut tämän toimituksen?';

  @override
  String get updatingStatus => 'Päivitetään tilaa...';

  @override
  String get tip => 'Tippi';

  @override
  String get earnings_label => 'Ansiot';

  @override
  String get deliveryFee => 'Toimitusmaksu';

  @override
  String get driverDeliveryFee => 'Kuljettajan toimitusmaksu';

  @override
  String get requiredVehicle => 'Vaadittu ajoneuvo';

  @override
  String get packageDetails => 'Paketin tiedot';

  @override
  String get packageSize => 'Koko';

  @override
  String get packageWeight => 'Paino';

  @override
  String get packageContents => 'Sisältö';

  @override
  String get rideDetails => 'Kyydin tiedot';

  @override
  String get deliveryInstructions => 'Ohjeet';

  @override
  String get typeDetailsUnavailable =>
      'Lisätiedot näkyvät, kun välitys toimittaa ne.';

  @override
  String get headToPassenger => 'Aja matkustajan luo';

  @override
  String get passengerDroppedOff => 'Matkustaja jätetty';

  @override
  String get completeRide => 'Viimeistele matka';

  @override
  String get acceptRide => 'Hyväksy kyyti';

  @override
  String get acceptShippingOrder => 'Hyväksy lähetys';

  @override
  String get total => 'Yhteensä';

  @override
  String get currentOrders => 'Nykyiset tilaukset';

  @override
  String get orderHistory => 'Tilaushistoria';

  @override
  String get noOrdersYet => 'Ei tilauksia vielä';

  @override
  String get noActiveOrders => 'Ei aktiivisia tilauksia';

  @override
  String get waitingForOrders => 'Odotetaan uusia tilauksia...';

  @override
  String get totalOrders => 'Tilaukset yhteensä';

  @override
  String get totalEarnings => 'Ansiot yhteensä';

  @override
  String get avgTripTime => 'Keskim. matka-aika';

  @override
  String get completionRate => 'Suoritusaste';

  @override
  String get rating => 'Arvosana';

  @override
  String get todayEarnings => 'Tämän päivän ansiot';

  @override
  String get weeklyEarnings => 'Viikkoansiot';

  @override
  String get monthlyEarnings => 'Kuukausiansiot';

  @override
  String get lastMonthEarnings => 'Edellisen kuukauden ansiot';

  @override
  String get viewPayslips => 'Näytä palkkakuitit';

  @override
  String get payslipsSentEmail => 'Palkkakuitit lähetetään sähköpostiisi';

  @override
  String get settings => 'Asetukset';

  @override
  String get language => 'Kieli';

  @override
  String get english => 'Englanti';

  @override
  String get german => 'Saksa';

  @override
  String get french => 'Ranska';

  @override
  String get arabic => 'Arabia';

  @override
  String get luxembourgish => 'Luxemburg';

  @override
  String get italian => 'Italia';

  @override
  String get dutch => 'Hollanti';

  @override
  String get swedish => 'Ruotsi';

  @override
  String get norwegian => 'Norja';

  @override
  String get danish => 'Tanska';

  @override
  String get finnish => 'Suomi';

  @override
  String get theme => 'Teema';

  @override
  String get lightMode => 'Vaalea tila';

  @override
  String get darkMode => 'Tumma tila';

  @override
  String get systemDefault => 'Järjestelmän oletus';

  @override
  String get notifications => 'Ilmoitukset';

  @override
  String get orderNotifications => 'Tilausilmoitukset';

  @override
  String get promotionalNotifications => 'Kampanjailmoitukset';

  @override
  String get soundEnabled => 'Ääni käytössä';

  @override
  String get vibrationEnabled => 'Värinä käytössä';

  @override
  String get notificationSoundRepeats => 'Ilmoitus??nen toistot';

  @override
  String notificationSoundRepeatsEnabledDesc(int count) {
    return 'Toista merkki??ni $count kertaa jokaiselle ilmoitukselle.';
  }

  @override
  String get notificationSoundRepeatsDisabledDesc =>
      'Ota ??ni ensin k?ytt??n valitaksesi, montako kertaa merkki??ni toistetaan.';

  @override
  String get notificationSoundRepeatsPickerDesc =>
      'Valitse, montako kertaa merkki??ni toistetaan jokaiselle ilmoitukselle.';

  @override
  String get notificationRepeatTime => '1 kerran';

  @override
  String notificationRepeatTimes(int count) {
    return '$count kertaa';
  }

  @override
  String get noNotifications => 'Ei ilmoituksia vielä';

  @override
  String get noNotificationsDesc => 'Ilmoituksesi näkyvät täällä';

  @override
  String get today => 'Tänään';

  @override
  String get yesterday => 'Eilen';

  @override
  String get earlier => 'Aiemmin';

  @override
  String get markAllRead => 'Merkitse kaikki luetuiksi';

  @override
  String get clearAll => 'Tyhjennä kaikki';

  @override
  String get newOrderReceived => 'Uusi tilaus vastaanotettu';

  @override
  String get orderAcceptedNotif => 'Tilaus hyväksytty onnistuneesti';

  @override
  String get orderDeliveredNotif => 'Tilaus toimitettu onnistuneesti';

  @override
  String get earningsReceived => 'Ansiot vastaanotettu';

  @override
  String get weeklyReportReady => 'Viikkoraportti on valmis';

  @override
  String get accountUpdated => 'Tili päivitetty';

  @override
  String get account => 'Tili';

  @override
  String get editProfile => 'Muokkaa profiilia';

  @override
  String get currentAddress => 'Nykyinen osoite';

  @override
  String get editAddress => 'Muokkaa osoitetta';

  @override
  String get saveAddress => 'Tallenna osoite';

  @override
  String get noAddressAdded => 'Osoitetta ei ole vielä lisätty';

  @override
  String get addressUpdatedSuccessfully => 'Osoite päivitetty onnistuneesti';

  @override
  String get failedToUpdateAddress => 'Osoitteen päivitys epäonnistui';

  @override
  String get changePassword => 'Vaihda salasana';

  @override
  String get privacyPolicy => 'Tietosuojakäytäntö';

  @override
  String get termsOfService => 'Käyttöehdot';

  @override
  String get helpSupport => 'Ohje ja tuki';

  @override
  String get contactUs => 'Ota yhteyttä';

  @override
  String get logout => 'Kirjaudu ulos';

  @override
  String get logoutConfirm => 'Haluatko varmasti kirjautua ulos?';

  @override
  String get deleteAccount => 'Poista tili';

  @override
  String get deleteAccountConfirm =>
      'Haluatko varmasti poistaa tilisi? Tätä toimintoa ei voi peruuttaa.';

  @override
  String get networkError => 'Verkkovirhe. Tarkista yhteytesi.';

  @override
  String get somethingWentWrong => 'Jokin meni pieleen. Yritä uudelleen.';

  @override
  String get sessionExpired => 'Istunto vanhentunut. Kirjaudu uudelleen.';

  @override
  String get locationPermissionDenied => 'Sijaintilupa evätty';

  @override
  String get enableLocationServices =>
      'Ota sijaintipalvelut käyttöön jatkaaksesi';

  @override
  String version(String version) {
    return 'Versio $version';
  }

  @override
  String get goodMorning => 'Hyvää huomenta';

  @override
  String get goodAfternoon => 'Hyvää iltapäivää';

  @override
  String get goodEvening => 'Hyvää iltaa';

  @override
  String get locationRequired => 'Sijainti vaaditaan';

  @override
  String get enableLocationAccess =>
      'Ota sijainnin käyttöoikeus käyttöön vastaanottaaksesi tilauksia.';

  @override
  String get enable => 'Ota käyttöön';

  @override
  String get pleaseEnableLocationInSettings =>
      'Ota sijainti käyttöön asetuksissa.';

  @override
  String get backgroundLocationTitle => 'Salli sijainti taustalla';

  @override
  String get backgroundLocationMessage =>
      'Jotta TaybGo voi lähettää sijaintisi myös taustalla, avaa asetukset ja valitse ”Salli aina”.';

  @override
  String get gpsDisabled => 'GPS pois käytöstä';

  @override
  String get pleaseEnableGps => 'Ota GPS käyttöön vastaanottaaksesi tilauksia.';

  @override
  String get failedToUpdateStatus => 'Tilan päivitys epäonnistui';

  @override
  String get ok => 'OK';

  @override
  String get accountUnderReview => 'Tili tarkistettavana';

  @override
  String get accountBeingVerified =>
      'Tiliäsi tarkistetaan. Saat ilmoituksen kun se on hyväksytty.';

  @override
  String get receivingOrders => 'Vastaanotetaan tilauksia';

  @override
  String get goOnlineToStart => 'Mene verkkoon aloittaaksesi';

  @override
  String get noRecentOrders => 'Ei viimeaikaisia tilauksia';

  @override
  String get headToPickup => 'Suuntaa noutoon';

  @override
  String get onTheWay => 'Matkalla';

  @override
  String get atDelivery => 'Toimituspaikalla';

  @override
  String get continueText => 'Jatka';

  @override
  String get week => 'Viikko';

  @override
  String get month => 'Kuukausi';

  @override
  String get avgPerOrder => 'Keskim./Tilaus';

  @override
  String get allTime => 'Yhteensä';

  @override
  String get noEarningsData => 'Ei ansiotietoja';

  @override
  String get completeOrdersToSeeEarnings =>
      'Suorita tilauksia nähdäksesi ansiosi';

  @override
  String get verified => 'Vahvistettu';

  @override
  String get approved => 'Hyväksytty';

  @override
  String joinedOn(Object date) {
    return 'Liittynyt $date';
  }

  @override
  String get driver => 'Kuljettaja';

  @override
  String get knowledgeBase => 'Tietopankki';

  @override
  String get searchForHelp => 'Hae apua...';

  @override
  String get noArticlesFound => 'Artikkeleita ei löytynyt';

  @override
  String get tryDifferentSearch => 'Kokeile toista hakusanaa';

  @override
  String get noCategoriesAvailable => 'Ei kategorioita saatavilla';

  @override
  String articlesCount(int count) {
    return '$count artikkelia';
  }

  @override
  String get articleNotFound => 'Artikkelia ei löytynyt';

  @override
  String get wasArticleHelpful => 'Oliko tämä artikkeli hyödyllinen?';

  @override
  String get thankYouFeedback => 'Kiitos palautteestasi!';

  @override
  String get willImproveArticle =>
      'Työskentelemme tämän artikkelin parantamiseksi.';

  @override
  String get relatedArticles => 'Aiheeseen liittyvät artikkelit';

  @override
  String get kbTip => 'Vinkki';

  @override
  String get kbWarning => 'Varoitus';

  @override
  String get yes => 'Kyllä';

  @override
  String get no => 'Ei';

  @override
  String get article => 'Artikkeli';

  @override
  String get browseKnowledgeBase => 'Selaa tietopankkia';

  @override
  String sectionsCount(int count) {
    return '$count osiota';
  }

  @override
  String minRead(int count) {
    return '$count min lukuaika';
  }

  @override
  String get tourAccountUnderReviewTitle => 'Tili tarkistettavana';

  @override
  String get tourAccountUnderReviewDesc =>
      'Tiliäsi tarkistetaan. Voit tutustua sovellukseen odottaessasi hyväksyntää.';

  @override
  String get tourGoOnlineTitle => 'Mene verkkoon vastaanottaaksesi tilauksia';

  @override
  String get tourGoOnlineDesc =>
      'Kytke tämä kytkin päälle, kun olet valmis hyväksymään toimituksia. Voit mennä offline-tilaan milloin tahansa.';

  @override
  String get tourDailyStatsTitle => 'Päivittäiset tilastosi';

  @override
  String get tourDailyStatsDesc =>
      'Seuraa tilauksiasi, ansioitasi ja arvosanaasi täällä. Tilastot päivittyvät reaaliajassa.';

  @override
  String get tourNewOrderTitle => 'Uusi tilaus vastaanotettu!';

  @override
  String get tourNewOrderDesc =>
      'Näin uudet tilaukset näkyvät. Tarkista nouto, toimitus, etäisyys ja maksu.';

  @override
  String get tourOrdersTabTitle => 'Tilaukset-välilehti';

  @override
  String get tourOrdersTabDesc =>
      'Vaihda nykyisten tilausten ja tilaushistorian välillä.';

  @override
  String get tourTotalEarningsTitle => 'Kokonaisansiosi';

  @override
  String get tourTotalEarningsDesc =>
      'Seuraa kaikkia ansioitasi täällä — peruspalkka, tipit ja bonukset.';

  @override
  String get tourEarningsBreakdownTitle => 'Ansioerittelyt';

  @override
  String get tourEarningsBreakdownDesc =>
      'Näe tilausten kokonaismäärä ja keskimääräiset ansiot tilausta kohden.';

  @override
  String get tourRouteDetailsTitle => 'Reitin tiedot';

  @override
  String get tourRouteDetailsDesc =>
      'Näe koko nouto- ja toimitusreitti osoitteineen, etäisyyksineen ja arvioituine aikoineen.';

  @override
  String get tourYourEarningsTitle => 'Ansiosi';

  @override
  String get tourYourEarningsDesc =>
      'Näe koko maksuerittely — toimitusmaksu, tippi ja kokonaismaksu.';

  @override
  String get tourNavActionsTitle => 'Navigointi & Toiminnot';

  @override
  String get tourNavActionsDesc =>
      'Navigoi nouto-/toimituspaikkaan tai päivitä tilauksen tilaa matkan aikana.';

  @override
  String get tourTurnByTurnTitle => 'Askel askeleelta -navigointi';

  @override
  String get tourTurnByTurnDesc =>
      'Seuraa reaaliaikaisia ohjeita nouto- tai toimituspaikkaasi.';

  @override
  String get tourTripControlsTitle => 'Matkan hallinta';

  @override
  String get tourTripControlsDesc =>
      'Vaihda nouto- ja toimitusreittien välillä, näe kohteen tiedot ja ansiot.';

  @override
  String get tourUpdateStatusTitle => 'Päivitä tila';

  @override
  String get tourUpdateStatusDesc =>
      'Napauta merkitäksesi avainvaiheet — Matkalla, Toimitettu tai Valmis.';

  @override
  String get tourAppSettingsTitle => 'Sovelluksen asetukset';

  @override
  String get tourAppSettingsDesc =>
      'Vaihda kieltä, teemaa ja käytä tietopankkia avun saamiseksi.';

  @override
  String get tourKnowledgeBaseTitle => 'Tietopankki';

  @override
  String get tourKnowledgeBaseDesc =>
      'Selaa askel askeleelta -oppaita, vinkkejä ja vastauksia yleisiin kysymyksiin.';

  @override
  String get tourSkipBtn => 'Ohita';

  @override
  String get tourBackBtn => 'Takaisin';

  @override
  String get tourNextBtn => 'Seuraava';

  @override
  String get tourDoneBtn => 'Valmis';

  @override
  String get tourWelcomeTitle => 'Tervetuloa TaybGo:hon!';

  @override
  String get tourWelcomeDesc =>
      'Tee nopea kierros oppiaksesi käyttämään sovellusta';

  @override
  String get tourSkipForNow => 'Ohita toistaiseksi';

  @override
  String get tourStartBtn => 'Aloita kierros';

  @override
  String get tourCompleteTitle => 'Kierros valmis!';

  @override
  String get tourCompleteDesc =>
      'Olet valmis aloittamaan tilausten vastaanottamisen ja ansaitsemisen TaybGo:lla!';

  @override
  String get tourBrowseKb => 'Selaa tietopankkia';

  @override
  String get tourGetStarted => 'Aloita';

  @override
  String get selectCountry => 'Valitse maa';

  @override
  String get searchCountry => 'Hae maata...';

  @override
  String get secure => 'Turvallinen';

  @override
  String get wellSendVerificationCode => 'Lähetämme sinulle vahvistuskoodin';

  @override
  String get byConsentTerms =>
      'Jatkamalla hyväksyt käyttöehdot ja tietosuojakäytännön';

  @override
  String get otpSentSuccessfully => 'Vahvistuskoodi lähetetty onnistuneesti';

  @override
  String resendIn(int seconds) {
    return 'Lähetä uudelleen ${seconds}s kuluttua';
  }

  @override
  String get resendCode => 'Lähetä koodi uudelleen';

  @override
  String get verify => 'Vahvista';

  @override
  String get tellUsAboutYourself => 'Kerro meille itsestäsi';

  @override
  String get basicInfoSubtitle =>
      'Tarvitsemme joitain perustietoja kuljettajatilisi perustamiseen';

  @override
  String get enterYourFullName => 'Syötä koko nimesi';

  @override
  String get notAvailable => 'Ei saatavilla';

  @override
  String get verifiedViaOtp => 'Vahvistettu OTP:llä';

  @override
  String get selectYourVehicle => 'Valitse ajoneuvosi';

  @override
  String get vehicleStepSubtitle =>
      'Valitse ajoneuvotyyppi, jota käytät toimituksiin';

  @override
  String get chooseYourServices => 'Valitse palvelusi';

  @override
  String get servicesStepSubtitle =>
      'Valitse toimitustyypit, joita haluat hyväksyä';

  @override
  String get deliverFoodDesc => 'Toimita ruokaa ravintoloista';

  @override
  String get deliverPackagesDesc => 'Toimita paketteja ja lähetyksiä';

  @override
  String get transportPassengersDesc => 'Kuljeta matkustajia';

  @override
  String get changeServiceLater =>
      'Voit muuttaa palveluasetuksiasi myöhemmin asetuksissa';

  @override
  String get back => 'Takaisin';

  @override
  String get completeRegistration => 'Suorita rekisteröinti loppuun';

  @override
  String get pleaseEnterYourName => 'Syötä nimesi';

  @override
  String get pleaseSelectService => 'Valitse vähintään yksi palvelutyyppi';

  @override
  String get pleaseUploadDriversLicense => 'Lataa ajokorttisi';

  @override
  String get pleaseUploadNationalId => 'Lataa henkilötodistuksesi';

  @override
  String pleaseUploadDocument(Object documentName) {
    return 'Lataa $documentName';
  }

  @override
  String get registrationFailed =>
      'Rekisteröinti epäonnistui. Yritä uudelleen.';

  @override
  String get stepPersonal => 'Henkilökohtainen';

  @override
  String get stepVehicle => 'Ajoneuvo';

  @override
  String get stepServices => 'Palvelut';

  @override
  String applicationStepProgress(int current, int total) {
    return 'Vaihe $current/$total';
  }

  @override
  String applicationNextStep(String step) {
    return 'Seuraava: $step';
  }

  @override
  String get ecoFriendlyOption => 'Ympäristöystävällinen vaihtoehto';

  @override
  String get fastAndAgile => 'Nopea ja ketterä';

  @override
  String get mostVersatile => 'Monipuolisin';

  @override
  String get largeDeliveries => 'Suuret toimitukset';

  @override
  String get deleteDataWarning =>
      'Tämä poistaa pysyvästi kaikki tietosi, mukaan lukien profiilin, arvosanat ja tilaushistorian.';

  @override
  String get finalConfirmation => 'Viimeinen vahvistus';

  @override
  String get finalDeleteWarning =>
      'Oletko aivan varma? Tätä toimintoa ei voi peruuttaa ja menetät kaikki tietosi.';

  @override
  String get deleteMyAccount => 'Poista tilini';

  @override
  String get deletingAccount => 'Poistetaan tiliä...';

  @override
  String get accountDeletedSuccessfully => 'Tili poistettu onnistuneesti';

  @override
  String failedToDeleteAccount(String error) {
    return 'Tilin poistaminen epäonnistui: $error';
  }

  @override
  String get justNow => 'Juuri nyt';

  @override
  String minutesAgo(int minutes) {
    return '${minutes}min sitten';
  }

  @override
  String hoursAgo(int hours) {
    return '${hours}t sitten';
  }

  @override
  String daysAgo(int days) {
    return '${days}pv sitten';
  }

  @override
  String get clearAllNotificationsConfirm =>
      'Haluatko varmasti tyhjentää kaikki ilmoitukset?';

  @override
  String get failedToLoadNotifications => 'Ilmoitusten lataaminen epäonnistui';

  @override
  String get calculatingRoute => 'Lasketaan reittiä...';

  @override
  String get orderNotFound => 'Tilausta ei löytynyt';

  @override
  String get goBack => 'Takaisin';

  @override
  String get gpsUnavailableTapRetry =>
      'GPS ei saatavilla. Napauta yrittääksesi uudelleen.';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get fetchingLocation => 'Haetaan sijaintia...';

  @override
  String secondsAgo(int seconds) {
    return '${seconds}s sitten';
  }

  @override
  String get subtotal => 'Välisumma';

  @override
  String get orderType => 'Tyyppi';

  @override
  String get created => 'Luotu';

  @override
  String get accepted => 'Hyväksytty';

  @override
  String get completed => 'Valmis';

  @override
  String get orderPaid => 'Maksettu';

  @override
  String get orderPaidDescription => 'Käteistä ei tarvitse kerätä';

  @override
  String get collectCash => 'Kerää käteinen';

  @override
  String get collectCashReminder => 'Muista kerätä maksu asiakkaalta';

  @override
  String collectCashAmountReminder(String amount) {
    return 'Kerää asiakkaalta $amount ennen tilauksen päättämistä.';
  }

  @override
  String get locationPermissionLostWhileOnline =>
      'Sijaintioikeus on poistettu käytöstä. Et vastaanota tilauksia ennen kuin se on otettu käyttöön.';

  @override
  String get batteryOptimizationTitle => 'Poista akun optimointi';

  @override
  String get batteryOptimizationMessage =>
      'Jotta reaaliaikainen sijainti pysyy aktiivisena taustalla, aseta TaybGo Driver rajoittamattomaan akun käyttöön Android-asetuksissa.';

  @override
  String get batteryOptimizationBannerMessage =>
      'Akun optimointi voi keskeyttää reaaliaikaisen sijainnin, kun olet online-tilassa. Aseta TaybGo Driver rajoittamattomaan akun käyttöön.';

  @override
  String get profileUpdatedSuccessfully => 'Profiili päivitetty onnistuneesti';

  @override
  String get failedToUpdateProfile => 'Profiilin päivitys epäonnistui';

  @override
  String get supportTickets => 'Tukipyynnöt';

  @override
  String get supportFilterAll => 'Kaikki';

  @override
  String get supportFilterOpen => 'Avoin';

  @override
  String get supportFilterInProgress => 'Käynnissä';

  @override
  String get supportFilterClosed => 'Suljettu';

  @override
  String get supportStatusOpen => 'Avoin';

  @override
  String get supportStatusInProgress => 'Käynnissä';

  @override
  String get supportStatusClosed => 'Suljettu';

  @override
  String get supportPriorityLow => 'Matala';

  @override
  String get supportPriorityMedium => 'Keskitaso';

  @override
  String get supportPriorityHigh => 'Korkea';

  @override
  String get supportNoTickets => 'Ei tukipyyntöjä vielä';

  @override
  String get supportNoTicketsDesc => 'Luo tukipyyntö, jos tarvitset apua';

  @override
  String get supportCreateTicket => 'Luo tukipyyntö';

  @override
  String get supportTicketCreated => 'Tukipyyntö luotu onnistuneesti';

  @override
  String get supportRelatedOrder => 'Liittyvä tilaus';

  @override
  String get supportSubject => 'Aihe';

  @override
  String get supportSubjectHint => 'Lyhyt kuvaus ongelmastasi';

  @override
  String get supportSubjectRequired => 'Aihe on pakollinen';

  @override
  String get supportMessage => 'Viesti';

  @override
  String get supportMessageHint => 'Kuvaile ongelmasi yksityiskohtaisesti...';

  @override
  String get supportMessageRequired => 'Viesti on pakollinen';

  @override
  String get supportSubmitTicket => 'Lähetä tukipyyntö';

  @override
  String get supportSelectOrder => 'Valitse tilaus (valinnainen)';

  @override
  String get supportNoOrder => 'Ei tiettyä tilausta';

  @override
  String get supportTicketDetail => 'Tukipyynnön tiedot';

  @override
  String get supportNoMessages => 'Ei viestejä vielä';

  @override
  String get supportTypeMessage => 'Kirjoita viesti...';

  @override
  String get supportTicketClosed => 'Tämä tukipyyntö on suljettu';

  @override
  String get enterAge => 'Valitse syntymäaikasi';

  @override
  String get carSize => 'Autoluokka';

  @override
  String get selectCarSize => 'Valitse autoluokka';

  @override
  String get carSizeX => 'Standard (X)';

  @override
  String get carSizeComfort => 'Comfort';

  @override
  String get carSizeXL => 'XL';

  @override
  String get carSizeBlack => 'Black';

  @override
  String get vehicleMake => 'Ajoneuvon merkki';

  @override
  String get enterVehicleMake => 'esim. Toyota, VW';

  @override
  String get enterVehicleModel => 'esim. Corolla, Golf';

  @override
  String get enterVehiclePlateNumber => 'esim. ABC-123';

  @override
  String get enterVehicleColor => 'esim. Valkoinen, Musta';

  @override
  String get enterVehicleYear => 'esim. 2020';

  @override
  String get selectVehicleYear => 'Valitse vuosimalli';

  @override
  String get vehicleDetailsTitle => 'Ajoneuvon tiedot';

  @override
  String get vehicleDetailsSubtitle => 'Kerro lisää ajoneuvostasi';

  @override
  String get stepDetails => 'Tiedot';

  @override
  String get stepDocuments => 'Asiakirjat';

  @override
  String get documentsTitle => 'Lataa asiakirjat';

  @override
  String get documentsSubtitle =>
      'Lataa kaikki vaaditut asiakirjat hakemuksen viimeistelemiseksi';

  @override
  String get tapToUpload => 'Napauta ladataksesi';

  @override
  String get uploadingFile => 'Ladataan...';

  @override
  String get uploadFailed =>
      'Lataus epäonnistui. Napauta yrittääksesi uudelleen.';

  @override
  String get uploaded => 'Ladattu';

  @override
  String get changePhoto => 'Vaihda';

  @override
  String get camera => 'Kamera';

  @override
  String get gallery => 'Galleria';

  @override
  String get file => 'Tiedosto';

  @override
  String get pleaseEnterAge => 'Valitse syntymäaikasi';

  @override
  String get invalidAge => 'Kuljettajan on oltava 18–80-vuotias';

  @override
  String get pleaseSelectCarSize => 'Valitse autoluokka';

  @override
  String get pleaseEnterPlateNumber => 'Anna ajoneuvon rekisterinumero';

  @override
  String get pleaseEnterVehicleColor => 'Anna ajoneuvon väri';

  @override
  String get pleaseEnterVehicleMake => 'Anna ajoneuvon merkki';

  @override
  String get pleaseEnterVehicleModel => 'Anna ajoneuvon malli';

  @override
  String get pleaseEnterVehicleYear => 'Anna ajoneuvon vuosimalli';

  @override
  String get invalidVehicleYear => 'Valitse kelvollinen vuosimalli';

  @override
  String get dropOrder => 'Luovu tilauksesta';

  @override
  String get dropOrderDescription =>
      'Palauta tämä hyväksytty tilaus välitykseen toiselle kuljettajalle.';

  @override
  String get dropOrderConfirmation =>
      'Haluatko varmasti luopua tästä tilauksesta? Se poistetaan aktiivisista tilauksistasi.';

  @override
  String get dropOrderWarning =>
      'Tämä toiminto on käytettävissä vain ennen noutoa.';

  @override
  String get keepOrder => 'Pidä tilaus';

  @override
  String get orderDroppedSuccessfully => 'Tilaus palautettu välitykseen';

  @override
  String get failedToDropOrder =>
      'Tilauksesta luopuminen epäonnistui. Yritä uudelleen.';

  @override
  String get orderAlreadyTaken => 'Toinen kuljettaja otti jo tämän tilauksen';

  @override
  String get orderSuggestionExpired => 'Tämä tilausehdotus on vanhentunut';

  @override
  String get failedToAcceptOrder =>
      'Tilauksen hyväksyminen epäonnistui. Yritä uudelleen.';

  @override
  String get failedToRejectOrder => 'Tilauksen hylkääminen epäonnistui';

  @override
  String get changelog => 'Muutosloki';

  @override
  String get changelogTitle => 'Mitä uutta?';

  @override
  String get changelogSubtitle =>
      'Tutustu nopeasti TaybGo Driverin uusimpiin parannuksiin.';

  @override
  String get changelogCurrent => 'Nykyinen';

  @override
  String get changelogBuild => 'Koontiversio';

  @override
  String get changelogReleased => 'Julkaistu';

  @override
  String get changelogReleaseNotes => 'Julkaisutiedot';

  @override
  String get changelogHighlights => 'Kohokohdat';

  @override
  String get changelogFixes => 'Korjaukset';

  @override
  String get changelogImprovements => 'Parannukset';

  @override
  String get changelogStability => 'Vakaus';

  @override
  String get changelogPlatform => 'Alusta';

  @override
  String get changelogRelease => 'Julkaisu';

  @override
  String get changelogDateAug24 => '24. elokuuta 2026';

  @override
  String get changelogVersion101618WebPlaces =>
      'Verkkosovelluksen osoitehaku käyttää nyt tuettua Google Maps JavaScript APIa varajärjestelmällä.';

  @override
  String get changelogVersion101618AddressConfig =>
      'Google Places -asetukset on keskitetty build-ympäristöön ilman avaimen toistamista lähdekoodissa.';

  @override
  String get changelogVersion101618ReleaseGuard =>
      'Androidin julkaisuversiot estävät nyt puuttuvat tai virheelliset Places-asetukset.';

  @override
  String get changelogVersion101618Release =>
      'Julkaistu TaybGo Driver versio 1.0.16+18.';

  @override
  String get changelogVersion101517Authentication =>
      'Kuljettajan kirjautuminen noudattaa nyt taustapalvelun käytäntöä (salasana tai OTP).';

  @override
  String get changelogVersion101517Password =>
      'Lisätty turvallinen salasanakirjautuminen kuljettajatileille OTP-tuen rinnalle.';

  @override
  String get changelogVersion101517Updates =>
      'Lisätty pakollisen päivityksen näkymä vanhentuneille sovellusversioille.';

  @override
  String get changelogVersion101517Legal =>
      'Käyttöehdot ja tietosuojalinkit tulevat nyt julkisesta sovelluskonfiguraatiosta.';

  @override
  String get changelogVersion101517Reliability =>
      'Parannettu virheenkäsittelyä, käynnistysaikakatkaisuja ja pienten näyttöjen asettelua.';

  @override
  String get changelogVersion101517Release =>
      'Julkaistu TaybGo Driver versio 1.0.15+17.';

  @override
  String get changelogDateAug20 => '20. elokuuta 2026';

  @override
  String get changelogVersion101416ApplicationFlow =>
      'Kuljettajahakemus uudistettu viiteen selkeään vaiheeseen reaaliaikaisella tarkistuksella.';

  @override
  String get changelogVersion101416Address =>
      'Pakollinen Google Places -osoitehaku täydellisillä koordinaateilla ja osoitetiedoilla.';

  @override
  String get changelogVersion101416ProfileAddress =>
      'Profiilin muokkaus näyttää tallennetun osoitteen ja avaa Google Places -editorin.';

  @override
  String get changelogVersion101416Vehicle =>
      'Täydelliset ajoneuvotiedot ja vuosimallivalitsin vuodesta 1960 alkaen.';

  @override
  String get changelogVersion101416Documents =>
      'Parannettu vaadittujen asiakirjojen, latausten ja virheiden esitystä.';

  @override
  String get changelogVersion101416DriverFee =>
      'Saapuvat tilaukset näyttävät nyt kuljettajan palkkion sekä mahdollisen kerättävän käteismäärän.';

  @override
  String get changelogVersion101416OrderTypes =>
      'Omat näkymät ruoalle, lähetyksille ja taksille paketti-, ajoneuvo- ja ohjetietoineen.';

  @override
  String get changelogVersion101416History =>
      'Lisätty ruoka-, lähetys- ja taksisuodattimet tilaushistoriaan.';

  @override
  String get changelogVersion101416Earnings =>
      'Etusivu ja tulotiedot yhdistetty todellisiin ansioihin päivämäärä- ja tyyppisuodattimilla.';

  @override
  String get changelogVersion101416Reliability =>
      'Parannettu hyväksyttyjen ja aktiivisten tilausten päivitystä sekä API-tilanhallintaa.';

  @override
  String get changelogVersion101416Release =>
      'Julkaistu kuljettajasovelluksen versio 1.0.14+16.';

  @override
  String get changelogDateAug9 => '9. elokuuta 2026';

  @override
  String get changelogDateAug11 => '11. elokuuta 2026';

  @override
  String get changelogVersion1013Address =>
      'Lisättiin valinnaiset jäsennellyt kuljettajan osoitteet koordinaatteineen ja täydellisine osoitetietoineen rekisteröinnin ja profiilin muokkauksen yhteyteen.';

  @override
  String get changelogVersion1013Status =>
      'Pelkkien osoitetietojen päivitykset käyttävät nyt osittaisia PATCH-pyyntöjä ja säilyttävät hyväksytyn kuljettajan tilan.';

  @override
  String get changelogVersion1013Release =>
      'Kuljettajasovelluksen versio 1.0.13+15 julkaistiin.';

  @override
  String get changelogDateMay31 => '31. toukokuuta 2026';

  @override
  String get changelogDateMay24 => '24. toukokuuta 2026';

  @override
  String get changelogDateMay13 => '13. toukokuuta 2026';

  @override
  String get changelogDateMay11 => '11. toukokuuta 2026';

  @override
  String get changelogCurrentTaxi =>
      'Taxi-palvelun valinta rajattiin autonkuljettajille, eivätkä pyöräkuljettajat voi enää ottaa sitä käyttöön rekisteröinnin tai profiilin muokkauksen aikana.';

  @override
  String get changelogVersion1113Upload =>
      'Verkkolatausten muistinkulutusta pienennettiin, jotta asiakirjojen lataaminen olisi luotettavampaa vähätehoisilla laitteilla.';

  @override
  String get changelogCurrentChangelog =>
      'Profiiliin lisättiin lokalisoitu avattava muutosloki, jossa näkyvät julkaisuhistoria, koontiversiot, päivämäärät ja julkaisutiedot.';

  @override
  String get changelogVersion1113Version =>
      'Sovelluksen versio ja julkaisupäivä lisättiin kirjautumisnäyttöön ja verkon aloitusnäyttöön.';

  @override
  String get changelogCurrentRelease =>
      'Sovellus päivitettiin versioon 1.0.12+14 uusimpien kuljettajasovelluksen parannusten kera.';

  @override
  String get changelogVersion1113Release =>
      'Play Kaupan koontiversio päivitettiin versioon 1.0.11+13 (versionumero 13).';

  @override
  String get changelogVersion1112Release =>
      'Kuljettajasovellus julkaistiin versiona 1.0.11+12 ja sen julkaisutiedot tallennettiin.';

  @override
  String get changelogVersion1011Documents =>
      'Autonkuljettajille lisättiin pakollisten asiakirjojen tarkistus.';

  @override
  String get changelogVersion1011Uploads =>
      'Pakolliset asiakirjat merkitään nyt selkeästi ja lataustilan käsittelyä parannettiin.';

  @override
  String get changelogVersion1011Feedback =>
      'Profiilimuutosten tallennuksen tarkistuksia ja virheilmoituksia parannettiin.';

  @override
  String get changelogVersion1011Release =>
      'Kuljettajasovellus julkaistiin versiona 1.0.10+11.';

  @override
  String get changelogVersion0910Crashlytics =>
      'Julkaisuversioiden vakaville virheille lisättiin Crashlytics-raportointi.';

  @override
  String get changelogVersion0910Notifications =>
      'Ilmoitusten elinkaarta, duplikaattien estoa ja tilausilmoitusten käsittelyä parannettiin.';

  @override
  String get changelogVersion0910Platform =>
      'Androidin, iOS:n, macOS:n ja verkon julkaisuasetukset päivitettiin kehitys- ja tuotantoversioille.';

  @override
  String get changelogVersion0910Release =>
      'Kuljettajasovellus julkaistiin versiona 1.0.9+10.';

  @override
  String get notificationsAllRead => 'Kaikki luettu';

  @override
  String notificationsNewCount(String count) {
    return '$count uutta';
  }

  @override
  String notificationsUnreadCount(int count) {
    return '$count lukematonta ilmoitusta';
  }

  @override
  String get enterYourEmail => 'Kirjoita sähköpostiosoitteesi';

  @override
  String get pleaseEnterYourEmail => 'Kirjoita sähköpostiosoitteesi';

  @override
  String get pleaseEnterValidEmail => 'Kirjoita kelvollinen sähköpostiosoite';

  @override
  String get emailRequiredTitle => 'Lisää sähköpostiosoitteesi';

  @override
  String get emailRequiredMessage =>
      'Kelvollinen sähköpostiosoite vaaditaan nyt kaikilta TaybGo-kuljettajilta. Lisää sähköpostisi jatkaaksesi.';

  @override
  String get saveEmail => 'Tallenna sähköposti';

  @override
  String get cashToCollect => 'Käteinen perittäväksi';

  @override
  String cashToCollectAmount(String amount) {
    return 'Käteinen perittäväksi: $amount';
  }

  @override
  String get paidViaGiftCard => 'Maksettu lahjakortilla';

  @override
  String get paidInFullViaWallet => 'Maksettu lahjakorttilompakolla';

  @override
  String get ordersWillAppearHere => 'Tilauksesi näkyvät täällä';

  @override
  String get improveLiveLocationTitle => 'Paranna live-sijaintia';

  @override
  String improveLiveLocationMessage(String permission) {
    return 'Olet nyt online-tilassa. Luotettavimman tilausten kohdistuksen ja seurannan varmistamiseksi aseta sijaintioikeudeksi \"$permission\".';
  }

  @override
  String get locationPermissionAlways => 'Aina';

  @override
  String get locationPermissionAllowAllTime => 'Salli aina';

  @override
  String get improveLiveLocationStepsIos =>
      'Avaa Asetukset, valitse Sijainti ja sitten Aina.';

  @override
  String get improveLiveLocationStepsAndroid =>
      'Avaa Sovelluksen asetukset, valitse Luvat > Sijainti ja sitten Salli aina.';

  @override
  String get later => 'Myöhemmin';

  @override
  String get openSettings => 'Avaa asetukset';

  @override
  String get pendingApprovalWhatHappensNext => 'Mitä seuraavaksi tapahtuu';

  @override
  String get pendingApprovalStepReview => 'Tarkistamme hakemuksesi';

  @override
  String get pendingApprovalStepNotified =>
      'Saat ilmoituksen hyväksynnän jälkeen';

  @override
  String get pendingApprovalStepStartEarning =>
      'Aloita ansaitseminen toimituksilla';

  @override
  String get selectLanguage => 'Valitse kieli';

  @override
  String get orderIdCopied => 'Tilausnumero kopioitu';

  @override
  String get adminSupport => 'Ylläpidon tuki';

  @override
  String get navTurnLeft => 'Käänny vasemmalle';

  @override
  String get navTurnRight => 'Käänny oikealle';

  @override
  String get navSlightLeft => 'Loivasti vasemmalle';

  @override
  String get navSlightRight => 'Loivasti oikealle';

  @override
  String navTurnDirection(String direction) {
    return 'Käänny $direction';
  }

  @override
  String get navContinueStraight => 'Jatka suoraan';

  @override
  String get navEnterRoundabout => 'Aja liikenneympyrään';

  @override
  String get navArriveAtDestination => 'Saavuttu määränpäähän';

  @override
  String get navHeadTowards => 'Suuntaa kohti';

  @override
  String get navContinue => 'Jatka';

  @override
  String navOntoRoad(String instruction, String roadName) {
    return '$instruction tielle $roadName';
  }

  @override
  String get navHeadTowardsDestination => 'Suuntaa kohti määränpäätä';

  @override
  String get couldNotGetLocation => 'Sijaintia ei saatu haettua';

  @override
  String get navDemoInstruction => 'Käänny oikealle tielle Main Street';

  @override
  String get generalMarket => 'Yleiskauppa';

  @override
  String get orderUpdatedByStoreTitle => 'Myymälä päivitti tilauksen';

  @override
  String orderUpdatedByStoreCashNotice(String amount) {
    return 'Myymälä muutti tätä tilausta ennen noutoa. Kerää asiakkaalta $amount.';
  }

  @override
  String get newOfferAvailableBanner => 'Uusi toimitustarjous saatavilla';

  @override
  String get viewOffer => 'Näytä';

  @override
  String get changelogDateDec2 => '2. joulukuuta 2026';

  @override
  String get changelogDateOct17 => '17. lokakuuta 2026';

  @override
  String get changelogDateOct14 => '14. lokakuuta 2026';

  @override
  String get changelogVersion101923EmailGate =>
      'Kuljettajan voimassa oleva sähköposti vaaditaan hakemuksessa ja profiilin muokkauksessa, ja sitä suojaa estävä sähköpostitarkistus välilehdillä ja erillisillä reiteillä.';

  @override
  String get changelogVersion101923SplitAndMarket =>
      'Lisättiin yleiskaupan tunnisteet, käteisenä perittävä summa lompakko-/lahjakorttivähennyksen jälkeen, myyjän hintamuutosilmoitukset, vahvistetut toimitustoiminnot ja palkkio + juomaraha -ansiot.';

  @override
  String get changelogVersion101923Notifications =>
      'Lisättiin reaaliaikainen ilmoitusten päivitys ja napautusnavigointi tilauksille, tarjouksille, kuljettajan vahvistuksille ja tukipyynnöille.';

  @override
  String get changelogVersion101923NavigationUx =>
      'Lisättiin turvallinen paluunavigointi, kääntymisohjeiden lokalisoidut kuvakkeet, mukautuva tuki odottava hyväksyntä -näkymään ja RTL-yhteensopiva asettelu.';

  @override
  String get changelogVersion101923Translations =>
      'Saavutettu 100 % käännösyhdenmukaisuus kaikilla 11 kuljettajasovelluksen kielellä.';

  @override
  String get changelogVersion101923Release =>
      'Julkaistu TaybGo Driver -versio 1.0.19+23.';

  @override
  String get changelogVersion101822Euros =>
      'Näytettiin eurot yhtenäisesti etusivulla, tilausriveillä, toimitusmaksuissa, juomarahoissa, ansioissa ja profiilin summissa.';

  @override
  String get changelogVersion101822Release =>
      'Julkaistu TaybGo Driver -versio 1.0.18+22.';

  @override
  String get changelogVersion101721Inbox =>
      'Lisättiin lukemattomien ilmoitusten reaaliaikainen merkki, pysyvä lukutilan synkronointi, yhtenäinen uloskirjautumisen siivous ja ääniasetukset.';

  @override
  String get changelogVersion101721Release =>
      'Julkaistu TaybGo Driver -versio 1.0.17+21.';

  @override
  String legalConsentLabel(String terms, String privacy) {
    return 'Hyväksyn: $terms ja $privacy.';
  }

  @override
  String get legalConsentRequired =>
      'Hyväksy käyttöehdot ja tietosuojakäytäntö jatkaaksesi.';
}
