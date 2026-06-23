import 'package:e_commerce/models/product_Model.dart';
import 'package:e_commerce/utilis/all_colors.dart';
import 'package:e_commerce/utilis/all_styles.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductDetailsScreen extends StatefulWidget {
  final productModels product;
  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int quantity = 1;
  String selectedSize = 'M';
  bool isFavorite = false;

  final List<String> sizes = ['S', 'M', 'L', 'XL'];

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    return Scaffold(
      backgroundColor: AllColors.whiteColors,
      body: Stack(
        children: [
          // Scrolling content
          CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // Beautiful SliverAppBar for the Product Image
              SliverAppBar(
                expandedHeight: 400,
                elevation: 0,
                pinned: true,
                stretch: true,
                backgroundColor: AllColors.whiteColors,
                leading: Padding(
                  padding: const EdgeInsets.only(left: 15.0),
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withValues(alpha: 0.9),
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, size: 18),
                      color: AllColors.secondaryColors,
                      onPressed: () => Get.back(),
                    ),
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: CircleAvatar(
                      backgroundColor: Colors.white.withValues(alpha: 0.9),
                      child: IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          size: 20,
                          color: Colors.red,
                        ),
                        onPressed: () {
                          setState(() {
                            isFavorite = !isFavorite;
                          });
                        },
                      ),
                    ),
                  ),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: 'product_${product.id}',
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Container(
                          color: AllColors.greyColors,
                          child: product.image != null && product.image!.isNotEmpty
                              ? Image.network(
                                  product.image!,
                                  fit: BoxFit.contain,
                                )
                              : const Icon(Icons.image, size: 100),
                        ),
                        // Soft vignette/gradient overlay at the bottom of the image
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withValues(alpha: 0.05),
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Product Info Content
              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: AllColors.whiteColors,
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Drag Indicator
                        Center(
                          child: Container(
                            width: 50,
                            height: 5,
                            margin: const EdgeInsets.only(bottom: 20),
                            decoration: BoxDecoration(
                              color: Colors.grey[300],
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        // Category & Rating Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                              decoration: BoxDecoration(
                                color: AllColors.greyColors,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                (product.category ?? 'General').toUpperCase(),
                                style: AllStyles.categoryTextStyle.copyWith(
                                  color: AllColors.primaryColors,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                const Icon(Icons.star, color: Colors.amber, size: 20),
                                const SizedBox(width: 4),
                                Text(
                                  '${product.rating?.rate ?? 0.0}',
                                  style: AllStyles.subtitleTextStyles.copyWith(fontSize: 14),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '(${product.rating?.count ?? 0} reviews)',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: AllColors.lightGreyColors,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),

                        // Title
                        Text(
                          product.title ?? 'No Name Product',
                          style: AllStyles.titleTextStyles.copyWith(
                            color: AllColors.secondaryColors,
                            fontSize: 22,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 15),

                        // Price
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '৳${product.price ?? 0}',
                              style: AllStyles.priceTextStyle.copyWith(
                                fontSize: 26,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(width: 10),
                            // Mock Original Price
                            Text(
                              '৳${((product.price ?? 0) * 1.3).toStringAsFixed(0)}',
                              style: TextStyle(
                                fontSize: 16,
                                color: AllColors.lightGreyColors,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 25),

                        // Size Selection
                        Text(
                          'Select Size',
                          style: AllStyles.subtitleTextStyles.copyWith(fontSize: 16),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: sizes.map((size) {
                            bool isSelected = selectedSize == size;
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedSize = size;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 12),
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: isSelected ? AllColors.primaryColors : AllColors.greyColors,
                                  shape: BoxShape.circle,
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: AllColors.primaryColors.withValues(alpha: 0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          )
                                        ]
                                      : null,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  size,
                                  style: TextStyle(
                                    color: isSelected ? Colors.white : AllColors.secondaryColors,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 25),

                        // Description
                        Text(
                          'Description',
                          style: AllStyles.subtitleTextStyles.copyWith(fontSize: 16),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          product.description ?? 'No description available for this product.',
                          style: TextStyle(
                            fontSize: 14,
                            color: AllColors.lightGreyColors,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 120), // Padding for sticky bottom button
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // Sticky Bottom Actions
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: BoxDecoration(
                color: AllColors.whiteColors,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(25),
                  topRight: Radius.circular(25),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    // Quantity Selector
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AllColors.greyColors,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              if (quantity > 1) {
                                setState(() {
                                  quantity--;
                                });
                              }
                            },
                            icon: const Icon(Icons.remove, size: 18),
                            color: AllColors.secondaryColors,
                            constraints: const BoxConstraints(),
                            padding: const EdgeInsets.all(8),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10.0),
                            child: Text(
                              '$quantity',
                              style: AllStyles.subtitleTextStyles.copyWith(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                quantity++;
                              });
                            },
                            icon: const Icon(Icons.add, size: 18),
                            color: AllColors.secondaryColors,
                            constraints: const BoxConstraints(),
                            padding: const EdgeInsets.all(8),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 15),

                    // Add to Cart Button
                    Expanded(
                      child: Container(
                        height: 55,
                        decoration: BoxDecoration(
                          gradient: AllColors.primaryGradient,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: AllColors.primaryColors.withValues(alpha: 0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            Get.snackbar(
                              'Added to Cart',
                              '${product.title} has been added to your shopping cart.',
                              snackPosition: SnackPosition.BOTTOM,
                              backgroundColor: AllColors.secondaryColors.withValues(alpha: 0.9),
                              colorText: Colors.white,
                              margin: const EdgeInsets.all(15),
                              borderRadius: 15,
                              duration: const Duration(seconds: 2),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.shopping_bag_outlined, color: Colors.white),
                              const SizedBox(width: 10),
                              Text(
                                'Add to Cart',
                                style: TextStyle(
                                  color: AllColors.whiteColors,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
