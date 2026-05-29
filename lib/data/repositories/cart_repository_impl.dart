import '../../domain/entities/cart_item.dart';
import '../../domain/entities/product.dart';
import '../../domain/repositories/i_cart_repository.dart';

class CartRepositoryImpl implements ICartRepository {
  final List<CartItem> _items = [];

  @override
  Future<List<CartItem>> getCartItems() async {
    return _items;
  }

  @override
  Future<void> addToCart(Product product) async {
    final index = _items.indexWhere((item) => item.product.id == product.id);
    if (index != -1) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product));
    }
  }

  @override
  Future<void> removeFromCart(int productId) async {
    _items.removeWhere((item) => item.product.id == productId);
  }

  @override
  Future<void> updateQuantity(int productId, int quantity) async {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index != -1) {
      if (quantity > 0) {
        _items[index].quantity = quantity;
      } else {
        _items.removeAt(index);
      }
    }
  }

  @override
  Future<void> clearCart() async {
    _items.clear();
  }

  @override
  double getTotalAmount() {
    return _items.fold(0, (sum, item) => sum + item.subtotal);
  }
}
