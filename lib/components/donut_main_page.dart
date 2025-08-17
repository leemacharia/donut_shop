import 'package:donut_shop/components/donut_list.dart';
import 'package:donut_shop/components/donut_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:donut_shop/components/donut_pager.dart';
import 'package:donut_shop/pages/home/home.dart';

class DonutMainPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DonutPager(),
        DonutFilterBar(),
        Expanded(
          child: Consumer<DonutService>(
            builder: (context, donutService, child) {
              return DonutList(donuts: donutService.filteredDonuts);
            },
          ),
        ),
      ],
    );
  }
}