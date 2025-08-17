import 'package:donut_shop/components/donut_model.dart';
import 'package:donut_shop/components/donut_service.dart';
import 'package:donut_shop/components/donut_shopping_cart_badge.dart';
import 'package:donut_shop/components/donut_shopping_cart_service.dart';
import 'package:donut_shop/utilities/constants.dart' as constants;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class DonutShopDetails extends StatefulWidget {
  @override
  State<DonutShopDetails> createState() => _DonutShopDetailsState();
}

class _DonutShopDetailsState extends State<DonutShopDetails> 
    with SingleTickerProviderStateMixin{

  DonutModel? selectedDonut;
  AnimationController? controller;
  Animation<double>? rotationAnimation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      duration: const Duration(
        seconds: 20), 
        vsync: this)..repeat();

    rotationAnimation = Tween<double>(begin: 0, end: 1)
    .animate(CurvedAnimation(
      parent: controller!, curve: Curves.linear));
  }

  @override
  void dispose() {
    controller!.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    DonutService donutService = Provider.of<DonutService>(context, listen: false);
    selectedDonut = donutService.getSelecteDonut(); // Note: Check if 'getSelecteDonut' is a typo (should be 'getSelectedDonut')
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: constants.Utils.mainDark),
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: SizedBox(
          width: 120,
          child: Image.network(constants.Utils.donutLogoRedText),
        ),
        actions: [
        DonutShoppingCartBadge()
      ],
      ),
      body: Column(
        children: [
          Container(
            height: MediaQuery.of(context).size.height / 2.2,
            child: Stack(
              children: [
                Positioned(
                  top: -40,
                  right: -130,
                  child: Hero(tag: selectedDonut!.name!, 
                  child: RotationTransition(turns: rotationAnimation!,
                    child: Image.network(
                      selectedDonut!.imgUrl!,
                      width: MediaQuery.of(context).size.width * 1.2,
                      fit: BoxFit.contain,
                    ),
                  ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          '${selectedDonut!.name!}',
                          style: TextStyle(
                            color: constants.Utils.mainDark,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                          overflow: TextOverflow.visible,
                          softWrap: true,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.favorite_outline),
                        color: constants.Utils.mainDark,
                        onPressed: () {},
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                    decoration: BoxDecoration(
                      color: constants.Utils.mainDark,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '\$${selectedDonut!.price!.toStringAsFixed(2)}',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                  SizedBox(height: 8),
                  Expanded(
                    child: Text(
                      '${selectedDonut!.description!}',
                      style: TextStyle(fontSize: 12),
                      overflow: TextOverflow.visible,
                      softWrap: true,
                    ),
                  ),
                  Consumer<DonutShoppingCartService>(
                    builder: (context, cartService, child) {
                      if (!cartService.isDonutInCart(selectedDonut!)) {
                        return GestureDetector(
                          onTap: () {
                            cartService.addToCart(selectedDonut!);
                          },
                          child: Container(
                            margin: EdgeInsets.only(top: 20),
                            alignment: Alignment.center,
                            padding: EdgeInsets.only(
                                left: 20, right: 20, top: 15, bottom: 20),
                            decoration: BoxDecoration(
                              color: constants.Utils.mainDark.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(50),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.shopping_cart,
                                    color: constants.Utils.mainDark),
                                SizedBox(width: 5),
                                Text(
                                  'Add to Cart',
                                  style: TextStyle(
                                      color: constants.Utils.mainDark),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                     return Padding(
                        padding: EdgeInsets.only(top: 30, bottom: 30),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check_rounded, color: constants.Utils.mainDark),
                            SizedBox(width: 20),
                            Text('Added to Cart', style: TextStyle(
                              fontWeight: FontWeight.bold, color: constants.Utils.mainDark)
                            )
                          ],
                        ),
                      );
                    }
                  )


                ],
              ),
            )
          )
        ]
      )
    );
  }
}