import '../entities/cart_item.dart';
import '../entities/product.dart';

abstract class ICartRepository {
  Future<List<CartItem>> getCartItems();
  Future<void> addToCart(Product product);
  Future<void> removeFromCart(int productId);
  Future<void> updateQuantity(int productId, int quantity);
  Future<void> clearCart();
  double getTotalAmount();
}
