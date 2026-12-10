// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'TaybGo Autista';

  @override
  String get welcome => 'Benvenuto';

  @override
  String get getStarted => 'Inizia';

  @override
  String get next => 'Avanti';

  @override
  String get skip => 'Salta';

  @override
  String get done => 'Fatto';

  @override
  String get cancel => 'Annulla';

  @override
  String get confirm => 'Conferma';

  @override
  String get save => 'Salva';

  @override
  String get edit => 'Modifica';

  @override
  String get delete => 'Elimina';

  @override
  String get retry => 'Riprova';

  @override
  String get loading => 'Caricamento...';

  @override
  String get error => 'Errore';

  @override
  String get success => 'Successo';

  @override
  String get seeAll => 'Vedi tutto';

  @override
  String get or => 'O';

  @override
  String get onboardingTitle1 => 'Inizia a guadagnare oggi';

  @override
  String get onboardingDesc1 =>
      'Unisciti a migliaia di autisti che guadagnano secondo i propri orari';

  @override
  String get onboardingTitle2 => 'Accetta ordini facilmente';

  @override
  String get onboardingDesc2 =>
      'Ricevi notifiche per nuovi ordini e accetta con un tocco';

  @override
  String get onboardingTitle3 => 'Naviga e consegna';

  @override
  String get onboardingDesc3 =>
      'La navigazione integrata ti aiuta a raggiungere le destinazioni più velocemente';

  @override
  String get phoneNumber => 'Numero di telefono';

  @override
  String get enterPhoneNumber => 'Inserisci il tuo numero di telefono';

  @override
  String get phoneHint => '+39 123 456 7890';

  @override
  String get sendOtp => 'Invia codice';

  @override
  String get verifyOtp => 'Verifica codice';

  @override
  String get enterOtp => 'Inserisci il codice inviato a';

  @override
  String get resendOtp => 'Reinvia codice';

  @override
  String resendOtpIn(int seconds) {
    return 'Reinvia codice tra ${seconds}s';
  }

  @override
  String get invalidOtp => 'Codice di verifica non valido';

  @override
  String get invalidCredentials =>
      'Numero di telefono o password non corretti.';

  @override
  String get otpSent => 'Codice di verifica inviato';

  @override
  String get errorsAuthPhoneAlreadyRegistered =>
      'Questo numero è già registrato.';

  @override
  String get email => 'Email';

  @override
  String get enterEmail => 'Inserisci la tua email';

  @override
  String get signUpWithApple => 'Registrati con Apple';

  @override
  String get signUpWithGoogle => 'Registrati con Google';

  @override
  String get forgotPassword => 'Password dimenticata';

  @override
  String get password => 'Password';

  @override
  String get enterPassword => 'Inserisci la password';

  @override
  String get signIn => 'Accedi';

  @override
  String get passwordRequiredForDriver =>
      'L\'accesso con password è obbligatorio per gli account driver.';

  @override
  String get checkingSignInMethod => 'Verifica del metodo di accesso…';

  @override
  String get configFallback =>
      'Impossibile aggiornare le impostazioni di accesso. Accesso con password in uso.';

  @override
  String get updateRequiredTitle => 'Aggiornamento richiesto';

  @override
  String get updateRequiredMessage =>
      'Installa l\'ultima versione di TaybGo Driver per continuare.';

  @override
  String latestVersionLabel(String version) {
    return 'Ultima versione: $version';
  }

  @override
  String get updateNow => 'Aggiorna ora';

  @override
  String get checkAgain => 'Controlla di nuovo';

  @override
  String get invalidUpdateUrl =>
      'Link di aggiornamento non disponibile. Riprova.';

  @override
  String get couldNotOpenLink => 'Impossibile aprire questo link.';

  @override
  String get driverApplication => 'Candidatura autista';

  @override
  String get personalInfo => 'Informazioni personali';

  @override
  String get vehicleInfo => 'Informazioni sul veicolo';

  @override
  String get documents => 'Documenti';

  @override
  String get otherDocuments => 'Altri documenti';

  @override
  String get reviewSubmit => 'Rivedi e invia';

  @override
  String get fullName => 'Nome completo';

  @override
  String get age => 'Data di nascita';

  @override
  String get dateOfBirth => 'Data di nascita';

  @override
  String get address => 'Indirizzo';

  @override
  String get addressStepTitle => 'Indirizzo salvato';

  @override
  String get addressStepSubtitle =>
      'Cerca il tuo indirizzo di casa e seleziona il risultato corretto da Google.';

  @override
  String get addressOptionalSubtitle =>
      'Obbligatorio — seleziona un indirizzo da Google per verificare la tua zona di servizio.';

  @override
  String get addressRequired => 'Cerca e seleziona il tuo indirizzo.';

  @override
  String get searchForAddress => 'Cerca il tuo indirizzo';

  @override
  String get searchAddressHint => 'Inizia a digitare via, edificio o luogo';

  @override
  String get addressSelected => 'Indirizzo selezionato';

  @override
  String get addressDetails => 'Dettagli indirizzo';

  @override
  String get addressSearchUnavailable =>
      'La ricerca indirizzi non è configurata per questa build.';

  @override
  String get addressSearchError =>
      'Impossibile caricare i risultati. Controlla la connessione e riprova.';

  @override
  String get noAddressResults =>
      'Nessun indirizzo trovato. Prova ad aggiungere città o CAP.';

  @override
  String get selectAddressSuggestion =>
      'Seleziona un indirizzo dai suggerimenti Google.';

  @override
  String get addressCoordinatesMissing =>
      'A questo risultato mancano i dati di posizione. Scegli un altro indirizzo.';

  @override
  String get clearAddress => 'Cancella indirizzo';

  @override
  String get addressLabel => 'Etichetta indirizzo';

  @override
  String get addressLabelHint => 'es. Casa';

  @override
  String get fullAddress => 'Indirizzo completo';

  @override
  String get fullAddressHint => 'es. Via Roma 12, Milano';

  @override
  String get latitude => 'Latitudine';

  @override
  String get latitudeHint => 'es. 45.464200';

  @override
  String get longitude => 'Longitudine';

  @override
  String get longitudeHint => 'es. 9.190000';

  @override
  String get useCurrentLocation => 'Usa posizione attuale';

  @override
  String get streetName => 'Nome via';

  @override
  String get streetNameHint => 'es. Via Roma';

  @override
  String get houseNumber => 'Numero civico';

  @override
  String get houseNumberHint => 'es. 12';

  @override
  String get city => 'Città';

  @override
  String get cityHint => 'es. Milano';

  @override
  String get postalCode => 'CAP';

  @override
  String get postalCodeHint => 'es. 20121';

  @override
  String get country => 'Paese';

  @override
  String get countryHint => 'es. IT';

  @override
  String get addressRequiredFields =>
      'Etichetta, latitudine, longitudine e indirizzo completo sono tutti obbligatori.';

  @override
  String get invalidLatitude => 'Inserisci una latitudine valida tra -90 e 90.';

  @override
  String get invalidLongitude =>
      'Inserisci una longitudine valida tra -180 e 180.';

  @override
  String get locationFetchFailed =>
      'Impossibile determinare la posizione attuale.';

  @override
  String get vehicleType => 'Tipo di veicolo';

  @override
  String get selectVehicleType => 'Seleziona il tipo di veicolo';

  @override
  String get car => 'Auto';

  @override
  String get van => 'Furgone';

  @override
  String get motorcycle => 'Moto';

  @override
  String get bicycle => 'Bicicletta';

  @override
  String get scooter => 'Scooter';

  @override
  String get licensePlate => 'Targa';

  @override
  String get vehicleModel => 'Modello del veicolo';

  @override
  String get vehicleYear => 'Anno del veicolo';

  @override
  String get vehicleColor => 'Colore del veicolo';

  @override
  String get serviceType => 'Tipo di servizio';

  @override
  String get selectServiceType => 'Quali servizi offrirai?';

  @override
  String get foodDelivery => 'Consegna cibo';

  @override
  String get shipping => 'Spedizioni';

  @override
  String get taxi => 'Taxi';

  @override
  String get foodOrder => 'Ordine cibo';

  @override
  String get shippingOrder => 'Ordine spedizione';

  @override
  String get taxiRide => 'Corsa taxi';

  @override
  String get allOrders => 'Tutti';

  @override
  String get uploadDocuments => 'Carica documenti';

  @override
  String get driversLicense => 'Patente di guida';

  @override
  String get nationalId => 'Carta d\'identità';

  @override
  String get healthInsuranceDocument => 'Documento assicurazione sanitaria';

  @override
  String get addressDocument => 'Documento di residenza';

  @override
  String get bankDocument => 'Documento bancario';

  @override
  String get vehicleRegistration => 'Libretto di circolazione';

  @override
  String get insurance => 'Assicurazione';

  @override
  String get profilePhoto => 'Foto profilo';

  @override
  String get uploadPhoto => 'Carica foto';

  @override
  String get takePhoto => 'Scatta foto';

  @override
  String get chooseFromGallery => 'Scegli dalla galleria';

  @override
  String get submitApplication => 'Invia candidatura';

  @override
  String get applicationSubmitted => 'Candidatura inviata';

  @override
  String get applicationPending => 'La tua candidatura è in fase di revisione';

  @override
  String get applicationApproved => 'Candidatura approvata';

  @override
  String get applicationRejected => 'Candidatura rifiutata';

  @override
  String get pendingApprovalMessage =>
      'Stiamo esaminando i tuoi documenti. Di solito ci vogliono 24-48 ore.';

  @override
  String get vehicleChangeWarningTitle =>
      'Le modifiche al veicolo richiedono approvazione';

  @override
  String get vehicleChangeWarningMessage =>
      'La modifica dei dati del veicolo metterà il tuo account in sospeso finché l\'amministrazione non approverà l\'aggiornamento.';

  @override
  String get vehicleChangeWarningNote =>
      'Durante questa verifica non potrai andare online né ricevere nuovi ordini.';

  @override
  String get vehicleChangeWarningConfirm => 'Conferma e salva';

  @override
  String get home => 'Home';

  @override
  String get orders => 'Ordini';

  @override
  String get recentOrders => 'Ordini recenti';

  @override
  String get earnings => 'Guadagni';

  @override
  String get profile => 'Profilo';

  @override
  String get search => 'Cerca';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get goOnline => 'Vai online';

  @override
  String get goOffline => 'Vai offline';

  @override
  String get tapToGoOnline => 'Tocca per andare online';

  @override
  String get tapToGoOffline => 'Tocca per andare offline';

  @override
  String get youAreOnline => 'Sei online e pronto a ricevere ordini';

  @override
  String get youAreOffline => 'Sei offline. Vai online per ricevere ordini';

  @override
  String get newOrder => 'Nuovo ordine';

  @override
  String get newOrderTitle => 'Nuovo ordine!';

  @override
  String get newOrderSubtitle => 'Accetta prima che scada il tempo';

  @override
  String get orderDetails => 'Dettagli ordine';

  @override
  String get navigate => 'Naviga';

  @override
  String get details => 'Dettagli';

  @override
  String get acceptOrder => 'Accetta ordine';

  @override
  String get rejectOrder => 'Rifiuta ordine';

  @override
  String get accept => 'Accetta';

  @override
  String get reject => 'Rifiuta';

  @override
  String acceptIn(int seconds) {
    return 'Accetta tra ${seconds}s';
  }

  @override
  String get orderAccepted => 'Ordine accettato';

  @override
  String get items => 'articoli';

  @override
  String get time => 'Tempo';

  @override
  String get orderRejected => 'Ordine rifiutato';

  @override
  String get orderCompleted => 'Ordine completato';

  @override
  String get orderCancelled => 'Ordine annullato';

  @override
  String get pending => 'In attesa';

  @override
  String get searchingForDriver => 'Autista in ricerca';

  @override
  String get driverNotificationSent => 'Notifica autista inviata';

  @override
  String get rejected => 'Rifiutato';

  @override
  String get cancelled => 'Annullato';

  @override
  String get delivered => 'Consegnato';

  @override
  String get expired => 'Scaduto';

  @override
  String get restaurantDelivered => 'Consegnato dal ristorante';

  @override
  String get pickup => 'Ritiro';

  @override
  String get dropoff => 'Consegna';

  @override
  String get pickupLocation => 'Luogo di ritiro';

  @override
  String get dropoffLocation => 'Luogo di consegna';

  @override
  String get route => 'Percorso';

  @override
  String get inProgress => 'In corso';

  @override
  String get headingToPickup => 'In direzione del punto di ritiro';

  @override
  String get headingToDropoff => 'In direzione del punto di consegna';

  @override
  String get atPickupLocation => 'Al punto di ritiro';

  @override
  String get atDropoffLocation => 'Al punto di consegna';

  @override
  String get orderId => 'ID ordine';

  @override
  String get customer => 'Cliente';

  @override
  String get itemsOrdered => 'Articoli';

  @override
  String get callCustomer => 'Chiama cliente';

  @override
  String get distance => 'Distanza';

  @override
  String get estimatedTime => 'Tempo stimato';

  @override
  String get yourDistanceTo => 'La tua distanza da';

  @override
  String get km => 'km';

  @override
  String get min => 'min';

  @override
  String get startNavigation => 'Avvia navigazione';

  @override
  String get arrivedAtPickup => 'Arrivato al punto di ritiro';

  @override
  String get startDelivery => 'Inizia consegna';

  @override
  String get arrivedAtDropoff => 'Arrivato al punto di consegna';

  @override
  String get completeOrder => 'Completa ordine';

  @override
  String get markAsDelivered => 'Segna come consegnato';

  @override
  String get acceptOrderConfirmation =>
      'Sei sicuro di voler accettare questo ordine?';

  @override
  String get rejectOrderConfirmation =>
      'Sei sicuro di voler rifiutare questo ordine?';

  @override
  String get startDeliveryConfirmation =>
      'Confermi di aver ritirato l\'ordine e di iniziare la consegna?';

  @override
  String get arrivedAtDropoffConfirmation =>
      'Confermi di essere arrivato al punto di consegna?';

  @override
  String get completeOrderConfirmation =>
      'Confermi di aver completato questa consegna?';

  @override
  String get updatingStatus => 'Aggiornamento stato...';

  @override
  String get tip => 'Mancia';

  @override
  String get earnings_label => 'Guadagni';

  @override
  String get deliveryFee => 'Costo di consegna';

  @override
  String get driverDeliveryFee => 'Compenso consegna driver';

  @override
  String get requiredVehicle => 'Veicolo richiesto';

  @override
  String get packageDetails => 'Dettagli pacco';

  @override
  String get packageSize => 'Dimensioni';

  @override
  String get packageWeight => 'Peso';

  @override
  String get packageContents => 'Contenuto';

  @override
  String get rideDetails => 'Dettagli corsa';

  @override
  String get deliveryInstructions => 'Istruzioni';

  @override
  String get typeDetailsUnavailable =>
      'Ulteriori dettagli appariranno quando forniti dalla centrale.';

  @override
  String get headToPassenger => 'Vai dal passeggero';

  @override
  String get passengerDroppedOff => 'Passeggero sceso';

  @override
  String get completeRide => 'Completa corsa';

  @override
  String get acceptRide => 'Accetta corsa';

  @override
  String get acceptShippingOrder => 'Accetta spedizione';

  @override
  String get total => 'Totale';

  @override
  String get currentOrders => 'Ordini correnti';

  @override
  String get orderHistory => 'Storico ordini';

  @override
  String get noOrdersYet => 'Nessun ordine ancora';

  @override
  String get noActiveOrders => 'Nessun ordine attivo';

  @override
  String get waitingForOrders => 'In attesa di nuovi ordini...';

  @override
  String get totalOrders => 'Ordini totali';

  @override
  String get totalEarnings => 'Guadagni totali';

  @override
  String get avgTripTime => 'Tempo medio viaggio';

  @override
  String get completionRate => 'Tasso di completamento';

  @override
  String get rating => 'Valutazione';

  @override
  String get todayEarnings => 'Guadagni di oggi';

  @override
  String get weeklyEarnings => 'Guadagni settimanali';

  @override
  String get monthlyEarnings => 'Guadagni mensili';

  @override
  String get lastMonthEarnings => 'Guadagni del mese scorso';

  @override
  String get viewPayslips => 'Visualizza buste paga';

  @override
  String get payslipsSentEmail =>
      'Le buste paga vengono inviate alla tua email';

  @override
  String get settings => 'Impostazioni';

  @override
  String get language => 'Lingua';

  @override
  String get english => 'Inglese';

  @override
  String get german => 'Tedesco';

  @override
  String get french => 'Francese';

  @override
  String get arabic => 'Arabo';

  @override
  String get luxembourgish => 'Lussemburghese';

  @override
  String get italian => 'Italiano';

  @override
  String get dutch => 'Olandese';

  @override
  String get swedish => 'Svedese';

  @override
  String get norwegian => 'Norvegese';

  @override
  String get danish => 'Danese';

  @override
  String get finnish => 'Finlandese';

  @override
  String get theme => 'Tema';

  @override
  String get lightMode => 'Modalità chiara';

  @override
  String get darkMode => 'Modalità scura';

  @override
  String get systemDefault => 'Predefinito di sistema';

  @override
  String get notifications => 'Notifiche';

  @override
  String get orderNotifications => 'Notifiche ordini';

  @override
  String get promotionalNotifications => 'Notifiche promozionali';

  @override
  String get soundEnabled => 'Suono attivato';

  @override
  String get vibrationEnabled => 'Vibrazione attivata';

  @override
  String get notificationSoundRepeats => 'Ripetizioni del suono di notifica';

  @override
  String notificationSoundRepeatsEnabledDesc(int count) {
    return 'Riproduce il suono del segnale $count volta/e per ogni notifica.';
  }

  @override
  String get notificationSoundRepeatsDisabledDesc =>
      'Attiva prima il suono per scegliere quante volte ripetere il segnale.';

  @override
  String get notificationSoundRepeatsPickerDesc =>
      'Scegli quante volte il suono del segnale deve ripetersi per ogni notifica.';

  @override
  String get notificationRepeatTime => '1 volta';

  @override
  String notificationRepeatTimes(int count) {
    return '$count volte';
  }

  @override
  String get noNotifications => 'Nessuna notifica ancora';

  @override
  String get noNotificationsDesc => 'Le tue notifiche appariranno qui';

  @override
  String get today => 'Oggi';

  @override
  String get yesterday => 'Ieri';

  @override
  String get earlier => 'Prima';

  @override
  String get markAllRead => 'Segna tutto come letto';

  @override
  String get clearAll => 'Cancella tutto';

  @override
  String get newOrderReceived => 'Nuovo ordine ricevuto';

  @override
  String get orderAcceptedNotif => 'Ordine accettato con successo';

  @override
  String get orderDeliveredNotif => 'Ordine consegnato con successo';

  @override
  String get earningsReceived => 'Guadagni ricevuti';

  @override
  String get weeklyReportReady => 'Report settimanale pronto';

  @override
  String get accountUpdated => 'Account aggiornato';

  @override
  String get account => 'Account';

  @override
  String get editProfile => 'Modifica profilo';

  @override
  String get currentAddress => 'Indirizzo attuale';

  @override
  String get editAddress => 'Modifica indirizzo';

  @override
  String get saveAddress => 'Salva indirizzo';

  @override
  String get noAddressAdded => 'Nessun indirizzo aggiunto';

  @override
  String get addressUpdatedSuccessfully => 'Indirizzo aggiornato con successo';

  @override
  String get failedToUpdateAddress => 'Aggiornamento indirizzo non riuscito';

  @override
  String get changePassword => 'Cambia password';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get termsOfService => 'Termini di servizio';

  @override
  String get helpSupport => 'Aiuto e supporto';

  @override
  String get contactUs => 'Contattaci';

  @override
  String get logout => 'Esci';

  @override
  String get logoutConfirm => 'Sei sicuro di voler uscire?';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountConfirm =>
      'Sei sicuro di voler eliminare il tuo account? Questa azione non può essere annullata.';

  @override
  String get networkError => 'Errore di rete. Controlla la tua connessione.';

  @override
  String get somethingWentWrong => 'Qualcosa è andato storto. Riprova.';

  @override
  String get sessionExpired => 'Sessione scaduta. Accedi di nuovo.';

  @override
  String get locationPermissionDenied => 'Permesso di localizzazione negato';

  @override
  String get enableLocationServices =>
      'Attiva i servizi di localizzazione per continuare';

  @override
  String version(String version) {
    return 'Versione $version';
  }

  @override
  String get goodMorning => 'Buongiorno';

  @override
  String get goodAfternoon => 'Buon pomeriggio';

  @override
  String get goodEvening => 'Buonasera';

  @override
  String get locationRequired => 'Posizione richiesta';

  @override
  String get enableLocationAccess =>
      'Attiva l\'accesso alla posizione per ricevere ordini.';

  @override
  String get enable => 'Attiva';

  @override
  String get pleaseEnableLocationInSettings =>
      'Attiva la posizione nelle impostazioni.';

  @override
  String get backgroundLocationTitle => 'Consenti posizione in background';

  @override
  String get backgroundLocationMessage =>
      'Per consentire a TaybGo di inviare la tua posizione quando l\'app è in background, apri le impostazioni e seleziona «Consenti sempre».';

  @override
  String get gpsDisabled => 'GPS disattivato';

  @override
  String get pleaseEnableGps => 'Attiva il GPS per ricevere ordini.';

  @override
  String get failedToUpdateStatus => 'Aggiornamento stato fallito';

  @override
  String get ok => 'OK';

  @override
  String get accountUnderReview => 'Account in revisione';

  @override
  String get accountBeingVerified =>
      'Il tuo account è in fase di verifica. Sarai notificato quando approvato.';

  @override
  String get receivingOrders => 'Ricezione ordini';

  @override
  String get goOnlineToStart => 'Vai online per iniziare';

  @override
  String get noRecentOrders => 'Nessun ordine recente';

  @override
  String get headToPickup => 'Vai al ritiro';

  @override
  String get onTheWay => 'In viaggio';

  @override
  String get atDelivery => 'Alla consegna';

  @override
  String get continueText => 'Continua';

  @override
  String get week => 'Settimana';

  @override
  String get month => 'Mese';

  @override
  String get avgPerOrder => 'Media/Ordine';

  @override
  String get allTime => 'Totale';

  @override
  String get noEarningsData => 'Nessun dato sui guadagni';

  @override
  String get completeOrdersToSeeEarnings =>
      'Completa ordini per vedere i tuoi guadagni';

  @override
  String get verified => 'Verificato';

  @override
  String get approved => 'Approvato';

  @override
  String joinedOn(Object date) {
    return 'Iscritto il $date';
  }

  @override
  String get driver => 'Autista';

  @override
  String get knowledgeBase => 'Base di conoscenza';

  @override
  String get searchForHelp => 'Cerca aiuto...';

  @override
  String get noArticlesFound => 'Nessun articolo trovato';

  @override
  String get tryDifferentSearch => 'Prova un termine di ricerca diverso';

  @override
  String get noCategoriesAvailable => 'Nessuna categoria disponibile';

  @override
  String articlesCount(int count) {
    return '$count articoli';
  }

  @override
  String get articleNotFound => 'Articolo non trovato';

  @override
  String get wasArticleHelpful => 'Questo articolo è stato utile?';

  @override
  String get thankYouFeedback => 'Grazie per il tuo feedback!';

  @override
  String get willImproveArticle => 'Lavoreremo per migliorare questo articolo.';

  @override
  String get relatedArticles => 'Articoli correlati';

  @override
  String get kbTip => 'Suggerimento';

  @override
  String get kbWarning => 'Attenzione';

  @override
  String get yes => 'Sì';

  @override
  String get no => 'No';

  @override
  String get article => 'Articolo';

  @override
  String get browseKnowledgeBase => 'Sfoglia la base di conoscenza';

  @override
  String sectionsCount(int count) {
    return '$count sezioni';
  }

  @override
  String minRead(int count) {
    return '$count min di lettura';
  }

  @override
  String get tourAccountUnderReviewTitle => 'Account in revisione';

  @override
  String get tourAccountUnderReviewDesc =>
      'Il tuo account è in fase di verifica. Puoi esplorare l\'app mentre attendi l\'approvazione.';

  @override
  String get tourGoOnlineTitle => 'Vai online per ricevere ordini';

  @override
  String get tourGoOnlineDesc =>
      'Attiva questo interruttore quando sei pronto ad accettare consegne. Puoi andare offline in qualsiasi momento.';

  @override
  String get tourDailyStatsTitle => 'Le tue statistiche giornaliere';

  @override
  String get tourDailyStatsDesc =>
      'Monitora i tuoi ordini, guadagni e valutazione qui. Le statistiche si aggiornano in tempo reale.';

  @override
  String get tourNewOrderTitle => 'Nuovo ordine ricevuto!';

  @override
  String get tourNewOrderDesc =>
      'Ecco come appaiono i nuovi ordini. Controlla ritiro, consegna, distanza e pagamento.';

  @override
  String get tourOrdersTabTitle => 'Scheda ordini';

  @override
  String get tourOrdersTabDesc => 'Passa tra ordini correnti e storico ordini.';

  @override
  String get tourTotalEarningsTitle => 'I tuoi guadagni totali';

  @override
  String get tourTotalEarningsDesc =>
      'Monitora tutti i tuoi guadagni qui — paga base, mance e bonus.';

  @override
  String get tourEarningsBreakdownTitle => 'Dettaglio guadagni';

  @override
  String get tourEarningsBreakdownDesc =>
      'Visualizza il totale ordini e i guadagni medi per ordine.';

  @override
  String get tourRouteDetailsTitle => 'Dettagli percorso';

  @override
  String get tourRouteDetailsDesc =>
      'Visualizza il percorso completo di ritiro e consegna con indirizzi, distanza e tempo stimato.';

  @override
  String get tourYourEarningsTitle => 'I tuoi guadagni';

  @override
  String get tourYourEarningsDesc =>
      'Visualizza il dettaglio completo del pagamento — costo di consegna, mancia e pagamento totale.';

  @override
  String get tourNavActionsTitle => 'Navigazione e azioni';

  @override
  String get tourNavActionsDesc =>
      'Naviga verso il ritiro/consegna o aggiorna lo stato dell\'ordine durante il percorso.';

  @override
  String get tourTurnByTurnTitle => 'Navigazione passo-passo';

  @override
  String get tourTurnByTurnDesc =>
      'Segui le indicazioni in tempo reale verso il punto di ritiro o consegna.';

  @override
  String get tourTripControlsTitle => 'Controlli viaggio';

  @override
  String get tourTripControlsDesc =>
      'Passa tra i percorsi di ritiro e consegna, visualizza dettagli destinazione e guadagni.';

  @override
  String get tourUpdateStatusTitle => 'Aggiorna stato';

  @override
  String get tourUpdateStatusDesc =>
      'Tocca per segnare le tappe chiave — In viaggio, Consegnato o Completato.';

  @override
  String get tourAppSettingsTitle => 'Impostazioni app';

  @override
  String get tourAppSettingsDesc =>
      'Cambia lingua, tema e accedi alla base di conoscenza per aiuto.';

  @override
  String get tourKnowledgeBaseTitle => 'Base di conoscenza';

  @override
  String get tourKnowledgeBaseDesc =>
      'Sfoglia guide passo-passo, suggerimenti e risposte alle domande frequenti.';

  @override
  String get tourSkipBtn => 'Salta';

  @override
  String get tourBackBtn => 'Indietro';

  @override
  String get tourNextBtn => 'Avanti';

  @override
  String get tourDoneBtn => 'Fatto';

  @override
  String get tourWelcomeTitle => 'Benvenuto su TaybGo!';

  @override
  String get tourWelcomeDesc =>
      'Fai un tour veloce per imparare a usare l\'app';

  @override
  String get tourSkipForNow => 'Salta per ora';

  @override
  String get tourStartBtn => 'Inizia il tour';

  @override
  String get tourCompleteTitle => 'Tour completato!';

  @override
  String get tourCompleteDesc =>
      'Sei pronto per iniziare ad accettare ordini e guadagnare con TaybGo!';

  @override
  String get tourBrowseKb => 'Sfoglia la base di conoscenza';

  @override
  String get tourGetStarted => 'Inizia';

  @override
  String get selectCountry => 'Seleziona paese';

  @override
  String get searchCountry => 'Cerca paese...';

  @override
  String get secure => 'Sicuro';

  @override
  String get wellSendVerificationCode => 'Ti invieremo un codice di verifica';

  @override
  String get byConsentTerms =>
      'Continuando, accetti i nostri Termini e Privacy';

  @override
  String get otpSentSuccessfully => 'Codice di verifica inviato con successo';

  @override
  String resendIn(int seconds) {
    return 'Reinvia tra ${seconds}s';
  }

  @override
  String get resendCode => 'Reinvia codice';

  @override
  String get verify => 'Verifica';

  @override
  String get tellUsAboutYourself => 'Parlaci di te';

  @override
  String get basicInfoSubtitle =>
      'Abbiamo bisogno di alcune informazioni di base per configurare il tuo account autista';

  @override
  String get enterYourFullName => 'Inserisci il tuo nome completo';

  @override
  String get notAvailable => 'Non disponibile';

  @override
  String get verifiedViaOtp => 'Verificato tramite OTP';

  @override
  String get selectYourVehicle => 'Seleziona il tuo veicolo';

  @override
  String get vehicleStepSubtitle =>
      'Scegli il tipo di veicolo che userai per le consegne';

  @override
  String get chooseYourServices => 'Scegli i tuoi servizi';

  @override
  String get servicesStepSubtitle =>
      'Seleziona i tipi di consegne che vuoi accettare';

  @override
  String get deliverFoodDesc => 'Consegna cibo dai ristoranti';

  @override
  String get deliverPackagesDesc => 'Consegna pacchi e pacchetti';

  @override
  String get transportPassengersDesc => 'Trasporta passeggeri';

  @override
  String get changeServiceLater =>
      'Puoi modificare le tue preferenze di servizio più tardi nelle impostazioni';

  @override
  String get back => 'Indietro';

  @override
  String get completeRegistration => 'Completa registrazione';

  @override
  String get pleaseEnterYourName => 'Inserisci il tuo nome';

  @override
  String get pleaseSelectService => 'Seleziona almeno un tipo di servizio';

  @override
  String get pleaseUploadDriversLicense => 'Carica la tua patente di guida';

  @override
  String get pleaseUploadNationalId => 'Carica il tuo documento d\'identità';

  @override
  String pleaseUploadDocument(Object documentName) {
    return 'Carica $documentName';
  }

  @override
  String get registrationFailed => 'Registrazione fallita. Riprova.';

  @override
  String get stepPersonal => 'Personale';

  @override
  String get stepVehicle => 'Veicolo';

  @override
  String get stepServices => 'Servizi';

  @override
  String applicationStepProgress(int current, int total) {
    return 'Passaggio $current di $total';
  }

  @override
  String applicationNextStep(String step) {
    return 'Avanti: $step';
  }

  @override
  String get ecoFriendlyOption => 'Opzione ecologica';

  @override
  String get fastAndAgile => 'Veloce e agile';

  @override
  String get mostVersatile => 'Il più versatile';

  @override
  String get largeDeliveries => 'Consegne grandi';

  @override
  String get deleteDataWarning =>
      'Questo eliminerà permanentemente tutti i tuoi dati inclusi profilo, valutazioni e storico ordini.';

  @override
  String get finalConfirmation => 'Conferma finale';

  @override
  String get finalDeleteWarning =>
      'Sei assolutamente sicuro? Questa azione è irreversibile e perderai tutti i tuoi dati.';

  @override
  String get deleteMyAccount => 'Elimina il mio account';

  @override
  String get deletingAccount => 'Eliminazione account...';

  @override
  String get accountDeletedSuccessfully => 'Account eliminato con successo';

  @override
  String failedToDeleteAccount(String error) {
    return 'Eliminazione account fallita: $error';
  }

  @override
  String get justNow => 'Proprio ora';

  @override
  String minutesAgo(int minutes) {
    return '${minutes}m fa';
  }

  @override
  String hoursAgo(int hours) {
    return '${hours}h fa';
  }

  @override
  String daysAgo(int days) {
    return '${days}g fa';
  }

  @override
  String get clearAllNotificationsConfirm =>
      'Sei sicuro di voler cancellare tutte le notifiche?';

  @override
  String get failedToLoadNotifications => 'Caricamento notifiche fallito';

  @override
  String get calculatingRoute => 'Calcolo percorso...';

  @override
  String get orderNotFound => 'Ordine non trovato';

  @override
  String get goBack => 'Torna indietro';

  @override
  String get gpsUnavailableTapRetry =>
      'GPS non disponibile. Tocca per riprovare.';

  @override
  String get googleMaps => 'Google Maps';

  @override
  String get fetchingLocation => 'Rilevamento posizione...';

  @override
  String secondsAgo(int seconds) {
    return '${seconds}s fa';
  }

  @override
  String get subtotal => 'Subtotale';

  @override
  String get orderType => 'Tipo';

  @override
  String get created => 'Creato';

  @override
  String get accepted => 'Accettato';

  @override
  String get completed => 'Completato';

  @override
  String get orderPaid => 'Pagato';

  @override
  String get orderPaidDescription => 'Nessun incasso necessario';

  @override
  String get collectCash => 'Incassa contante';

  @override
  String get collectCashReminder =>
      'Ricorda di riscuotere il pagamento dal cliente';

  @override
  String collectCashAmountReminder(String amount) {
    return 'Incassa $amount dal cliente prima di completare.';
  }

  @override
  String get locationPermissionLostWhileOnline =>
      'L\'accesso alla posizione è disabilitato. Non riceverai ordini finché non sarà abilitato.';

  @override
  String get batteryOptimizationTitle => 'Disattiva ottimizzazione batteria';

  @override
  String get batteryOptimizationMessage =>
      'Per mantenere attiva la posizione in tempo reale in background, imposta TaybGo Driver su utilizzo della batteria senza restrizioni nelle impostazioni Android.';

  @override
  String get batteryOptimizationBannerMessage =>
      'L\'ottimizzazione della batteria può mettere in pausa la posizione in tempo reale mentre sei online. Imposta TaybGo Driver su utilizzo della batteria senza restrizioni.';

  @override
  String get profileUpdatedSuccessfully => 'Profilo aggiornato con successo';

  @override
  String get failedToUpdateProfile => 'Aggiornamento profilo fallito';

  @override
  String get supportTickets => 'Ticket di supporto';

  @override
  String get supportFilterAll => 'Tutti';

  @override
  String get supportFilterOpen => 'Aperto';

  @override
  String get supportFilterInProgress => 'In corso';

  @override
  String get supportFilterClosed => 'Chiuso';

  @override
  String get supportStatusOpen => 'Aperto';

  @override
  String get supportStatusInProgress => 'In corso';

  @override
  String get supportStatusClosed => 'Chiuso';

  @override
  String get supportPriorityLow => 'Bassa';

  @override
  String get supportPriorityMedium => 'Media';

  @override
  String get supportPriorityHigh => 'Alta';

  @override
  String get supportNoTickets => 'Nessun ticket ancora';

  @override
  String get supportNoTicketsDesc => 'Crea un ticket se hai bisogno di aiuto';

  @override
  String get supportCreateTicket => 'Crea ticket';

  @override
  String get supportTicketCreated => 'Ticket creato con successo';

  @override
  String get supportRelatedOrder => 'Ordine correlato';

  @override
  String get supportSubject => 'Oggetto';

  @override
  String get supportSubjectHint => 'Breve descrizione del tuo problema';

  @override
  String get supportSubjectRequired => 'L\'oggetto è obbligatorio';

  @override
  String get supportMessage => 'Messaggio';

  @override
  String get supportMessageHint => 'Descrivi il tuo problema in dettaglio...';

  @override
  String get supportMessageRequired => 'Il messaggio è obbligatorio';

  @override
  String get supportSubmitTicket => 'Invia ticket';

  @override
  String get supportSelectOrder => 'Seleziona un ordine (opzionale)';

  @override
  String get supportNoOrder => 'Nessun ordine specifico';

  @override
  String get supportTicketDetail => 'Dettaglio ticket';

  @override
  String get supportNoMessages => 'Nessun messaggio ancora';

  @override
  String get supportTypeMessage => 'Scrivi un messaggio...';

  @override
  String get supportTicketClosed => 'Questo ticket è chiuso';

  @override
  String get enterAge => 'Seleziona la tua data di nascita';

  @override
  String get carSize => 'Classe veicolo';

  @override
  String get selectCarSize => 'Seleziona classe veicolo';

  @override
  String get carSizeX => 'Standard (X)';

  @override
  String get carSizeComfort => 'Comfort';

  @override
  String get carSizeXL => 'XL';

  @override
  String get carSizeBlack => 'Black';

  @override
  String get vehicleMake => 'Marca del veicolo';

  @override
  String get enterVehicleMake => 'es. Toyota, Fiat';

  @override
  String get enterVehicleModel => 'es. Corolla, Panda';

  @override
  String get enterVehiclePlateNumber => 'es. AB 123 CD';

  @override
  String get enterVehicleColor => 'es. Bianco, Nero';

  @override
  String get enterVehicleYear => 'es. 2020';

  @override
  String get selectVehicleYear => 'Seleziona anno veicolo';

  @override
  String get vehicleDetailsTitle => 'Dettagli veicolo';

  @override
  String get vehicleDetailsSubtitle => 'Parlaci del tuo veicolo';

  @override
  String get stepDetails => 'Dettagli';

  @override
  String get stepDocuments => 'Documenti';

  @override
  String get documentsTitle => 'Carica documenti';

  @override
  String get documentsSubtitle =>
      'Carica tutti i documenti richiesti per completare la candidatura';

  @override
  String get tapToUpload => 'Tocca per caricare';

  @override
  String get uploadingFile => 'Caricamento...';

  @override
  String get uploadFailed => 'Caricamento non riuscito. Tocca per riprovare.';

  @override
  String get uploaded => 'Caricato';

  @override
  String get changePhoto => 'Cambia';

  @override
  String get camera => 'Fotocamera';

  @override
  String get gallery => 'Galleria';

  @override
  String get file => 'File';

  @override
  String get pleaseEnterAge => 'Seleziona la tua data di nascita';

  @override
  String get invalidAge => 'I driver devono avere tra 18 e 80 anni';

  @override
  String get pleaseSelectCarSize => 'Seleziona una classe di veicolo';

  @override
  String get pleaseEnterPlateNumber => 'Inserisci il numero di targa';

  @override
  String get pleaseEnterVehicleColor => 'Inserisci il colore del veicolo';

  @override
  String get pleaseEnterVehicleMake => 'Inserisci la marca del veicolo';

  @override
  String get pleaseEnterVehicleModel => 'Inserisci il modello del veicolo';

  @override
  String get pleaseEnterVehicleYear => 'Inserisci l\'anno del veicolo';

  @override
  String get invalidVehicleYear => 'Seleziona un anno valido';

  @override
  String get dropOrder => 'Rilascia ordine';

  @override
  String get dropOrderDescription =>
      'Rimetti questo ordine accettato in assegnazione per un altro autista.';

  @override
  String get dropOrderConfirmation =>
      'Vuoi davvero rilasciare questo ordine? Verrà rimosso dai tuoi ordini attivi.';

  @override
  String get dropOrderWarning =>
      'Questa azione è disponibile solo prima del ritiro.';

  @override
  String get keepOrder => 'Mantieni ordine';

  @override
  String get orderDroppedSuccessfully => 'Ordine rimesso in assegnazione';

  @override
  String get failedToDropOrder => 'Impossibile rilasciare l\'ordine. Riprova.';

  @override
  String get orderAlreadyTaken =>
      'Questo ordine è già stato preso da un altro driver';

  @override
  String get orderSuggestionExpired => 'Questa proposta d\'ordine è scaduta';

  @override
  String get failedToAcceptOrder => 'Impossibile accettare l\'ordine. Riprova.';

  @override
  String get failedToRejectOrder => 'Impossibile rifiutare l\'ordine';

  @override
  String get changelog => 'Registro modifiche';

  @override
  String get changelogTitle => 'Novità';

  @override
  String get changelogSubtitle =>
      'Scopri rapidamente gli ultimi miglioramenti di TaybGo Driver.';

  @override
  String get changelogCurrent => 'Attuale';

  @override
  String get changelogBuild => 'Build';

  @override
  String get changelogReleased => 'Rilasciata';

  @override
  String get changelogReleaseNotes => 'Note di rilascio';

  @override
  String get changelogHighlights => 'Punti salienti';

  @override
  String get changelogFixes => 'Correzioni';

  @override
  String get changelogImprovements => 'Miglioramenti';

  @override
  String get changelogStability => 'Stabilità';

  @override
  String get changelogPlatform => 'Piattaforma';

  @override
  String get changelogRelease => 'Rilascio';

  @override
  String get changelogDateAug24 => '24 agosto 2026';

  @override
  String get changelogVersion101618WebPlaces =>
      'Il completamento automatico indirizzi sul web ora utilizza Google Maps JavaScript API con compatibilità estesa.';

  @override
  String get changelogVersion101618AddressConfig =>
      'Configurazione Google Places centralizzata tramite l\'ambiente di build senza duplicare la chiave nel codice.';

  @override
  String get changelogVersion101618ReleaseGuard =>
      'Le build release Android bloccano configurazioni Places mancanti o errate.';

  @override
  String get changelogVersion101618Release =>
      'Rilasciata versione TaybGo Driver 1.0.16+18.';

  @override
  String get changelogVersion101517Authentication =>
      'L\'accesso segue ora la policy backend live utilizzando password o OTP.';

  @override
  String get changelogVersion101517Password =>
      'Aggiunto accesso sicuro con password per driver mantenendo il supporto OTP.';

  @override
  String get changelogVersion101517Updates =>
      'Aggiunta schermata di aggiornamento obbligatorio per versioni non supportate.';

  @override
  String get changelogVersion101517Legal =>
      'I link legali provengono ora dalla configurazione pubblica dell\'app.';

  @override
  String get changelogVersion101517Reliability =>
      'Migliorata gestione errori, timeout di avvio, validazione e layout su schermi piccoli.';

  @override
  String get changelogVersion101517Release =>
      'Rilasciata versione TaybGo Driver 1.0.15+17.';

  @override
  String get changelogDateAug20 => '20 agosto 2026';

  @override
  String get changelogVersion101416ApplicationFlow =>
      'Candidatura driver riprogettata in cinque passaggi chiari con validazione immediata.';

  @override
  String get changelogVersion101416Address =>
      'Inserimento indirizzo obbligatorio tramite Google Places con coordinate complete.';

  @override
  String get changelogVersion101416ProfileAddress =>
      'Modifica profilo mostra l\'indirizzo salvato con accesso diretto all\'editor Google Places.';

  @override
  String get changelogVersion101416Vehicle =>
      'Ripristinati i dettagli completi del veicolo e il selettore anno dal 1960.';

  @override
  String get changelogVersion101416Documents =>
      'Migliorata presentazione dei documenti richiesti, caricamenti ed errori.';

  @override
  String get changelogVersion101416DriverFee =>
      'Gli ordini in arrivo mostrano il compenso autista e l\'eventuale importo in contanti da incassare.';

  @override
  String get changelogVersion101416OrderTypes =>
      'Esperienze dedicate Cibo, Spedizioni e Taxi con tutti i dettagli richiesti.';

  @override
  String get changelogVersion101416History =>
      'Aggiunti filtri Cibo, Spedizioni e Taxi nello storico ordini.';

  @override
  String get changelogVersion101416Earnings =>
      'Riepiloghi collegati ai guadagni reali con filtri per data e tipologia.';

  @override
  String get changelogVersion101416Reliability =>
      'Migliorato aggiornamento ordini attivi e gestione degli stati API.';

  @override
  String get changelogVersion101416Release =>
      'Rilasciata versione app autista 1.0.14+16.';

  @override
  String get changelogDateAug9 => '9 agosto 2026';

  @override
  String get changelogDateAug11 => '11 agosto 2026';

  @override
  String get changelogVersion1013Address =>
      'Aggiunti indirizzi strutturati opzionali per i conducenti, con coordinate e dettagli completi, durante la registrazione e la modifica del profilo.';

  @override
  String get changelogVersion1013Status =>
      'Gli aggiornamenti del solo indirizzo usano ora richieste PATCH parziali e mantengono lo stato del conducente approvato.';

  @override
  String get changelogVersion1013Release =>
      'Pubblicata l’app del conducente versione 1.0.13+15.';

  @override
  String get changelogDateMay31 => '31 maggio 2026';

  @override
  String get changelogDateMay24 => '24 maggio 2026';

  @override
  String get changelogDateMay13 => '13 maggio 2026';

  @override
  String get changelogDateMay11 => '11 maggio 2026';

  @override
  String get changelogCurrentTaxi =>
      'La selezione del servizio taxi è stata limitata agli autisti di auto e gli autisti in bicicletta non possono più attivarlo durante la registrazione o la modifica del profilo.';

  @override
  String get changelogVersion1113Upload =>
      'Abbiamo ridotto l\'uso della memoria durante i caricamenti web per rendere più affidabile il caricamento dei documenti sui dispositivi meno potenti.';

  @override
  String get changelogCurrentChangelog =>
      'Nel Profilo è stato aggiunto un registro modifiche localizzato e apribile, con cronologia delle versioni, numeri build, date e note di rilascio.';

  @override
  String get changelogVersion1113Version =>
      'La versione dell\'app e la data di rilascio sono ora visibili nella schermata di accesso e nella schermata iniziale web.';

  @override
  String get changelogCurrentRelease =>
      'L\'app è stata aggiornata alla versione 1.0.12+14 con gli ultimi miglioramenti per gli autisti.';

  @override
  String get changelogVersion1113Release =>
      'La build del Play Store è stata aggiornata alla versione 1.0.11+13 (codice versione 13).';

  @override
  String get changelogVersion1112Release =>
      'L\'app per autisti è stata rilasciata nella versione 1.0.11+12 e i relativi metadati di rilascio sono stati registrati.';

  @override
  String get changelogVersion1011Documents =>
      'Aggiunta la convalida dei documenti obbligatori per gli autisti di auto.';

  @override
  String get changelogVersion1011Uploads =>
      'I documenti obbligatori sono indicati più chiaramente ed è stata migliorata la gestione dello stato di caricamento.';

  @override
  String get changelogVersion1011Feedback =>
      'Migliorati la convalida e i messaggi di errore durante il salvataggio delle modifiche al profilo.';

  @override
  String get changelogVersion1011Release =>
      'L\'app per autisti è stata rilasciata nella versione 1.0.10+11.';

  @override
  String get changelogVersion0910Crashlytics =>
      'Aggiunta la segnalazione Crashlytics degli errori irreversibili nelle build di rilascio.';

  @override
  String get changelogVersion0910Notifications =>
      'Migliorati il ciclo di vita delle notifiche, la deduplicazione e la gestione delle notifiche degli ordini.';

  @override
  String get changelogVersion0910Platform =>
      'Aggiornata la configurazione di rilascio per Android, iOS, macOS e web con flavor di sviluppo e produzione.';

  @override
  String get changelogVersion0910Release =>
      'L\'app per autisti è stata rilasciata nella versione 1.0.9+10.';

  @override
  String get notificationsAllRead => 'Tutte lette';

  @override
  String notificationsNewCount(String count) {
    return '$count nuove';
  }

  @override
  String notificationsUnreadCount(int count) {
    return '$count notifiche non lette';
  }

  @override
  String get enterYourEmail => 'Inserisci il tuo indirizzo e-mail';

  @override
  String get pleaseEnterYourEmail => 'Inserisci il tuo indirizzo e-mail';

  @override
  String get pleaseEnterValidEmail => 'Inserisci un indirizzo e-mail valido';

  @override
  String get emailRequiredTitle => 'Aggiungi il tuo indirizzo e-mail';

  @override
  String get emailRequiredMessage =>
      'Un indirizzo e-mail valido è ora obbligatorio per tutti gli autisti TaybGo. Aggiungi la tua e-mail per continuare.';

  @override
  String get saveEmail => 'Salva e-mail';

  @override
  String get cashToCollect => 'Contanti da incassare';

  @override
  String cashToCollectAmount(String amount) {
    return 'Contanti da incassare: $amount';
  }

  @override
  String get paidViaGiftCard => 'Pagato con carta regalo';

  @override
  String get paidInFullViaWallet => 'Pagato tramite wallet regalo';

  @override
  String get ordersWillAppearHere => 'I tuoi ordini appariranno qui';

  @override
  String get improveLiveLocationTitle => 'Migliora la posizione in tempo reale';

  @override
  String improveLiveLocationMessage(String permission) {
    return 'Ora sei online. Per un abbinamento e tracciamento ottimali, imposta l’accesso alla posizione su \"$permission\".';
  }

  @override
  String get locationPermissionAlways => 'Sempre';

  @override
  String get locationPermissionAllowAllTime => 'Consenti sempre';

  @override
  String get improveLiveLocationStepsIos =>
      'Apri Impostazioni, scegli Posizione, quindi seleziona Sempre.';

  @override
  String get improveLiveLocationStepsAndroid =>
      'Apri Impostazioni app, Autorizzazioni > Posizione, quindi seleziona Consenti sempre.';

  @override
  String get later => 'Più tardi';

  @override
  String get openSettings => 'Apri impostazioni';

  @override
  String get pendingApprovalWhatHappensNext => 'Cosa succede dopo';

  @override
  String get pendingApprovalStepReview => 'Esaminiamo la tua candidatura';

  @override
  String get pendingApprovalStepNotified =>
      'Ricevi una notifica all\'approvazione';

  @override
  String get pendingApprovalStepStartEarning =>
      'Inizia a guadagnare con le consegne';

  @override
  String get selectLanguage => 'Seleziona lingua';

  @override
  String get orderIdCopied => 'ID ordine copiato';

  @override
  String get adminSupport => 'Supporto Admin';

  @override
  String get navTurnLeft => 'Gira a sinistra';

  @override
  String get navTurnRight => 'Gira a destra';

  @override
  String get navSlightLeft => 'Leggermente a sinistra';

  @override
  String get navSlightRight => 'Leggermente a destra';

  @override
  String navTurnDirection(String direction) {
    return 'Svolta ($direction)';
  }

  @override
  String get navContinueStraight => 'Prosegui dritto';

  @override
  String get navEnterRoundabout => 'Entra nella rotonda';

  @override
  String get navArriveAtDestination => 'Arrivato a destinazione';

  @override
  String get navHeadTowards => 'Procedi verso';

  @override
  String get navContinue => 'Continua';

  @override
  String navOntoRoad(String instruction, String roadName) {
    return '$instruction su $roadName';
  }

  @override
  String get navHeadTowardsDestination => 'Procedi verso la destinazione';

  @override
  String get couldNotGetLocation => 'Impossibile ottenere la posizione';

  @override
  String get navDemoInstruction => 'Gira a destra su Main Street';

  @override
  String get generalMarket => 'Mercato generale';

  @override
  String get orderUpdatedByStoreTitle => 'Ordine aggiornato dal negozio';

  @override
  String orderUpdatedByStoreCashNotice(String amount) {
    return 'Questo ordine è stato aggiornato dal negozio prima del ritiro. Incassa $amount dal cliente.';
  }

  @override
  String get newOfferAvailableBanner => 'Nuova offerta di consegna disponibile';

  @override
  String get viewOffer => 'Vedi';

  @override
  String get changelogDateDec2 => '2 dicembre 2026';

  @override
  String get changelogDateOct17 => '17 ottobre 2026';

  @override
  String get changelogDateOct14 => '14 ottobre 2026';

  @override
  String get changelogVersion101923EmailGate =>
      'E-mail valida obbligatoria durante la candidatura e modifica profilo, protetta da un blocco obbligatorio su schede e rotte standalone.';

  @override
  String get changelogVersion101923SplitAndMarket =>
      'Aggiunti badge Mercato generale, importo in contanti da incassare dopo wallet/buono regalo, avvisi di modifica prezzo venditore, azioni di consegna confermate e guadagni tariffa + mancia sincronizzati.';

  @override
  String get changelogVersion101923Notifications =>
      'Aggiunto aggiornamento live delle notifiche e navigazione al tocco per ordini, offerte di consegna, verifiche autista e ticket di supporto.';

  @override
  String get changelogVersion101923NavigationUx =>
      'Aggiunti fallback sicuri per il ritorno, istruzioni di svolta localizzate per manovra, accesso supporto reattivo in attesa di approvazione e spaziatura compatibile RTL.';

  @override
  String get changelogVersion101923Translations =>
      'Raggiunta la parità di traduzione al 100% su tutte le 11 lingue supportate per l’autista.';

  @override
  String get changelogVersion101923Release =>
      'Rilasciato TaybGo Driver versione 1.0.19+23.';

  @override
  String get changelogVersion101822Euros =>
      'Mostrati gli euro in modo coerente su home, articoli e totali ordine, tariffe di consegna, mance, riepiloghi guadagni e profilo.';

  @override
  String get changelogVersion101822Release =>
      'Rilasciato TaybGo Driver versione 1.0.18+22.';

  @override
  String get changelogVersion101721Inbox =>
      'Aggiunto badge live delle notifiche non lette, sincronizzazione persistente dello stato letto, pulizia unificata al logout e preferenze audio.';

  @override
  String get changelogVersion101721Release =>
      'Rilasciato TaybGo Driver versione 1.0.17+21.';

  @override
  String legalConsentLabel(String terms, String privacy) {
    return 'Accetto i $terms e l\'$privacy.';
  }

  @override
  String get legalConsentRequired =>
      'Accetta i Termini di servizio e l\'Informativa sulla privacy per continuare.';
}
