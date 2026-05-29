import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:simple_e_commerce_store/domain/entities/product.dart';
import 'package:simple_e_commerce_store/domain/entities/cart_item.dart';
import 'package:simple_e_commerce_store/domain/repositories/i_cart_repository.dart';
import 'package:simple_e_commerce_store/domain/usecases/cart_usecases.dart';
import 'package:simple_e_commerce_store/presentation/controllers/cart_controller.dart';

class MockCartRepository implements ICartRepository {
  final List<CartItem> _items = [];

  @override
  Future<List<CartItem>> getCartItems() async => _items;

  @override
  Future<void> addToCart(Product product) async {
    _items.add(CartItem(product: product, quantity: 1));
  }

  @override
  Future<void> removeFromCart(int productId) async {
    _items.removeWhere((item) => item.product.id == productId);
  }

  @override
  Future<void> updateQuantity(int productId, int quantity) async {
    final index = _items.indexWhere((item) => item.product.id == productId);
    if (index != -1) _items[index].quantity = quantity;
  }

  @override
  Future<void> clearCart() async => _items.clear();

  @override
  double getTotalAmount() {
    return _items.fold(0, (sum, item) => sum + (item.product.price * item.quantity));
  }
}

void main() {
  late CartController controller;
  late MockCartRepository mockRepo;

  setUp(() {
    mockRepo = MockCartRepository();
    controller = CartController(
      GetCartItemsUseCase(mockRepo),
      AddToCartUseCase(mockRepo),
      RemoveFromCartUseCase(mockRepo),
      UpdateCartQuantityUseCase(mockRepo),
      GetCartTotalUseCase(mockRepo),
    );
  });

  test('Cart should calculate total amount correctly', () async {
    final product = Product(
      id: 1,
      title: 'Test Product',
      price: 100.0,
      description: '',
      category: '',
      image: '',
      rating: Rating(rate: 4.5, count: 10),
    );

    await controller.addToCart(product);
    await controller.updateQuantity(1, 2);

    expect(controller.totalAmount, 200.0);
    expect(controller.itemCount, 2);
  });
}
