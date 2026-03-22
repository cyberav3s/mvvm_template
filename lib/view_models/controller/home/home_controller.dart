import 'package:get/get.dart';
import 'package:mvvm_template/data/response/api_response.dart';
import 'package:mvvm_template/models/product_model.dart';
import 'package:mvvm_template/models/user_list_model.dart';
import 'package:mvvm_template/repositories/home_repo.dart';

class HomeController extends GetxController {
  final _api = HomeRepository();

  final requestStatus = Status.LOADING.obs;
  final userList = UserListModel().obs;
  RxList<ProductModel> products = <ProductModel>[].obs;
  RxString error = "".obs;

  void setRequestStatus(Status value) => requestStatus.value = value;
  void setUserList(UserListModel value) => userList.value = value;
  void setProducts(List<ProductModel> value) => products.value = value;
  void setError(String value) => error.value = value;

  void userListApi() {
    // setRequestStatus(Status.LOADING); // it causes error
    _api
        .userListApi()
        .then((value) {
          setRequestStatus(Status.COMPLETED);
          setUserList(value);
        })
        .onError((error, stackTrace) {
          setError(error.toString());
          setRequestStatus(Status.ERROR);
        });
  }

  void getProducts() {
    // setRequestStatus(Status.LOADING); // it causes error
    _api
        .getProducts()
        .then((value) {
          setRequestStatus(Status.COMPLETED);
          setProducts(value);
        })
        .onError((error, stackTrace) {
          setError(error.toString());
          setRequestStatus(Status.ERROR);
        });
  }

  // refresh
  void refreshApi() {
    setRequestStatus(Status.LOADING);
    _api
        .userListApi()
        .then((value) {
          setRequestStatus(Status.COMPLETED);
          setUserList(value);
        })
        .onError((error, stackTrace) {
          setError(error.toString());
          setRequestStatus(Status.ERROR);
        });
  }
}
