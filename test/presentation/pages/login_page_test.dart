import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:simple_e_commerce_store/core/constants/app_strings.dart';
import 'package:simple_e_commerce_store/presentation/pages/login_page.dart';
import 'package:simple_e_commerce_store/presentation/controllers/auth_controller.dart';
import 'package:simple_e_commerce_store/domain/usecases/login_usecase.dart';
import 'package:simple_e_commerce_store/domain/usecases/logout_usecase.dart';
import 'package:simple_e_commerce_store/domain/repositories/i_auth_repository.dart';
import 'package:simple_e_commerce_store/domain/entities/user_entity.dart';

class MockAuthRepository implements IAuthRepository {
  @override
  UserEntity? get currentUser => null;
  @override
  Stream<UserEntity?> get authStateChanges => const Stream.empty();
  @override
  Future<UserEntity?> signInWithGoogle() async => null;
  @override
  Future<void> signOut() async {}
}

void main() {
  testWidgets('LoginPage should display welcome text and google button', (WidgetTester tester) async {
    final mockRepo = MockAuthRepository();
    
    // Dependency Injection for the test
    final loginUseCase = LoginUseCase(mockRepo);
    final logoutUseCase = LogoutUseCase(mockRepo);
    Get.put(AuthController(loginUseCase, logoutUseCase, mockRepo));

    await tester.pumpWidget(const GetMaterialApp(home: LoginPage()));

    // Assertions using AppStrings constants
    expect(find.text(AppStrings.welcomeTitle), findsOneWidget);
    expect(find.text(AppStrings.signInWithGoogle), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);

    // Clean up GetX after test
    Get.reset();
  });
}
