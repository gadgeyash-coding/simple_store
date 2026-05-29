import '../../domain/entities/product.dart';
import '../../domain/repositories/i_product_repository.dart';
import '../models/product_model.dart';
import '../providers/api_service.dart';

class ProductRepositoryImpl implements IProductRepository {
  final ApiService apiService;

  ProductRepositoryImpl(this.apiService);

  @override
  Future<List<Product>> getProducts({int? limit, String? sort, String? category}) async {
    String endpoint = category != null ? '/products/category/$category' : '/products';
    
    Map<String, String> params = {};
    if (limit != null) params['limit'] = limit.toString();
    if (sort != null) params['sort'] = sort;

    final List<dynamic> response = await apiService.get(endpoint, params: params.isEmpty ? null : params);
    return response.map((item) => ProductModel.fromJson(item)).toList();
  }

  @override
  Future<Product> getProductDetails(int id) async {
    final response = await apiService.get('/products/$id');
    return ProductModel.fromJson(response);
  }

  @override
  Future<List<String>> getCategories() async {
    final List<dynamic> response = await apiService.get('/products/categories');
    return response.cast<String>();
  }

}
