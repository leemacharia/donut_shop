import 'package:donut_shop/components/donut_model.dart';
import 'package:donut_shop/components/donut_service.dart';
import 'package:donut_shop/utilities/constants.dart' as constants;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DonutCard extends StatelessWidget {
  DonutModel? donutInfo;
  DonutCard({this.donutInfo});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        var donutService = Provider.of<DonutService>(context, listen: false);
        donutService.onDonutSelected(donutInfo!); // Pass context for navigation
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 150,
            padding: const EdgeInsets.all(10), // Reduced padding
            alignment: Alignment.bottomLeft,
            margin: const EdgeInsets.only(left: 10, top: 80, right: 10, bottom: 10), // Reduced bottom margin
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0.0, 4.0),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min, // Use min to avoid taking extra space
              children: [
                Text(
                  '${donutInfo!.name}',
                  style: const TextStyle(
                    color: constants.Utils.mainDark,
                    fontWeight: FontWeight.bold,
                    fontSize: 14, // Reduced font size
                  ),
                  overflow: TextOverflow.ellipsis, // Handle long names
                  maxLines: 1, // Limit to one line
                ),
                const SizedBox(height: 5), // Reduced spacing
                Container(
                  decoration: BoxDecoration(
                    color: constants.Utils.mainColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), // Reduced padding
                  child: Text(
                    '\$${donutInfo!.price!.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 11, // Reduced font size
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Hero(
              tag: donutInfo!.name!,
              child: Image.network(
                donutInfo!.imgUrl!,
                width: 150,
                height: 150,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ],
      ),
    );
  }
}