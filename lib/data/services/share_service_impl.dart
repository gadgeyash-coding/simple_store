import 'package:share_plus/share_plus.dart';
import '../../domain/entities/product.dart';
import '../../domain/usecases/share_product_usecase.dart';

class ShareServiceImpl implements IShareService {
  @override
  Future<void> shareProduct(Product product) async {
    final String content = 'Check out this product: ${product.title}\n\n'
        'Price: \$${product.price}\n'
        'Description: ${product.description}\n'
        'Image: ${product.image}';
    
    await Share.share(content, subject: product.title);
  }
}
