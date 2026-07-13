
import 'package:dio/dio.dart';
import 'package:ecommerce/core/routing/app_route.dart';
import 'package:ecommerce/features/Auth/Presentation/views/loginpage_view.dart';
import 'package:ecommerce/features/Auth/Presentation/views/signup_view.dart';
import 'package:ecommerce/features/Auth/cubit/logincubit.dart';
import 'package:ecommerce/features/address/views/addressview.dart';
import 'package:ecommerce/features/home/views/main_home_view.dart';
import 'package:ecommerce/features/models/home_modal.dart';
import 'package:ecommerce/features/product_details/product_details.dart';
import 'package:ecommerce/features/services/user_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

GoRouter goRouter = GoRouter(
  initialLocation: RoutePath.loginPath,
  routes: [
    GoRoute(
      path: RoutePath.loginPath,
      name: RouteName.loginName,
      builder: (context, state) => BlocProvider(
        create: (context) => LoginCubit(userServices: UserServices(dio: Dio())),
        child: LoginpageView(),
      ),
    ),
    GoRoute(
      path: RoutePath.signUpPath,
      name: RouteName.signUpName,
      builder: (context, state) => SignupView(),
    ),
    GoRoute(
      path: RoutePath.mainHomePath,
      name: RouteName.mainHomeName,
      builder: (context, state) => MainHomeView(),
    ),
    GoRoute(
      path: RoutePath.productDetailsPath,
      name: RouteName.productDetailsName,

      builder: (context, state) {
        final Homemodel homemodel = state.extra as Homemodel;
        return ProductDetails(homemodel: homemodel);
      },
    ),
     GoRoute(
      path: RoutePath.addreessPath,
      name: RouteName.addreessName,
      builder: (context, state) => Addressview(),
    ),
  ],
);
