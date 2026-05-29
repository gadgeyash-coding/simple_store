import '../repositories/i_product_repository.dart';

class GetCategoriesUseCase {
  final IProductRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<List<String>> execute() async {
    return await repository.getCategories();
  }
}