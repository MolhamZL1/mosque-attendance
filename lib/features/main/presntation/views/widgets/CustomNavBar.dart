import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubits/nav_bar/nav_bar_cubit.dart';

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: context.watch<NavBarCubit>().currentIndex,
      onTap: (index) {
        context.read<NavBarCubit>().changeIndex(index);
      },
      items: [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "الجلسات"),
        BottomNavigationBarItem(icon: Icon(Icons.people), label: "الطلاب"),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: "الملف الشخصي",
        ),
      ],
    );
  }
}
