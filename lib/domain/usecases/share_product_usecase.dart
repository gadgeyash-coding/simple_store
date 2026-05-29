import '../entities/product.dart';

abstract class IShareService {
  Future<void> shareProduct(Product product);
}

class ShareProductUseCase {
  final IShareService shareService;

  ShareProductUseCase(this.shareService);

  Future<void> execute(Product product) async {
    await shareService.shareProduct(product);
  }
}
