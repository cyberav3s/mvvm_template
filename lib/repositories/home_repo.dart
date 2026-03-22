import 'package:mvvm_template/data/network/network_api_service.dart';
import 'package:mvvm_template/models/product_model.dart';
import 'package:mvvm_template/models/user_list_model.dart';
import 'package:mvvm_template/core/constants/api_constants.dart';

class HomeRepository {
  final _apiService = NetworkApiService();

  Future<UserListModel> userListApi() async {
    dynamic response = await _apiService.getApi(ApiConstants.userListUrl);
    return UserListModel.fromJson(response);
  }

  Future<List<ProductModel>> getProducts() async {
    dynamic response = await _apiService.getApi(ApiConstants.getProducts);
    return List<ProductModel>.from(
      (response as List).map((e) => ProductModel.fromJson(e)),
    );
  }
}
