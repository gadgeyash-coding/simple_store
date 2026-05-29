import '../entities/product.dart';
import '../repositories/i_product_repository.dart';

class GetProductsUseCase {
  final IProductRepository repository;

  GetProductsUseCase(this.repository);

  /// Executes the product retrieval.
  /// Handles category filtering and pagination (limit) via the repository.
  /// Handles search (query) by filtering the results in the business logic layer.
  Future<List<Product>> execute({
    String? category,
    int? limit,
    String? query,
  }) async {
    // 1. Fetch products from the repository
    List<Product> products = await repository.getProducts(
      category: category,
      limit: limit,
    );

    // 2. Search Logic: FakeStoreAPI doesn't have a native search endpoint.
    // We filter by title or description to meet the technical requirement.
    if (query != null && query.isNotEmpty) {
      final lowercaseQuery = query.toLowerCase();
      return products.where((product) {
        return product.title.toLowerCase().contains(lowercaseQuery) ||
            product.description.toLowerCase().contains(lowercaseQuery);
      }).toList();
    }

    return products;
  }
}
