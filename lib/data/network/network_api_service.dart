import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:mvvm_template/data/app_exception.dart';
import 'package:mvvm_template/data/network/base_api_service.dart';
import 'package:mvvm_template/core/constants/api_constants.dart';
import 'package:mvvm_template/core/utils/logger.dart';

class NetworkApiService extends BaseApiService {
  @override
  Future getApi(String url) async {
    dynamic responseJson;
    try {
      final response = await http
          .get(Uri.parse(url), headers: {'x-api-key': ApiConstants.apiKey})
          .timeout(const Duration(seconds: 10));
      responseJson = returnResponse(response);
    } on SocketException {
      throw NetworkException('No Internet Connection');
    }
    if (kDebugMode) {
      logD(responseJson);
    }
    return responseJson;
  }

  @override
  Future postApi(var data, String url) async {
    dynamic responseJson;
    try {
      final response = await http
          .post(
            Uri.parse(url),
            body: data,
            headers: {'x-api-key': ApiConstants.apiKey},
            // body: jsonEncode(data),
          )
          .timeout(const Duration(seconds: 10));
      responseJson = returnResponse(response);
    } on SocketException {
      throw NetworkException('No Internet Connection');
    }
    if (kDebugMode) {
      logD(responseJson);
    }
    return responseJson;
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 401:
      case 403:
        throw UnauthorisedException(response.body.toString());
      case 404:
        throw UnauthorisedException(response.body.toString());
      case 500:
      default:
        throw FetchDataException(
          'Error occurred while communication with server with status code : ${response.statusCode}',
        );
    }
  }
}
