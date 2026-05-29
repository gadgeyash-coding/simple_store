import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../domain/usecases/get_product_details_usecase.dart';
import '../../domain/usecases/get_categories_usecase.dart';

class ProductController extends GetxController {
  final GetProductsUseCase _getProductsUseCase;
  final GetProductDetailsUseCase _getProductDetailsUseCase;
  final GetCategoriesUseCase _getCategoriesUseCase;

  ProductController(
    this._getProductsUseCase,
    this._getProductDetailsUseCase,
    this._getCategoriesUseCase,
  );

  final RxList<Product> products = <Product>[].obs;
  final RxList<String> categories = <String>[].obs;
  final RxBool isLoading = false.obs;
  final RxString selectedCategory = ''.obs;
  final RxString searchQuery = ''.obs;
  
  // Pagination state
  final RxInt limit = 10.obs;
  Timer? _searchDebounce;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
    fetchProducts();
  }

  Future<void> loadCategories() async {
    try {
      final result = await _getCategoriesUseCase.execute();
      categories.assignAll(result);
    } catch (e) {
      debugPrint('Error loading categories: $e');
    }
  }

  Future<void> fetchProducts({bool isRefresh = false}) async {
    if (isRefresh) {
      limit.value = 10;
    }
    
    try {
      isLoading.value = true;
      final result = await _getProductsUseCase.execute(
        category: selectedCategory.value.isEmpty ? null : selectedCategory.value,
        query: searchQuery.value,
        limit: limit.value,
      );
      products.assignAll(result);
    } catch (e) {
      debugPrint('Error fetching products: $e');
      Get.snackbar(
        AppStrings.error, 
        AppStrings.connectionError,
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(16),
      );
    } finally {
      isLoading.value = false;
    }
  }

  void filterByCategory(String? category) {
    selectedCategory.value = category ?? '';
    fetchProducts(isRefresh: true);
  }

  void search(String query) {
    searchQuery.value = query;
    // Debounce search to avoid unnecessary API/Filtering calls while typing
    if (_searchDebounce?.isActive ?? false) _searchDebounce!.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 500), () {
      fetchProducts();
    });
  }

  void loadMore() {
    limit.value += 10;
    fetchProducts();
  }

  @override
  void onClose() {
    _searchDebounce?.cancel();
    super.onClose();
  }
}
