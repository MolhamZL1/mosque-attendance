import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'widgets/HomeViewBody.dart';

class SessionView extends StatelessWidget {
  const SessionView({super.key});

  @override
  Widget build(BuildContext context) {
    return SessionViewBody();
    //
    // BlocProvider(
    //   create: (context) =>
    //       HomeViewCubit(getIt.get<HomeViewRepo>())..getHomeView(),
    //   child: BlocBuilder<HomeViewCubit, HomeViewState>(
    //     builder: (context, state) {
    //       if (state is HomeViewLoading) {
    //         return CustomLoading();
    //       } else if (state is HomeViewError) {
    //         return CustomErrorMessage(message: state.failure);
    //       } else if (state is HomeViewSuccess) {
    //         return SessionViewBody();
    //       } else {
    //         return SizedBox();
    //       }
    //     },
    //   ),
    // );
  }
}
