import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:pas_mobile_11pplg1_31/page/bottomnav_page.dart';
import 'package:pas_mobile_11pplg1_31/page/login_page.dart';
import 'package:pas_mobile_11pplg1_31/page/product_page.dart';
import 'package:pas_mobile_11pplg1_31/page/profile_page.dart';
import 'package:pas_mobile_11pplg1_31/page/register_page.dart';
import 'package:pas_mobile_11pplg1_31/page/splashscreen_page.dart';
import 'package:pas_mobile_11pplg1_31/routes/routes.dart';

class AppPage{
  static final pages = [
  GetPage(
    name: AppRoutes.home, 
    page: () => BottomNavPage(), 
 
    ),
    GetPage(
    name: AppRoutes.login, 
    page: () => LoginPage(), 
  
    ),
  GetPage(
    name: AppRoutes.register, 
    page: () => RegisterPage(), 
    
    ),
    GetPage(
    name: AppRoutes.product, 
    page: () => ProductPage(), 
    
    ),
    GetPage(
    name: AppRoutes.profile, 
    page: () => ProfilePage(), 
   
    ),
    GetPage(
    name: AppRoutes.splash, 
    page: () => SplashscreenPage(), 
  
    ),
    GetPage(
    name: AppRoutes.favorite, 
    page: () => SplashscreenPage(), 
  
    ),

  ];
}

//https://fakestoreapi.com/products
//https://mediadwi.com/api/