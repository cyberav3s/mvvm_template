// ignore_for_file: non_constant_identifier_names

abstract class BaseApiService {
  Future<dynamic> getApi(String url);
  Future<dynamic> postApi(dynamic data, String url);
}
