// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'TaybGo سائق';

  @override
  String get welcome => 'مرحباً';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get next => 'التالي';

  @override
  String get skip => 'تخطي';

  @override
  String get done => 'تم';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get save => 'حفظ';

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get loading => 'جاري التحميل...';

  @override
  String get error => 'خطأ';

  @override
  String get success => 'نجح';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get or => 'أو';

  @override
  String get onboardingTitle1 => 'ابدأ الكسب اليوم';

  @override
  String get onboardingDesc1 =>
      'انضم إلى آلاف السائقين الذين يكسبون وفق جدولهم الخاص';

  @override
  String get onboardingTitle2 => 'قبول الطلبات بسهولة';

  @override
  String get onboardingDesc2 =>
      'احصل على إشعار بالطلبات الجديدة واقبلها بنقرة واحدة';

  @override
  String get onboardingTitle3 => 'تنقل وتوصيل';

  @override
  String get onboardingDesc3 =>
      'الملاحة المدمجة تساعدك على الوصول إلى الوجهات بشكل أسرع';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get enterPhoneNumber => 'أدخل رقم هاتفك';

  @override
  String get phoneHint => '+49 123 456 7890';

  @override
  String get sendOtp => 'إرسال رمز التحقق';

  @override
  String get verifyOtp => 'التحقق من الرمز';

  @override
  String get enterOtp => 'أدخل الرمز الذي أرسلناه إلى';

  @override
  String get resendOtp => 'إعادة إرسال الرمز';

  @override
  String resendOtpIn(int seconds) {
    return 'إعادة إرسال الرمز في $seconds ث';
  }

  @override
  String get invalidOtp => 'رمز التحقق غير صحيح';

  @override
  String get invalidCredentials => 'رقم الهاتف أو كلمة المرور غير صحيحة.';

  @override
  String get otpSent => 'تم إرسال رمز التحقق';

  @override
  String get errorsAuthPhoneAlreadyRegistered => 'هذا الرقم مسجل بالفعل.';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get enterEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get signUpWithApple => 'التسجيل باستخدام Apple';

  @override
  String get signUpWithGoogle => 'التسجيل باستخدام Google';

  @override
  String get forgotPassword => 'نسيت كلمة المرور';

  @override
  String get password => 'كلمة المرور';

  @override
  String get enterPassword => 'أدخل كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get passwordRequiredForDriver =>
      'تسجيل الدخول بكلمة المرور مطلوب لحسابات السائقين.';

  @override
  String get checkingSignInMethod => 'جارٍ التحقق من طريقة تسجيل الدخول…';

  @override
  String get configFallback =>
      'تعذر تحديث إعدادات تسجيل الدخول. يتم استخدام تسجيل الدخول بكلمة المرور.';

  @override
  String get updateRequiredTitle => 'التحديث مطلوب';

  @override
  String get updateRequiredMessage =>
      'قم بتثبيت أحدث إصدار من TaybGo Driver للمتابعة.';

  @override
  String latestVersionLabel(String version) {
    return 'أحدث إصدار: $version';
  }

  @override
  String get updateNow => 'حدّث الآن';

  @override
  String get checkAgain => 'تحقق مجددًا';

  @override
  String get invalidUpdateUrl =>
      'رابط التحديث غير متاح. يرجى المحاولة مرة أخرى.';

  @override
  String get couldNotOpenLink => 'تعذر فتح هذا الرابط.';

  @override
  String get driverApplication => 'طلب السائق';

  @override
  String get personalInfo => 'المعلومات الشخصية';

  @override
  String get vehicleInfo => 'معلومات المركبة';

  @override
  String get documents => 'الوثائق';

  @override
  String get otherDocuments => 'وثائق أخرى';

  @override
  String get reviewSubmit => 'المراجعة والإرسال';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get age => 'تاريخ الميلاد';

  @override
  String get dateOfBirth => 'تاريخ الميلاد';

  @override
  String get address => 'العنوان';

  @override
  String get addressStepTitle => 'العنوان المحفوظ';

  @override
  String get addressStepSubtitle => 'أضف عنواناً اختيارياً إلى ملف السائق.';

  @override
  String get addressOptionalSubtitle =>
      'اختياري. إذا أضفت عنواناً، أكمل الحقول المطلوبة.';

  @override
  String get addressRequired => 'يرجى البحث عن عنوانك وتحديده.';

  @override
  String get searchForAddress => 'ابحث عن عنوانك';

  @override
  String get searchAddressHint => 'ابدأ بكتابة اسم الشارع أو المبنى أو المكان';

  @override
  String get addressSelected => 'تم تحديد العنوان';

  @override
  String get addressDetails => 'تفاصيل العنوان';

  @override
  String get addressSearchUnavailable =>
      'البحث عن العناوين غير مهيأ لهذا الإصدار.';

  @override
  String get addressSearchError =>
      'تعذر تحميل نتائج العناوين. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get noAddressResults =>
      'لم يتم العثور على عناوين مطابقة. جرّب إضافة المدينة أو الرمز البريدي.';

  @override
  String get selectAddressSuggestion => 'يرجى اختيار عنوان من اقتراحات Google.';

  @override
  String get addressCoordinatesMissing =>
      'تنقص هذه النتيجة بيانات الموقع. يرجى اختيار عنوان آخر.';

  @override
  String get clearAddress => 'مسح العنوان';

  @override
  String get addressLabel => 'اسم العنوان';

  @override
  String get addressLabelHint => 'مثال: المنزل';

  @override
  String get fullAddress => 'العنوان الكامل';

  @override
  String get fullAddressHint => 'مثال: شارع الملك 12، الرياض';

  @override
  String get latitude => 'خط العرض';

  @override
  String get latitudeHint => 'مثال: 24.713600';

  @override
  String get longitude => 'خط الطول';

  @override
  String get longitudeHint => 'مثال: 46.675300';

  @override
  String get useCurrentLocation => 'استخدام الموقع الحالي';

  @override
  String get streetName => 'اسم الشارع';

  @override
  String get streetNameHint => 'مثال: شارع الملك';

  @override
  String get houseNumber => 'رقم المنزل';

  @override
  String get houseNumberHint => 'مثال: 12';

  @override
  String get city => 'المدينة';

  @override
  String get cityHint => 'مثال: الرياض';

  @override
  String get postalCode => 'الرمز البريدي';

  @override
  String get postalCodeHint => 'مثال: 12345';

  @override
  String get country => 'الدولة';

  @override
  String get countryHint => 'مثال: SA';

  @override
  String get addressRequiredFields =>
      'اسم العنوان وخط العرض وخط الطول والعنوان الكامل مطلوبة معاً.';

  @override
  String get invalidLatitude => 'أدخل خط عرض صحيحاً بين -90 و90.';

  @override
  String get invalidLongitude => 'أدخل خط طول صحيحاً بين -180 و180.';

  @override
  String get locationFetchFailed => 'تعذر تحديد موقعك الحالي.';

  @override
  String get vehicleType => 'نوع المركبة';

  @override
  String get selectVehicleType => 'اختر نوع المركبة';

  @override
  String get car => 'سيارة';

  @override
  String get van => 'شاحنة صغيرة';

  @override
  String get motorcycle => 'دراجة نارية';

  @override
  String get bicycle => 'دراجة هوائية';

  @override
  String get scooter => 'سكوتر';

  @override
  String get licensePlate => 'لوحة الترخيص';

  @override
  String get vehicleModel => 'موديل المركبة';

  @override
  String get vehicleYear => 'سنة المركبة';

  @override
  String get vehicleColor => 'لون المركبة';

  @override
  String get serviceType => 'نوع الخدمة';

  @override
  String get selectServiceType => 'ما الخدمات التي ستقدمها؟';

  @override
  String get foodDelivery => 'توصيل الطعام';

  @override
  String get shipping => 'الشحن';

  @override
  String get taxi => 'تاكسي';

  @override
  String get foodOrder => 'طلب طعام';

  @override
  String get shippingOrder => 'طلب شحن';

  @override
  String get taxiRide => 'رحلة تاكسي';

  @override
  String get allOrders => 'الكل';

  @override
  String get uploadDocuments => 'رفع الوثائق';

  @override
  String get driversLicense => 'رخصة القيادة';

  @override
  String get nationalId => 'الهوية الوطنية';

  @override
  String get healthInsuranceDocument => 'وثيقة التأمين الصحي';

  @override
  String get addressDocument => 'وثيقة العنوان';

  @override
  String get bankDocument => 'الوثيقة البنكية';

  @override
  String get vehicleRegistration => 'تسجيل المركبة';

  @override
  String get insurance => 'التأمين';

  @override
  String get profilePhoto => 'صورة الملف الشخصي';

  @override
  String get uploadPhoto => 'رفع صورة';

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get chooseFromGallery => 'اختيار من المعرض';

  @override
  String get submitApplication => 'إرسال الطلب';

  @override
  String get applicationSubmitted => 'تم إرسال الطلب';

  @override
  String get applicationPending => 'طلبك قيد المراجعة';

  @override
  String get applicationApproved => 'تمت الموافقة على الطلب';

  @override
  String get applicationRejected => 'تم رفض الطلب';

  @override
  String get pendingApprovalMessage =>
      'نحن نراجع وثائقك. عادة ما يستغرق هذا 24-48 ساعة.';

  @override
  String get vehicleChangeWarningTitle =>
      'تعديل بيانات المركبة يحتاج إلى موافقة';

  @override
  String get vehicleChangeWarningMessage =>
      'سيؤدي تغيير بيانات المركبة إلى وضع حسابك قيد الإيقاف حتى تقوم الإدارة بمراجعة التحديث والموافقة عليه.';

  @override
  String get vehicleChangeWarningNote =>
      'لن تتمكن من الاتصال أو استقبال طلبات جديدة أثناء فترة المراجعة.';

  @override
  String get vehicleChangeWarningConfirm => 'تأكيد وحفظ';

  @override
  String get home => 'الرئيسية';

  @override
  String get orders => 'الطلبات';

  @override
  String get recentOrders => 'الطلبات الأخيرة';

  @override
  String get earnings => 'الأرباح';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get search => 'بحث';

  @override
  String get online => 'متصل';

  @override
  String get offline => 'غير متصل';

  @override
  String get goOnline => 'الاتصال';

  @override
  String get goOffline => 'قطع الاتصال';

  @override
  String get tapToGoOnline => 'انقر للاتصال';

  @override
  String get tapToGoOffline => 'انقر لقطع الاتصال';

  @override
  String get youAreOnline => 'أنت متصل وجاهز لاستقبال الطلبات';

  @override
  String get youAreOffline => 'أنت غير متصل. اتصل لاستقبال الطلبات';

  @override
  String get newOrder => 'طلب جديد';

  @override
  String get newOrderTitle => 'طلب جديد!';

  @override
  String get newOrderSubtitle => 'اقبل قبل انتهاء الوقت';

  @override
  String get orderDetails => 'تفاصيل الطلب';

  @override
  String get navigate => 'التنقل';

  @override
  String get details => 'التفاصيل';

  @override
  String get acceptOrder => 'قبول الطلب';

  @override
  String get rejectOrder => 'رفض الطلب';

  @override
  String get accept => 'قبول';

  @override
  String get reject => 'رفض';

  @override
  String acceptIn(int seconds) {
    return 'قبول في $seconds ث';
  }

  @override
  String get orderAccepted => 'تم قبول الطلب';

  @override
  String get items => 'العناصر';

  @override
  String get time => 'الوقت';

  @override
  String get orderRejected => 'تم رفض الطلب';

  @override
  String get orderCompleted => 'تم إكمال الطلب';

  @override
  String get orderCancelled => 'تم إلغاء الطلب';

  @override
  String get pending => 'قيد الانتظار';

  @override
  String get searchingForDriver => 'جاري البحث عن سائق';

  @override
  String get driverNotificationSent => 'تم إرسال إشعار للسائق';

  @override
  String get rejected => 'مرفوض';

  @override
  String get cancelled => 'ملغى';

  @override
  String get delivered => 'تم التسليم';

  @override
  String get expired => 'منتهي الصلاحية';

  @override
  String get restaurantDelivered => 'تم التسليم من المطعم';

  @override
  String get pickup => 'الاستلام';

  @override
  String get dropoff => 'التسليم';

  @override
  String get pickupLocation => 'موقع الاستلام';

  @override
  String get dropoffLocation => 'موقع التسليم';

  @override
  String get route => 'المسار';

  @override
  String get inProgress => 'قيد التنفيذ';

  @override
  String get headingToPickup => 'في الطريق إلى موقع الاستلام';

  @override
  String get headingToDropoff => 'في الطريق إلى موقع التسليم';

  @override
  String get atPickupLocation => 'في موقع الاستلام';

  @override
  String get atDropoffLocation => 'في موقع التسليم';

  @override
  String get orderId => 'رقم الطلب';

  @override
  String get customer => 'العميل';

  @override
  String get itemsOrdered => 'العناصر';

  @override
  String get callCustomer => 'الاتصال بالعميل';

  @override
  String get distance => 'المسافة';

  @override
  String get estimatedTime => 'الوقت المقدر';

  @override
  String get yourDistanceTo => 'المسافة إلى';

  @override
  String get km => 'كم';

  @override
  String get min => 'دقيقة';

  @override
  String get startNavigation => 'بدء الملاحة';

  @override
  String get arrivedAtPickup => 'وصلت إلى موقع الاستلام';

  @override
  String get startDelivery => 'بدء التوصيل';

  @override
  String get arrivedAtDropoff => 'وصلت إلى موقع التسليم';

  @override
  String get completeOrder => 'إكمال الطلب';

  @override
  String get markAsDelivered => 'تحديد كمسلم';

  @override
  String get acceptOrderConfirmation => 'هل أنت متأكد أنك تريد قبول هذا الطلب؟';

  @override
  String get rejectOrderConfirmation => 'هل أنت متأكد أنك تريد رفض هذا الطلب؟';

  @override
  String get startDeliveryConfirmation =>
      'تأكيد أنك قد استلمت الطلب وبدأت التوصيل؟';

  @override
  String get arrivedAtDropoffConfirmation => 'تأكيد أنك وصلت إلى موقع التسليم؟';

  @override
  String get completeOrderConfirmation => 'تأكيد أنك أكملت هذا التوصيل؟';

  @override
  String get updatingStatus => 'جاري تحديث الحالة...';

  @override
  String get tip => 'إكرامية';

  @override
  String get earnings_label => 'الأرباح';

  @override
  String get deliveryFee => 'رسوم التوصيل';

  @override
  String get driverDeliveryFee => 'رسوم توصيل السائق';

  @override
  String get requiredVehicle => 'المركبة المطلوبة';

  @override
  String get packageDetails => 'تفاصيل الطرد';

  @override
  String get packageSize => 'الحجم';

  @override
  String get packageWeight => 'الوزن';

  @override
  String get packageContents => 'المحتويات';

  @override
  String get rideDetails => 'تفاصيل الرحلة';

  @override
  String get deliveryInstructions => 'التعليمات';

  @override
  String get typeDetailsUnavailable =>
      'ستظهر التفاصيل الإضافية عند توفيرها من قسم التوزيع.';

  @override
  String get headToPassenger => 'التوجه إلى الراكب';

  @override
  String get passengerDroppedOff => 'تم إنزال الراكب';

  @override
  String get completeRide => 'إكمال الرحلة';

  @override
  String get acceptRide => 'قبول الرحلة';

  @override
  String get acceptShippingOrder => 'قبول الشحنة';

  @override
  String get total => 'المجموع';

  @override
  String get currentOrders => 'الطلبات الحالية';

  @override
  String get orderHistory => 'سجل الطلبات';

  @override
  String get noOrdersYet => 'لا توجد طلبات بعد';

  @override
  String get noActiveOrders => 'لا توجد طلبات نشطة';

  @override
  String get waitingForOrders => 'في انتظار طلبات جديدة...';

  @override
  String get totalOrders => 'إجمالي الطلبات';

  @override
  String get totalEarnings => 'إجمالي الأرباح';

  @override
  String get avgTripTime => 'متوسط وقت الرحلة';

  @override
  String get completionRate => 'معدل الإكمال';

  @override
  String get rating => 'التقييم';

  @override
  String get todayEarnings => 'أرباح اليوم';

  @override
  String get weeklyEarnings => 'الأرباح الأسبوعية';

  @override
  String get monthlyEarnings => 'الأرباح الشهرية';

  @override
  String get lastMonthEarnings => 'أرباح الشهر الماضي';

  @override
  String get viewPayslips => 'عرض قسائم الرواتب';

  @override
  String get payslipsSentEmail =>
      'يتم إرسال قسائم الرواتب إلى بريدك الإلكتروني';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get german => 'الألمانية';

  @override
  String get french => 'الفرنسية';

  @override
  String get arabic => 'العربية';

  @override
  String get luxembourgish => 'اللوكسمبورغية';

  @override
  String get italian => 'الإيطالية';

  @override
  String get dutch => 'الهولندية';

  @override
  String get swedish => 'السويدية';

  @override
  String get norwegian => 'النرويجية';

  @override
  String get danish => 'الدنماركية';

  @override
  String get finnish => 'الفنلندية';

  @override
  String get theme => 'المظهر';

  @override
  String get lightMode => 'الوضع الفاتح';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get systemDefault => 'النظام الافتراضي';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get orderNotifications => 'إشعارات الطلبات';

  @override
  String get promotionalNotifications => 'الإشعارات الترويجية';

  @override
  String get soundEnabled => 'الصوت مفعل';

  @override
  String get vibrationEnabled => 'الاهتزاز مفعل';

  @override
  String get notificationSoundRepeats => 'تكرار صوت الإشعار';

  @override
  String notificationSoundRepeatsEnabledDesc(int count) {
    return 'تشغيل صوت التنبيه $count مرة لكل إشعار.';
  }

  @override
  String get notificationSoundRepeatsDisabledDesc =>
      'فعّل الصوت أولاً لاختيار عدد مرات تكرار التنبيه.';

  @override
  String get notificationSoundRepeatsPickerDesc =>
      'اختر عدد مرات تكرار صوت التنبيه لكل إشعار.';

  @override
  String get notificationRepeatTime => 'مرة واحدة';

  @override
  String notificationRepeatTimes(int count) {
    return '$count مرات';
  }

  @override
  String get noNotifications => 'لا توجد إشعارات بعد';

  @override
  String get noNotificationsDesc => 'سترى إشعاراتك هنا';

  @override
  String get today => 'اليوم';

  @override
  String get yesterday => 'أمس';

  @override
  String get earlier => 'سابقاً';

  @override
  String get markAllRead => 'تحديد الكل كمقروء';

  @override
  String get clearAll => 'مسح الكل';

  @override
  String get newOrderReceived => 'تم استلام طلب جديد';

  @override
  String get orderAcceptedNotif => 'تم قبول الطلب بنجاح';

  @override
  String get orderDeliveredNotif => 'تم تسليم الطلب بنجاح';

  @override
  String get earningsReceived => 'تم استلام الأرباح';

  @override
  String get weeklyReportReady => 'التقرير الأسبوعي جاهز';

  @override
  String get accountUpdated => 'تم تحديث الحساب';

  @override
  String get account => 'الحساب';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get currentAddress => 'العنوان الحالي';

  @override
  String get editAddress => 'تعديل العنوان';

  @override
  String get saveAddress => 'حفظ العنوان';

  @override
  String get noAddressAdded => 'لم تتم إضافة عنوان بعد';

  @override
  String get addressUpdatedSuccessfully => 'تم تحديث العنوان بنجاح';

  @override
  String get failedToUpdateAddress => 'فشل تحديث العنوان';

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsOfService => 'شروط الخدمة';

  @override
  String get helpSupport => 'المساعدة والدعم';

  @override
  String get contactUs => 'اتصل بنا';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get logoutConfirm => 'هل أنت متأكد أنك تريد تسجيل الخروج؟';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountConfirm =>
      'هل أنت متأكد أنك تريد حذف حسابك؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get networkError => 'خطأ في الشبكة. يرجى التحقق من اتصالك.';

  @override
  String get somethingWentWrong => 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';

  @override
  String get sessionExpired => 'انتهت الجلسة. يرجى تسجيل الدخول مرة أخرى.';

  @override
  String get locationPermissionDenied => 'تم رفض إذن الموقع';

  @override
  String get enableLocationServices => 'يرجى تمكين خدمات الموقع للمتابعة';

  @override
  String version(String version) {
    return 'الإصدار $version';
  }

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get goodAfternoon => 'مساء الخير';

  @override
  String get goodEvening => 'مساء الخير';

  @override
  String get locationRequired => 'الموقع مطلوب';

  @override
  String get enableLocationAccess =>
      'قم بتمكين الوصول إلى الموقع لاستقبال الطلبات.';

  @override
  String get enable => 'تفعيل';

  @override
  String get pleaseEnableLocationInSettings =>
      'يرجى تمكين الموقع في الإعدادات.';

  @override
  String get backgroundLocationTitle => 'السماح بالموقع في الخلفية';

  @override
  String get backgroundLocationMessage =>
      'لكي يتمكن تايبجو من إرسال موقعك عندما يكون التطبيق في الخلفية، يرجى فتح الإعدادات واختيار «السماح دائمًا».';

  @override
  String get gpsDisabled => 'GPS معطل';

  @override
  String get pleaseEnableGps => 'يرجى تمكين GPS لاستقبال الطلبات.';

  @override
  String get failedToUpdateStatus => 'فشل تحديث الحالة';

  @override
  String get ok => 'حسناً';

  @override
  String get accountUnderReview => 'الحساب قيد المراجعة';

  @override
  String get accountBeingVerified =>
      'يتم التحقق من حسابك. سيتم إشعارك عند الموافقة.';

  @override
  String get receivingOrders => 'استقبال الطلبات';

  @override
  String get goOnlineToStart => 'اتصل للبدء';

  @override
  String get noRecentOrders => 'لا توجد طلبات حديثة';

  @override
  String get headToPickup => 'توجه إلى الاستلام';

  @override
  String get onTheWay => 'في الطريق';

  @override
  String get atDelivery => 'في موقع التسليم';

  @override
  String get continueText => 'متابعة';

  @override
  String get week => 'الأسبوع';

  @override
  String get month => 'الشهر';

  @override
  String get avgPerOrder => 'متوسط/طلب';

  @override
  String get allTime => 'كل الوقت';

  @override
  String get noEarningsData => 'لا توجد بيانات أرباح';

  @override
  String get completeOrdersToSeeEarnings => 'أكمل الطلبات لرؤية أرباحك';

  @override
  String get verified => 'موثق';

  @override
  String get approved => 'مقبول';

  @override
  String joinedOn(Object date) {
    return 'انضم في $date';
  }

  @override
  String get driver => 'سائق';

  @override
  String get knowledgeBase => 'قاعدة المعرفة';

  @override
  String get searchForHelp => 'البحث عن مساعدة...';

  @override
  String get noArticlesFound => 'لم يتم العثور على مقالات';

  @override
  String get tryDifferentSearch => 'جرب مصطلح بحث مختلف';

  @override
  String get noCategoriesAvailable => 'لا توجد فئات متاحة';

  @override
  String articlesCount(int count) {
    return '$count مقالات';
  }

  @override
  String get articleNotFound => 'المقالة غير موجودة';

  @override
  String get wasArticleHelpful => 'هل كانت هذه المقالة مفيدة؟';

  @override
  String get thankYouFeedback => 'شكراً على ملاحظاتك!';

  @override
  String get willImproveArticle => 'سنعمل على تحسين هذه المقالة.';

  @override
  String get relatedArticles => 'مقالات ذات صلة';

  @override
  String get kbTip => 'نصيحة';

  @override
  String get kbWarning => 'تحذير';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get article => 'مقالة';

  @override
  String get browseKnowledgeBase => 'تصفح قاعدة المعرفة';

  @override
  String sectionsCount(int count) {
    return '$count أقسام';
  }

  @override
  String minRead(int count) {
    return '$count دقيقة قراءة';
  }

  @override
  String get tourAccountUnderReviewTitle => 'الحساب قيد المراجعة';

  @override
  String get tourAccountUnderReviewDesc =>
      'يتم التحقق من حسابك. يمكنك استكشاف التطبيق أثناء انتظار الموافقة.';

  @override
  String get tourGoOnlineTitle => 'اتصل لاستقبال الطلبات';

  @override
  String get tourGoOnlineDesc =>
      'قم بتبديل هذا المفتاح عندما تكون جاهزاً لقبول التوصيلات. يمكنك قطع الاتصال في أي وقت.';

  @override
  String get tourDailyStatsTitle => 'إحصائياتك اليومية';

  @override
  String get tourDailyStatsDesc =>
      'تتبع طلباتك وأرباحك وتقييمك هنا. تحدث الإحصائيات في الوقت الفعلي.';

  @override
  String get tourNewOrderTitle => 'تم استلام طلب جديد!';

  @override
  String get tourNewOrderDesc =>
      'هكذا تظهر الطلبات الجديدة. راجع الاستلام والتسليم والمسافة والدفع.';

  @override
  String get tourOrdersTabTitle => 'تبويب الطلبات';

  @override
  String get tourOrdersTabDesc => 'التبديل بين الطلبات الحالية وسجل الطلبات.';

  @override
  String get tourTotalEarningsTitle => 'إجمالي أرباحك';

  @override
  String get tourTotalEarningsDesc =>
      'تتبع جميع أرباحك هنا - الأجر الأساسي والإكراميات والمكافآت.';

  @override
  String get tourEarningsBreakdownTitle => 'تفصيل الأرباح';

  @override
  String get tourEarningsBreakdownDesc =>
      'شاهد إجمالي طلباتك ومتوسط الأرباح لكل طلب.';

  @override
  String get tourRouteDetailsTitle => 'تفاصيل المسار';

  @override
  String get tourRouteDetailsDesc =>
      'شاهد مسار الاستلام والتسليم الكامل مع العناوين والمسافة والوقت المقدر.';

  @override
  String get tourYourEarningsTitle => 'أرباحك';

  @override
  String get tourYourEarningsDesc =>
      'عرض التفصيل الكامل للدفع - رسوم التوصيل والإكرامية وإجمالي الدفع.';

  @override
  String get tourNavActionsTitle => 'الملاحة والإجراءات';

  @override
  String get tourNavActionsDesc =>
      'انتقل إلى الاستلام/التسليم أو قم بتحديث حالة الطلب أثناء التقدم.';

  @override
  String get tourTurnByTurnTitle => 'الملاحة خطوة بخطوة';

  @override
  String get tourTurnByTurnDesc =>
      'اتبع الاتجاهات في الوقت الفعلي إلى موقع الاستلام أو التسليم.';

  @override
  String get tourTripControlsTitle => 'عناصر التحكم في الرحلة';

  @override
  String get tourTripControlsDesc =>
      'التبديل بين مسارات الاستلام والتسليم، وعرض تفاصيل الوجهة والأرباح.';

  @override
  String get tourUpdateStatusTitle => 'تحديث الحالة';

  @override
  String get tourUpdateStatusDesc =>
      'انقر لتحديد المعالم الرئيسية - في الطريق، تم التسليم، أو مكتمل.';

  @override
  String get tourAppSettingsTitle => 'إعدادات التطبيق';

  @override
  String get tourAppSettingsDesc =>
      'قم بتغيير اللغة والمظهر والوصول إلى قاعدة المعرفة للمساعدة.';

  @override
  String get tourKnowledgeBaseTitle => 'قاعدة المعرفة';

  @override
  String get tourKnowledgeBaseDesc =>
      'تصفح الأدلة التفصيلية والنصائح والإجابات على الأسئلة الشائعة.';

  @override
  String get tourSkipBtn => 'تخطي';

  @override
  String get tourBackBtn => 'رجوع';

  @override
  String get tourNextBtn => 'التالي';

  @override
  String get tourDoneBtn => 'تم';

  @override
  String get tourWelcomeTitle => 'مرحباً بك في TaybGo!';

  @override
  String get tourWelcomeDesc => 'قم بجولة سريعة لتتعلم كيفية استخدام التطبيق';

  @override
  String get tourSkipForNow => 'تخطي الآن';

  @override
  String get tourStartBtn => 'بدء الجولة';

  @override
  String get tourCompleteTitle => 'اكتملت الجولة!';

  @override
  String get tourCompleteDesc =>
      'أنت جاهز تماماً لبدء قبول الطلبات والكسب مع TaybGo!';

  @override
  String get tourBrowseKb => 'تصفح قاعدة المعرفة';

  @override
  String get tourGetStarted => 'ابدأ';

  @override
  String get selectCountry => 'اختر الدولة';

  @override
  String get searchCountry => 'ابحث عن دولة...';

  @override
  String get secure => 'آمن';

  @override
  String get wellSendVerificationCode => 'سنرسل لك رمز التحقق';

  @override
  String get byConsentTerms =>
      'بالمتابعة، فإنك توافق على الشروط وسياسة الخصوصية';

  @override
  String get otpSentSuccessfully => 'تم إرسال رمز التحقق بنجاح';

  @override
  String resendIn(int seconds) {
    return 'إعادة الإرسال في $seconds ث';
  }

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String get verify => 'تحقق';

  @override
  String get tellUsAboutYourself => 'أخبرنا عن نفسك';

  @override
  String get basicInfoSubtitle =>
      'نحتاج بعض المعلومات الأساسية لإعداد حساب السائق الخاص بك';

  @override
  String get enterYourFullName => 'أدخل اسمك الكامل';

  @override
  String get notAvailable => 'غير متاح';

  @override
  String get verifiedViaOtp => 'تم التحقق عبر رمز OTP';

  @override
  String get selectYourVehicle => 'اختر مركبتك';

  @override
  String get vehicleStepSubtitle => 'اختر نوع المركبة التي ستستخدمها للتوصيل';

  @override
  String get chooseYourServices => 'اختر خدماتك';

  @override
  String get servicesStepSubtitle => 'اختر أنواع التوصيلات التي تريد قبولها';

  @override
  String get deliverFoodDesc => 'توصيل الطعام من المطاعم';

  @override
  String get deliverPackagesDesc => 'توصيل الطرود والحزم';

  @override
  String get transportPassengersDesc => 'نقل الركاب';

  @override
  String get changeServiceLater =>
      'يمكنك تغيير تفضيلات الخدمة لاحقاً في الإعدادات';

  @override
  String get back => 'رجوع';

  @override
  String get completeRegistration => 'إكمال التسجيل';

  @override
  String get pleaseEnterYourName => 'يرجى إدخال اسمك';

  @override
  String get pleaseSelectService => 'يرجى اختيار نوع خدمة واحد على الأقل';

  @override
  String get pleaseUploadDriversLicense => 'يرجى تحميل رخصة القيادة';

  @override
  String get pleaseUploadNationalId => 'يرجى تحميل بطاقة الهوية الوطنية';

  @override
  String pleaseUploadDocument(Object documentName) {
    return 'يرجى تحميل $documentName';
  }

  @override
  String get registrationFailed => 'فشل التسجيل. يرجى المحاولة مرة أخرى.';

  @override
  String get stepPersonal => 'شخصي';

  @override
  String get stepVehicle => 'المركبة';

  @override
  String get stepServices => 'الخدمات';

  @override
  String applicationStepProgress(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String applicationNextStep(String step) {
    return 'التالي: $step';
  }

  @override
  String get ecoFriendlyOption => 'خيار صديق للبيئة';

  @override
  String get fastAndAgile => 'سريع ورشيق';

  @override
  String get mostVersatile => 'الأكثر تنوعاً';

  @override
  String get largeDeliveries => 'توصيلات كبيرة';

  @override
  String get deleteDataWarning =>
      'سيؤدي هذا إلى حذف جميع بياناتك نهائياً بما في ذلك الملف الشخصي والتقييمات وسجل الطلبات.';

  @override
  String get finalConfirmation => 'تأكيد نهائي';

  @override
  String get finalDeleteWarning =>
      'هل أنت متأكد تماماً؟ هذا الإجراء لا يمكن التراجع عنه وستفقد جميع بياناتك.';

  @override
  String get deleteMyAccount => 'حذف حسابي';

  @override
  String get deletingAccount => 'جاري حذف الحساب...';

  @override
  String get accountDeletedSuccessfully => 'تم حذف الحساب بنجاح';

  @override
  String failedToDeleteAccount(String error) {
    return 'فشل حذف الحساب: $error';
  }

  @override
  String get justNow => 'الآن';

  @override
  String minutesAgo(int minutes) {
    return 'منذ $minutes دقيقة';
  }

  @override
  String hoursAgo(int hours) {
    return 'منذ $hours ساعة';
  }

  @override
  String daysAgo(int days) {
    return 'منذ $days يوم';
  }

  @override
  String get clearAllNotificationsConfirm =>
      'هل أنت متأكد أنك تريد مسح جميع الإشعارات؟';

  @override
  String get failedToLoadNotifications => 'فشل تحميل الإشعارات';

  @override
  String get calculatingRoute => 'جاري حساب المسار...';

  @override
  String get orderNotFound => 'الطلب غير موجود';

  @override
  String get goBack => 'رجوع';

  @override
  String get gpsUnavailableTapRetry => 'GPS غير متاح. انقر للمحاولة مرة أخرى.';

  @override
  String get googleMaps => 'خرائط جوجل';

  @override
  String get fetchingLocation => 'جاري تحديد الموقع...';

  @override
  String secondsAgo(int seconds) {
    return 'منذ $seconds ث';
  }

  @override
  String get subtotal => 'المجموع الفرعي';

  @override
  String get orderType => 'النوع';

  @override
  String get created => 'تم الإنشاء';

  @override
  String get accepted => 'تم القبول';

  @override
  String get completed => 'مكتمل';

  @override
  String get orderPaid => 'مدفوع';

  @override
  String get orderPaidDescription => 'لا حاجة لتحصيل نقدي';

  @override
  String get collectCash => 'تحصيل نقدي';

  @override
  String get collectCashReminder => 'تذكّر تحصيل المبلغ من العميل';

  @override
  String collectCashAmountReminder(String amount) {
    return 'حصّل $amount من العميل قبل إكمال الطلب.';
  }

  @override
  String get locationPermissionLostWhileOnline =>
      'الوصول إلى الموقع معطل. لن تتلقى طلبات حتى يتم تفعيله.';

  @override
  String get batteryOptimizationTitle => 'إيقاف تحسين البطارية';

  @override
  String get batteryOptimizationMessage =>
      'للحفاظ على عمل الموقع المباشر في الخلفية، اضبط TaybGo Driver على استخدام بطارية غير مقيّد من إعدادات Android.';

  @override
  String get batteryOptimizationBannerMessage =>
      'قد يؤدي تحسين البطارية إلى إيقاف الموقع المباشر أثناء اتصالك. اضبط TaybGo Driver على استخدام بطارية غير مقيّد.';

  @override
  String get profileUpdatedSuccessfully => 'تم تحديث الملف الشخصي بنجاح';

  @override
  String get failedToUpdateProfile => 'فشل تحديث الملف الشخصي';

  @override
  String get supportTickets => 'تذاكر الدعم';

  @override
  String get supportFilterAll => 'الكل';

  @override
  String get supportFilterOpen => 'مفتوحة';

  @override
  String get supportFilterInProgress => 'قيد التنفيذ';

  @override
  String get supportFilterClosed => 'مغلقة';

  @override
  String get supportStatusOpen => 'مفتوحة';

  @override
  String get supportStatusInProgress => 'قيد التنفيذ';

  @override
  String get supportStatusClosed => 'مغلقة';

  @override
  String get supportPriorityLow => 'منخفضة';

  @override
  String get supportPriorityMedium => 'متوسطة';

  @override
  String get supportPriorityHigh => 'عالية';

  @override
  String get supportNoTickets => 'لا توجد تذاكر بعد';

  @override
  String get supportNoTicketsDesc => 'أنشئ تذكرة إذا كنت بحاجة إلى مساعدة';

  @override
  String get supportCreateTicket => 'إنشاء تذكرة';

  @override
  String get supportTicketCreated => 'تم إنشاء التذكرة بنجاح';

  @override
  String get supportRelatedOrder => 'الطلب المرتبط';

  @override
  String get supportSubject => 'الموضوع';

  @override
  String get supportSubjectHint => 'وصف مختصر لمشكلتك';

  @override
  String get supportSubjectRequired => 'الموضوع مطلوب';

  @override
  String get supportMessage => 'الرسالة';

  @override
  String get supportMessageHint => 'صف مشكلتك بالتفصيل...';

  @override
  String get supportMessageRequired => 'الرسالة مطلوبة';

  @override
  String get supportSubmitTicket => 'إرسال التذكرة';

  @override
  String get supportSelectOrder => 'اختر طلبًا (اختياري)';

  @override
  String get supportNoOrder => 'لا يوجد طلب محدد';

  @override
  String get supportTicketDetail => 'تفاصيل التذكرة';

  @override
  String get supportNoMessages => 'لا توجد رسائل بعد';

  @override
  String get supportTypeMessage => 'اكتب رسالة...';

  @override
  String get supportTicketClosed => 'هذه التذكرة مغلقة';

  @override
  String get enterAge => 'اختر تاريخ ميلادك';

  @override
  String get carSize => 'حجم السيارة';

  @override
  String get selectCarSize => 'اختر حجم السيارة';

  @override
  String get carSizeX => 'عادي (X)';

  @override
  String get carSizeComfort => 'مريح';

  @override
  String get carSizeXL => 'XL';

  @override
  String get carSizeBlack => 'بلاك';

  @override
  String get vehicleMake => 'ماركة المركبة';

  @override
  String get enterVehicleMake => 'مثال: تويوتا، بي إم دبليو';

  @override
  String get enterVehicleModel => 'مثال: كورولا، الفئة الثالثة';

  @override
  String get enterVehiclePlateNumber => 'مثال: W-AB 1234';

  @override
  String get enterVehicleColor => 'مثال: أبيض، أسود';

  @override
  String get enterVehicleYear => 'مثال: 2020';

  @override
  String get selectVehicleYear => 'اختر سنة المركبة';

  @override
  String get vehicleDetailsTitle => 'تفاصيل المركبة';

  @override
  String get vehicleDetailsSubtitle => 'أخبرنا المزيد عن مركبتك';

  @override
  String get stepDetails => 'التفاصيل';

  @override
  String get stepDocuments => 'الوثائق';

  @override
  String get documentsTitle => 'رفع الوثائق';

  @override
  String get documentsSubtitle => 'قم بتحميل جميع الوثائق المطلوبة لإكمال طلبك';

  @override
  String get tapToUpload => 'انقر للرفع';

  @override
  String get uploadingFile => 'جاري الرفع...';

  @override
  String get uploadFailed => 'فشل الرفع. انقر للمحاولة مرة أخرى.';

  @override
  String get uploaded => 'تم الرفع';

  @override
  String get changePhoto => 'تغيير';

  @override
  String get camera => 'الكاميرا';

  @override
  String get gallery => 'المعرض';

  @override
  String get file => 'ملف';

  @override
  String get pleaseEnterAge => 'يرجى اختيار تاريخ ميلادك';

  @override
  String get invalidAge => 'يجب أن يكون عمر السائق بين 18 و80 عاماً';

  @override
  String get pleaseSelectCarSize => 'يرجى اختيار حجم السيارة';

  @override
  String get pleaseEnterPlateNumber => 'يرجى إدخال رقم لوحة المركبة';

  @override
  String get pleaseEnterVehicleColor => 'يرجى إدخال لون المركبة';

  @override
  String get pleaseEnterVehicleMake => 'يرجى إدخال ماركة المركبة';

  @override
  String get pleaseEnterVehicleModel => 'يرجى إدخال موديل المركبة';

  @override
  String get pleaseEnterVehicleYear => 'يرجى إدخال سنة المركبة';

  @override
  String get invalidVehicleYear => 'يرجى إدخال سنة صحيحة';

  @override
  String get dropOrder => 'إرجاع الطلب';

  @override
  String get dropOrderDescription =>
      'سيتم إعادة هذا الطلب المقبول إلى قسم التوزيع ليتم إسناده إلى سائق آخر.';

  @override
  String get dropOrderConfirmation =>
      'هل أنت متأكد أنك تريد إرجاع هذا الطلب؟ سيختفي من طلباتك النشطة.';

  @override
  String get dropOrderWarning => 'هذا الإجراء متاح فقط قبل استلام الطلب.';

  @override
  String get keepOrder => 'الاحتفاظ بالطلب';

  @override
  String get orderDroppedSuccessfully => 'تمت إعادة الطلب إلى قسم التوزيع';

  @override
  String get failedToDropOrder => 'تعذر إرجاع الطلب. يرجى المحاولة مرة أخرى.';

  @override
  String get orderAlreadyTaken => 'تم أخذ هذا الطلب بالفعل من قِبل سائق آخر';

  @override
  String get orderSuggestionExpired => 'انتهت صلاحية عرض هذا الطلب';

  @override
  String get failedToAcceptOrder => 'فشل قبول الطلب. يرجى المحاولة مرة أخرى.';

  @override
  String get failedToRejectOrder => 'فشل رفض الطلب';

  @override
  String get changelog => 'سجل التغييرات';

  @override
  String get changelogTitle => 'ما الجديد؟';

  @override
  String get changelogSubtitle =>
      'اطّلع سريعًا على أحدث التحسينات في تطبيق TaybGo Driver.';

  @override
  String get changelogCurrent => 'الحالي';

  @override
  String get changelogBuild => 'البنية';

  @override
  String get changelogReleased => 'صدر في';

  @override
  String get changelogReleaseNotes => 'ملاحظات الإصدار';

  @override
  String get changelogHighlights => 'أبرز التغييرات';

  @override
  String get changelogFixes => 'الإصلاحات';

  @override
  String get changelogImprovements => 'التحسينات';

  @override
  String get changelogStability => 'الاستقرار';

  @override
  String get changelogPlatform => 'المنصة';

  @override
  String get changelogRelease => 'الإصدار';

  @override
  String get changelogDateAug24 => '24 أغسطس 2026';

  @override
  String get changelogVersion101618WebPlaces =>
      'يستخدم الإكمال التلقائي للعناوين على الويب الآن Google Maps JavaScript API المدعوم مع توافق رجعي لمشاريع Google Places الحالية.';

  @override
  String get changelogVersion101618AddressConfig =>
      'تم توحيد إعدادات Google Places وتزويدها عبر بيئة البناء دون تكرار المفتاح في ملفات مصدر تطبيق السائق.';

  @override
  String get changelogVersion101618ReleaseGuard =>
      'تمنع إصدارات Android النهائية الآن نقص أو سوء تهيئة إعدادات Places قبل إنتاج ملف APK أو App Bundle غير قابل للاستخدام.';

  @override
  String get changelogVersion101618Release =>
      'تم إصدار TaybGo Driver النسخة 1.0.16+18.';

  @override
  String get changelogVersion101517Authentication =>
      'يتبع تسجيل دخول السائق الآن سياسة الخادم المباشرة ويستخدم تلقائيًا كلمة المرور أو رمز التحقق OTP عند تفعيله لدور السائق.';

  @override
  String get changelogVersion101517Password =>
      'تمت إضافة تسجيل دخول آمن بكلمة المرور لحسابات السائقين مع إبقاء دعم OTP متاحًا للتشغيلات المفعّلة.';

  @override
  String get changelogVersion101517Updates =>
      'تمت إضافة شاشة التحديث الإلزامي لتوجيه الإصدارات غير المدعومة إلى التحديث الصحيح قبل دخول التطبيق.';

  @override
  String get changelogVersion101517Legal =>
      'تأتي روابط شروط الخدمة وسياسة الخصوصية الآن من الإعدادات العامة للتطبيق ويمكن تحديثها دون إصدار تطبيق جديد.';

  @override
  String get changelogVersion101517Reliability =>
      'تم تحسين معالجة أخطاء المصادقة وسلوك الرجوع للإعدادات ومهل البدء وإشعارات التحقق وتخطيط تسجيل الدخول على الشاشات الصغيرة.';

  @override
  String get changelogVersion101517Release =>
      'تم إصدار TaybGo Driver النسخة 1.0.15+17.';

  @override
  String get changelogDateAug20 => '20 أغسطس 2026';

  @override
  String get changelogVersion101416ApplicationFlow =>
      'إعادة تصميم طلب انضمام السائق إلى خمس خطوات مركزة مع تقدم أوضح وأقسام منظمة وإرشادات أفضل وتحقق فوري.';

  @override
  String get changelogVersion101416Address =>
      'إعادة بناء إدخال العنوان حول البحث الإلزامي في Google Places مع ملخص واضح للعنوان المحدد وبيانات وإحداثيات كاملة وتحقق أدق.';

  @override
  String get changelogVersion101416ProfileAddress =>
      'يعرض تعديل الملف الشخصي الآن العنوان المحفوظ في بطاقة مدمجة مع إجراء تعديل العنوان لفتح محرر Google Places مخصص.';

  @override
  String get changelogVersion101416Vehicle =>
      'استعادة تفاصيل المركبة الكاملة وإضافة محدد سنة المركبة في التسجيل وتعديل الملف الشخصي من 1960 حتى العام القادم.';

  @override
  String get changelogVersion101416Documents =>
      'تحسين عرض المستندات المطلوبة وحالات الرفع وإشعارات أخطاء التسجيل.';

  @override
  String get changelogVersion101416DriverFee =>
      'تعرض الطلبات الواردة الآن رسوم توصيل السائق بدلًا من إجمالي العميل؛ تعرض تفاصيل الطلب المدفوع هذه الرسوم فقط، بينما تعرض الطلبات غير المدفوعة المبلغ المطلوب تحصيله أيضًا.';

  @override
  String get changelogVersion101416OrderTypes =>
      'إضافة تجارب مخصصة لطلبات الطعام والشحن والتاكسي مع تفاصيل الطرد والمركبة وفئة السيارة والتعليمات والحالة والإجراءات المتاحة.';

  @override
  String get changelogVersion101416History =>
      'إضافة عوامل تصفية الطعام والشحن والتاكسي إلى سجل الطلبات مع شارات ومراجع أوضح.';

  @override
  String get changelogVersion101416Earnings =>
      'ربط ملخصات الرئيسية والأرباح ببيانات أرباح السائق مع إبقاء كل الوقت كخيار افتراضي وإضافة التصفية حسب التاريخ والنوع.';

  @override
  String get changelogVersion101416Reliability =>
      'تحسين تحديث الطلبات المقبولة وتحميل تفاصيل الطلب النشط ومعالجة حالات الواجهة البرمجية.';

  @override
  String get changelogVersion101416Release =>
      'تم إصدار تطبيق السائق النسخة 1.0.14+16.';

  @override
  String get changelogDateAug9 => '9 أغسطس 2026';

  @override
  String get changelogDateAug11 => '11 أغسطس 2026';

  @override
  String get changelogVersion1013Address =>
      'تمت إضافة عناوين منظمة اختيارية للسائقين مع الإحداثيات وتفاصيل العنوان الكامل أثناء التسجيل وتعديل الملف الشخصي.';

  @override
  String get changelogVersion1013Status =>
      'تستخدم تحديثات العنوان فقط طلبات PATCH جزئية وتحافظ على حالة السائق المعتمد.';

  @override
  String get changelogVersion1013Release =>
      'تم إصدار تطبيق السائق بالإصدار 1.0.13+15.';

  @override
  String get changelogDateMay31 => '31 مايو 2026';

  @override
  String get changelogDateMay24 => '24 مايو 2026';

  @override
  String get changelogDateMay13 => '13 مايو 2026';

  @override
  String get changelogDateMay11 => '11 مايو 2026';

  @override
  String get changelogCurrentTaxi =>
      'تم تقييد اختيار خدمة التاكسي على سائقي السيارات ومنع سائقي الدراجات الهوائية من تفعيلها أثناء التسجيل وتعديل الملف الشخصي.';

  @override
  String get changelogVersion1113Upload =>
      'تم تقليل استهلاك الذاكرة أثناء رفع الملفات على الويب لجعل رفع المستندات أكثر موثوقية على الأجهزة منخفضة الإمكانات.';

  @override
  String get changelogCurrentChangelog =>
      'تمت إضافة سجل تغييرات مترجم وقابل للتوسيع إلى الملف الشخصي، مع سجل الإصدارات وأرقام البنية والتواريخ وملاحظات الإصدار.';

  @override
  String get changelogVersion1113Version =>
      'تمت إضافة إصدار التطبيق وتاريخ الإصدار إلى شاشة تسجيل الدخول وشاشة بدء تشغيل الويب.';

  @override
  String get changelogCurrentRelease =>
      'تم تحديث التطبيق إلى الإصدار 1.0.12+14 مع أحدث تحسينات تطبيق السائق.';

  @override
  String get changelogVersion1113Release =>
      'تم تحديث نسخة متجر Play إلى الإصدار 1.0.11+13 (رمز الإصدار 13).';

  @override
  String get changelogVersion1112Release =>
      'تم إصدار تطبيق السائق بالإصدار 1.0.11+12 وتسجيل بيانات الإصدار الخاصة به.';

  @override
  String get changelogVersion1011Documents =>
      'تمت إضافة التحقق من المستندات المطلوبة لسائقي السيارات.';

  @override
  String get changelogVersion1011Uploads =>
      'تم توضيح المستندات المطلوبة وتحسين عرض حالة الرفع.';

  @override
  String get changelogVersion1011Feedback =>
      'تم تحسين التحقق ورسائل الخطأ عند حفظ تغييرات الملف الشخصي.';

  @override
  String get changelogVersion1011Release =>
      'تم إصدار تطبيق السائق بالإصدار 1.0.10+11.';

  @override
  String get changelogVersion0910Crashlytics =>
      'تمت إضافة تقارير Crashlytics للأخطاء الفادحة في إصدارات الإنتاج.';

  @override
  String get changelogVersion0910Notifications =>
      'تم تحسين دورة حياة الإشعارات ومنع التكرار ومعالجة إشعارات الطلبات.';

  @override
  String get changelogVersion0910Platform =>
      'تم تحديث إعدادات إصدارات Android وiOS وmacOS والويب مع بيئتي التطوير والإنتاج.';

  @override
  String get changelogVersion0910Release =>
      'تم إصدار تطبيق السائق بالإصدار 1.0.9+10.';

  @override
  String get notificationsAllRead => 'الكل مقروء';

  @override
  String notificationsNewCount(String count) {
    return '$count جديدة';
  }

  @override
  String notificationsUnreadCount(int count) {
    return '$count إشعارات غير مقروءة';
  }

  @override
  String get enterYourEmail => 'أدخل بريدك الإلكتروني';

  @override
  String get pleaseEnterYourEmail => 'يرجى إدخال بريدك الإلكتروني';

  @override
  String get pleaseEnterValidEmail => 'يرجى إدخال بريد إلكتروني صالح';

  @override
  String get emailRequiredTitle => 'أضف بريدك الإلكتروني';

  @override
  String get emailRequiredMessage =>
      'أصبح البريد الإلكتروني الصالح مطلوباً الآن لجميع سائقي TaybGo. يرجى إضافة بريدك الإلكتروني للمتابعة.';

  @override
  String get saveEmail => 'حفظ البريد الإلكتروني';

  @override
  String get cashToCollect => 'المبلغ النقدي للتحصيل';

  @override
  String cashToCollectAmount(String amount) {
    return 'للتحصيل نقداً: $amount';
  }

  @override
  String get paidViaGiftCard => 'مدفوع ببطاقة الهدايا';

  @override
  String get paidInFullViaWallet => 'مدفوع بالكامل من محفظة الهدايا';

  @override
  String get ordersWillAppearHere => 'ستظهر طلباتك هنا';

  @override
  String get improveLiveLocationTitle => 'تحسين تتبع الموقع المباشر';

  @override
  String improveLiveLocationMessage(String permission) {
    return 'أنت متصل الآن. للحصول على أفضل مطابقة للطلبات وتتبّع أدق للرحلة، اضبط إذن الوصول إلى الموقع على \"$permission\".';
  }

  @override
  String get locationPermissionAlways => 'دائمًا';

  @override
  String get locationPermissionAllowAllTime => 'السماح طوال الوقت';

  @override
  String get improveLiveLocationStepsIos =>
      'افتح الإعدادات، واختر الموقع، ثم حدد دائمًا.';

  @override
  String get improveLiveLocationStepsAndroid =>
      'افتح إعدادات التطبيق، واختر الأذونات > الموقع، ثم حدد السماح طوال الوقت.';

  @override
  String get later => 'لاحقًا';

  @override
  String get openSettings => 'فتح الإعدادات';

  @override
  String get pendingApprovalWhatHappensNext => 'ما الخطوات التالية؟';

  @override
  String get pendingApprovalStepReview => 'نراجع طلبك ومستنداتك';

  @override
  String get pendingApprovalStepNotified => 'سيصلك إشعار عند الموافقة';

  @override
  String get pendingApprovalStepStartEarning =>
      'ابدأ بتحقيق الأرباح من التوصيل';

  @override
  String get selectLanguage => 'اختر اللغة';

  @override
  String get orderIdCopied => 'تم نسخ رقم الطلب';

  @override
  String get adminSupport => 'فريق الدعم';

  @override
  String get navTurnLeft => 'انعطف يسارًا';

  @override
  String get navTurnRight => 'انعطف يمينًا';

  @override
  String get navSlightLeft => 'انعطف قليلًا لليسار';

  @override
  String get navSlightRight => 'انعطف قليلًا لليمين';

  @override
  String navTurnDirection(String direction) {
    return 'انعطف $direction';
  }

  @override
  String get navContinueStraight => 'استمر مباشرة';

  @override
  String get navEnterRoundabout => 'ادخل الدوّار';

  @override
  String get navArriveAtDestination => 'لقد وصلت إلى الوجهة';

  @override
  String get navHeadTowards => 'توجّه نحو';

  @override
  String get navContinue => 'تابع السير';

  @override
  String navOntoRoad(String instruction, String roadName) {
    return '$instruction باتجاه $roadName';
  }

  @override
  String get navHeadTowardsDestination => 'توجّه نحو الوجهة';

  @override
  String get couldNotGetLocation => 'تعذر تحديد الموقع';

  @override
  String get navDemoInstruction => 'انعطف يمينًا إلى الشارع الرئيسي';

  @override
  String get generalMarket => 'متجر عام';

  @override
  String get orderUpdatedByStoreTitle => 'تم تحديث الطلب من المتجر';

  @override
  String orderUpdatedByStoreCashNotice(String amount) {
    return 'تم تعديل هذا الطلب من قِبل المتجر قبل الاستلام. حصّل $amount من العميل.';
  }

  @override
  String get newOfferAvailableBanner => 'يوجد عرض توصيل جديد';

  @override
  String get viewOffer => 'عرض';

  @override
  String get changelogDateDec2 => '2 ديسمبر 2026';

  @override
  String get changelogDateOct17 => '17 أكتوبر 2026';

  @override
  String get changelogDateOct14 => '14 أكتوبر 2026';

  @override
  String get changelogVersion101923EmailGate =>
      'إلزام السائق ببريد إلكتروني صالح أثناء التسجيل وتعديل الملف الشخصي، مع بوابة بريد إلزامية تحمي التبويبات والمسارات المستقلة.';

  @override
  String get changelogVersion101923SplitAndMarket =>
      'إضافة شارات المتجر العام وعرض المبلغ النقدي المطلوب بعد خصم المحفظة/بطاقة الهدية وإشعارات تعديل السعر من البائع وتأكيد إجراءات التوصيل وتحديث أرباح الرسوم والإكرامية.';

  @override
  String get changelogVersion101923Notifications =>
      'إضافة تحديث الإشعارات المباشر والانتقال بالضغط للطلبات وعروض التوصيل وتحديثات توثيق السائق وتذاكر الدعم.';

  @override
  String get changelogVersion101923NavigationUx =>
      'إضافة رجوع آمن عند عدم وجود شاشة سابقة، وتعليمات ملاحة مترجمة حسب نوع المناورة، ودعم التمرير والتواصل في شاشة انتظار الموافقة، وتحسين تباعد RTL.';

  @override
  String get changelogVersion101923Translations =>
      'إتمام تطابق الترجمة بنسبة 100% لجميع لغات تطبيق السائق الـ 11.';

  @override
  String get changelogVersion101923Release =>
      'تم إصدار تطبيق السائق TaybGo الإصدار 1.0.19+23.';

  @override
  String get changelogVersion101822Euros =>
      'عرض عملة اليورو بشكل موحد في الرئيسية وتفاصيل الطلبات ورسوم التوصيل والإكراميات وملخصات الأرباح والملف الشخصي.';

  @override
  String get changelogVersion101822Release =>
      'تم إصدار تطبيق السائق TaybGo الإصدار 1.0.18+22.';

  @override
  String get changelogVersion101721Inbox =>
      'إضافة مؤشر الإشعارات غير المقروءة المباشر ومزامنة حالة القراءة وتنظيف الجلسة الموحد عند تسجيل الخروج وتفضيلات أصوات الإشعارات.';

  @override
  String get changelogVersion101721Release =>
      'تم إصدار تطبيق السائق TaybGo الإصدار 1.0.17+21.';

  @override
  String legalConsentLabel(String terms, String privacy) {
    return 'أوافق على $terms و$privacy.';
  }

  @override
  String get legalConsentRequired =>
      'يرجى الموافقة على شروط الخدمة وسياسة الخصوصية للمتابعة.';
}
