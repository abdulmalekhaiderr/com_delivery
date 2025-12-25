class AppLink{
  static const String server1      = "http://192.168.100.11/ecommerapp";
  static const String imagestatic      = "http://192.168.100.11/ecommerapp/upload";
  // ============================ images =============================
  static const String     imagecategories  = "$imagestatic/categories/";
  static const String     imageitems  = "$imagestatic/items";

  // ============================ images =============================
  static const String tests        = "$server1/test.php";
  static const String notification        = "$server1/notification.php";
  //============================= auth =================================
  static const String signUp       = "$server1/delivery/auth/signup.php";
  static const String verfityCode  = "$server1/delivery/auth/verfitycode.php";
  static const String loginphp     = "$server1/delivery/auth/login.php";
  static const String resSend     = "$server1/delivery/auth/resend.php";
  // static const String restPassword = "$server1/auth/login.php";
//============================= Foregetpassword =================================
  static const String checkemail              = "$server1/delivery/fergetpassword/checkemail.php";
  static const String reserPassword           = "$server1/delivery/fergetpassword/restpassword.php";
  static const String verfityCodeResePass     = "$server1/delivery/fergetpassword/verfitycodepassword.php";
//================================= home ===================================
  static const String homePage              = "$server1/home.php";
  // =============================== items =========================
  static const String items              = "$server1/item/item.php";
  static const String itemsSearch              = "$server1/item/search.php";
// checkout
  static const String checkout            = "$server1/delivery/order/checkout.php";

  static const String viewordespending            = "$server1/delivery/order/pending.php";
  static const String vieworderarchive            = "$server1/delivery/order/archive.php";
  static const String orderapprove           = "$server1/delivery/order/approve.php";
  static const String orderarDatails            = "$server1/delivery/order/datail.php";
  static const String orderarAccepted            = "$server1/delivery/order/accepted.php";
  static const String orderarDone            = "$server1/delivery/order/done.php";


}