import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pokedex_clean_riverpod/features/onboarding/presentation/providers/app_flow_provider.dart';
import 'package:pokedex_clean_riverpod/features/onboarding/presentation/providers/onboarding_index_provider.dart';
import 'package:pokedex_clean_riverpod/shared/theme/app_colors.dart';
import 'package:pokedex_clean_riverpod/shared/theme/custom_fonts.dart';
import 'package:pokedex_clean_riverpod/shared/widgets/custom_button.dart';

class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPrimaryButtonTap(int index) {
    if (index == 0) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    } else {
      ref.read(appFlowProvider.notifier).state = AppFlow.entry;
    }
  }

  @override
  Widget build(BuildContext context) {
    final index = ref.watch(onboardingIndexProvider);

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 16.w,
          ),
          child: Column(
            children: [
              SizedBox(height: 150.h,),

              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (i) {
                    ref.read(onboardingIndexProvider.notifier).state = i;
                  },
                  children: const [
                    _OnboardingSlide(
                      image: 'assets/images/splash_n_onboarding/onboarding_1.png',
                      title: 'Todos os Pokémons em\num só Lugar',
                      subtitle: 'Acesse uma vasta lista de Pokémon de\ntodas as gerações já feitas pela Nintendo',
                    ),

                    _OnboardingSlide(
                      image: 'assets/images/splash_n_onboarding/onboarding_2.png',
                      title: 'Mantenha sua\nPokédex atualizada',
                      subtitle: 'Cadastre-se e mantenha seu perfil,\npokémon favoritos, configurações e muito\nmais, salvos no aplicativo, mesmo sem\nconexão com a internet.',
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h,),

              Row(
                spacing: 8.w,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _DotIndicator(isActive: index == 0),

                  _DotIndicator(isActive: index == 1),
                ],
              ),

              SizedBox(height: 24.h,),

              CustomButton(
                onTap: () => _onPrimaryButtonTap(index),
                buttonContent: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      index == 0 ? 'Continuar' : 'Vamos começar!',
                      style: h2.copyWith(
                        color: AppColors.white,
                        fontSize: 18.sp,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40.h,),
            ],
          ),
        ),
      ),
    );
  }
}


class _OnboardingSlide extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const _OnboardingSlide({
    required this.image,
    required this.title,
    required this.subtitle,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          image,
          scale: 4,
        ),

        SizedBox(height: 37.h,),

        Text(
          title,
          style: h3.copyWith(
            fontSize: 26.sp,
            color: AppColors.black,
          ),
          textAlign: TextAlign.center,
        ),

        SizedBox(height: 16.h,),

        Text(
          subtitle,
          style: h4.copyWith(
            fontSize: 14.sp,
            color: AppColors.gray,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class _DotIndicator extends StatelessWidget {
  final bool isActive;

  const _DotIndicator({
    required this.isActive,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      padding: EdgeInsets.symmetric(
        horizontal: isActive? 14.w : 4.5.w,
        vertical: 4.5.h,
      ),
      decoration: BoxDecoration(
        color: isActive ? AppColors.navyBlue : AppColors.lightBlue,
        borderRadius: BorderRadius.circular(isActive ? 11.r : 4.5.r),
      ),
    );
  }
}
