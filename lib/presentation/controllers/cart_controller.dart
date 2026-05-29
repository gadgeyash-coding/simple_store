import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/cart_usecases.dart';

class CartController extends GetxController {
  final GetCartItemsUseCase _getCartItemsUseCase;
  final AddToCartUseCase _addToCartUseCase;
  final RemoveFromCartUseCase _removeFromCartUseCase;
  final UpdateCartQuantityUseCase _updateCartQuantityUseCase;
  final GetCartTotalUseCase _getCartTotalUseCase;

  CartController(
    this._getCartItemsUseCase,
    this._addToCartUseCase,
    this._removeFromCartUseCase,
    this._updateCartQuantityUseCase,
    this._getCartTotalUseCase,
  );

  final RxList<CartItem> cartItems = <CartItem>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadCart();
  }

  Future<void> _loadCart() async {
    final items = await _getCartItemsUseCase.execute();
    cartItems.assignAll(items);
  }

  Future<void> addToCart(Product product) async {
    await _addToCartUseCase.execute(product);
    await _loadCart();
    Get.snackbar(
      AppStrings.cartUpdated, 
      '${product.title} ${AppStrings.productAdded}',
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }

  Future<void> removeFromCart(int productId) async {
    await _removeFromCartUseCase.execute(productId);
    await _loadCart();
  }

  Future<void> updateQuantity(int productId, int quantity) async {
    await _updateCartQuantityUseCase.execute(productId, quantity);
    await _loadCart();
  }

  double get totalAmount => _getCartTotalUseCase.execute();
  
  int get itemCount => cartItems.fold(0, (sum, item) => sum + item.quantity);
}
