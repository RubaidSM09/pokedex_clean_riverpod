import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pokedex_clean_riverpod/features/onboarding/presentation/providers/app_flow_provider.dart';
import 'package:pokedex_clean_riverpod/shared/theme/app_colors.dart';
import 'package:pokedex_clean_riverpod/shared/widgets/custom_button.dart';

import '../../../../shared/theme/custom_fonts.dart';

class EntryPage extends ConsumerStatefulWidget {
  const EntryPage({super.key});

  @override
  ConsumerState<EntryPage> createState() => _EntryPageState();
}

class _EntryPageState extends ConsumerState<EntryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 40.h,
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () {
                        ref.read(appFlowProvider.notifier).state = AppFlow.shell;
                      },
                      child: Row(
                        spacing: 6.w,
                        children: [
                          Text(
                            'Pular',
                            style: h3.copyWith(
                              color: AppColors.black,
                              fontSize: 18.sp,
                            ),
                          ),

                          Icon(
                            Icons.arrow_forward,
                            size: 18.r,
                            color: AppColors.black,
                          )
                        ],
                      ),
                    )
                  ],
                ),

                SizedBox(height: 94.h,),

                Image.asset(
                  'assets/images/splash_n_onboarding/entry.png',
                  scale: 4,
                ),

                SizedBox(height: 39.h,),

                Text(
                  'Está pronto para essa\naventura?',
                  style: h3.copyWith(
                    fontSize: 26.sp,
                    color: AppColors.black,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 16.h,),

                Text(
                  'Basta criar uma conta e começar a explorar\no mundo dos Pokémon hoje!',
                  style: h4.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.gray,
                  ),
                  textAlign: TextAlign.center,
                ),

                SizedBox(height: 32.h,),

                CustomButton(
                  onTap: () {  },
                  buttonContent: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Criar conta',
                        style: h2.copyWith(
                          color: AppColors.white,
                          fontSize: 18.sp,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 4.h,),

                CustomButton(
                  onTap: () {  },
                  buttonColor: AppColors.transparent,
                  buttonContent: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Ja tenho uma conta',
                        style: h2.copyWith(
                          color: AppColors.navyBlue,
                          fontSize: 18.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
