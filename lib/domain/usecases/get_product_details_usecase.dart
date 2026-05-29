import '../entities/product.dart';
import '../repositories/i_product_repository.dart';

class GetProductDetailsUseCase {
  final IProductRepository repository;

  GetProductDetailsUseCase(this.repository);

  Future<Product> execute(int id) async {
    return await repository.getProductDetails(id);
  }
}
