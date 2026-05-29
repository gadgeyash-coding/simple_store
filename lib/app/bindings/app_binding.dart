import 'package:get/get.dart';
import '../../data/providers/api_service.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../data/services/share_service_impl.dart';
import '../../domain/repositories/i_auth_repository.dart';
import '../../domain/repositories/i_cart_repository.dart';
import '../../domain/repositories/i_product_repository.dart';
import '../../domain/usecases/cart_usecases.dart';
import '../../domain/usecases/get_categories_usecase.dart';
import '../../domain/usecases/get_product_details_usecase.dart';
import '../../domain/usecases/get_products_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/share_product_usecase.dart';
import '../../presentation/controllers/auth_controller.dart';
import '../../presentation/controllers/cart_controller.dart';
import '../../presentation/controllers/product_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // 1. Providers & Services
    Get.lazyPut(() => ApiService(), fenix: true);
    Get.lazyPut<IShareService>(() => ShareServiceImpl(), fenix: true);

    // 2. Repositories
    Get.lazyPut<IAuthRepository>(() => AuthRepositoryImpl(), fenix: true);
    Get.lazyPut<IProductRepository>(() => ProductRepositoryImpl(Get.find()), fenix: true);
    Get.lazyPut<ICartRepository>(() => CartRepositoryImpl(), fenix: true);

    // 3. Use Cases
    Get.lazyPut(() => LoginUseCase(Get.find()), fenix: true);
    Get.lazyPut(() => LogoutUseCase(Get.find()), fenix: true);
    Get.lazyPut(() => GetProductsUseCase(Get.find()), fenix: true);
    Get.lazyPut(() => GetProductDetailsUseCase(Get.find()), fenix: true);
    Get.lazyPut(() => GetCategoriesUseCase(Get.find()), fenix: true);
    Get.lazyPut(() => ShareProductUseCase(Get.find<IShareService>()), fenix: true);

    // Cart Use Cases
    Get.lazyPut(() => GetCartItemsUseCase(Get.find()), fenix: true);
    Get.lazyPut(() => AddToCartUseCase(Get.find()), fenix: true);
    Get.lazyPut(() => RemoveFromCartUseCase(Get.find()), fenix: true);
    Get.lazyPut(() => UpdateCartQuantityUseCase(Get.find()), fenix: true);
    Get.lazyPut(() => GetCartTotalUseCase(Get.find()), fenix: true);

    // 4. Controllers
    Get.put(AuthController(Get.find(), Get.find(), Get.find()), permanent: true);
    Get.lazyPut(() => ProductController(Get.find(), Get.find(), Get.find()), fenix: true);
    Get.lazyPut(() => CartController(
      Get.find(),
      Get.find(),
      Get.find(),
      Get.find(),
      Get.find(),
    ), fenix: true);
  }
}
