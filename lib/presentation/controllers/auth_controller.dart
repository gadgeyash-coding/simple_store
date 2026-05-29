import 'package:get/get.dart';
import '../../core/constants/app_strings.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/repositories/i_auth_repository.dart';

class AuthController extends GetxController {
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  final IAuthRepository _authRepository;

  AuthController(this._loginUseCase, this._logoutUseCase, this._authRepository);

  final Rxn<UserEntity> _user = Rxn<UserEntity>();
  UserEntity? get user => _user.value;

  final RxBool _isLoading = false.obs;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    super.onInit();
    // Bind current user and listen to changes
    _user.value = _authRepository.currentUser;
    _user.bindStream(_authRepository.authStateChanges);
  }

  Future<void> login() async {
    try {
      _isLoading.value = true;
      final result = await _loginUseCase.execute();
      if (result != null) {
        Get.offAllNamed('/home');
      }
    } catch (e) {
      Get.snackbar(
        AppStrings.loginFailed, 
        e.toString(), 
        snackPosition: SnackPosition.BOTTOM
      );
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _logoutUseCase.execute();
    Get.offAllNamed('/login');
  }
}
