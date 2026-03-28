import 'package:flutter/material.dart';

import '../../../../core/services/local_storage_service.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/app_images.dart';
import '../../../auth/presentation/views/sign_in_view.dart';
import '../../../main/presntation/views/main_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});
  static const routename = "splash";

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    _navigate();
    super.initState();
  }

  Future<void> _navigate() async {
    final String? isLogged = await LocalStorageService.getItem(
      LocalStorageKeys.isLogged,
    );

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;

    if (isLogged != null && isLogged.isNotEmpty) {
      Navigator.pushNamedAndRemoveUntil(
        context,
        MainView.routename,
        (route) => false,
      );
    } else {
      Navigator.pushNamedAndRemoveUntil(
        context,
        SignInView.routename,
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Image.asset(
          AppImages.imagesSyrianVerticalLogoOffWhite,
          scale: 2,
        ),
      ),
    );
  }
}
