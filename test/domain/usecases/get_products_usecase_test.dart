import 'package:flutter_test/flutter_test.dart';
import 'package:simple_e_commerce_store/domain/entities/product.dart';
import 'package:simple_e_commerce_store/domain/repositories/i_product_repository.dart';
import 'package:simple_e_commerce_store/domain/usecases/get_products_usecase.dart';

class MockProductRepository implements IProductRepository {
  @override
  Future<List<Product>> getProducts({int? limit, String? sort, String? category}) async {
    return [
      Product(
        id: 1,
        title: 'iPhone',
        price: 999.0,
        description: 'Apple phone',
        category: 'electronics',
        image: '',
        rating: Rating(rate: 4.5, count: 100),
      ),
      Product(
        id: 2,
        title: 'T-shirt',
        price: 20.0,
        description: 'Cotton shirt',
        category: 'clothing',
        image: '',
        rating: Rating(rate: 4.0, count: 50),
      ),
    ];
  }

  @override
  Future<Product> getProductDetails(int id) => throw UnimplementedError();
  @override
  Future<List<String>> getCategories() => throw UnimplementedError();
}

void main() {
  late GetProductsUseCase useCase;
  late MockProductRepository mockRepository;

  setUp(() {
    mockRepository = MockProductRepository();
    useCase = GetProductsUseCase(mockRepository);
  });

  test('should return filtered products when search query is provided', () async {
    // Act
    final result = await useCase.execute(query: 'phone');

    // Assert
    expect(result.length, 1);
    expect(result[0].title, 'iPhone');
  });

  test('should return all products when no query is provided', () async {
    final result = await useCase.execute();
    expect(result.length, 2);
  });
}
