import '../entities/cart_item.dart';
import '../entities/product.dart';
import '../repositories/i_cart_repository.dart';

class GetCartItemsUseCase {
  final ICartRepository repository;
  GetCartItemsUseCase(this.repository);
  Future<List<CartItem>> execute() => repository.getCartItems();
}

class AddToCartUseCase {
  final ICartRepository repository;
  AddToCartUseCase(this.repository);
  Future<void> execute(Product product) => repository.addToCart(product);
}

class RemoveFromCartUseCase {
  final ICartRepository repository;
  RemoveFromCartUseCase(this.repository);
  Future<void> execute(int productId) => repository.removeFromCart(productId);
}

class UpdateCartQuantityUseCase {
  final ICartRepository repository;
  UpdateCartQuantityUseCase(this.repository);
  Future<void> execute(int productId, int quantity) => 
      repository.updateQuantity(productId, quantity);
}

class GetCartTotalUseCase {
  final ICartRepository repository;
  GetCartTotalUseCase(this.repository);
  double execute() => repository.getTotalAmount();
}
