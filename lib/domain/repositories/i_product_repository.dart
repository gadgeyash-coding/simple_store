import '../entities/product.dart';

abstract class IProductRepository {
  Future<List<Product>> getProducts({
    int? limit,
    String? sort,
    String? category,
  });
  Future<Product> getProductDetails(int id);
  Future<List<String>> getCategories();

}
