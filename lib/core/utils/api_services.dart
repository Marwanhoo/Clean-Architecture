import 'dart:io';

import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';


class ApiServices {
  final Dio _dio;
  ApiServices(this._dio);

  /// GET Request

  // get request dio
  Future<Map<String, dynamic>> get({required String url}) async {
    var response = await _dio.get(url);
    return response.data;
  }

  // get request with interceptors
  Future<Response> getRequest({
    required String baseUrl,
    required String path,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    Dio dio = Dio(
      BaseOptions(
        //baseUrl: baseUrl,
        validateStatus: (status) => true,
      ),
    );
    dio.interceptors.add(PrettyDioLogger());

    Response response = await dio.get(
      baseUrl + path,
      queryParameters: queryParameters,
      options: Options(headers: headers),
    );
    return response;
  }

  // get request without interceptors
  Future<Response> getOldRequest({
    required String baseUrl,
    required String path,
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? headers,
  }) async {
    Response response =
    await Dio(
      BaseOptions(baseUrl: baseUrl, validateStatus: (status) => true),
    ).get(
      path,
      queryParameters: queryParameters,
      options: Options(headers: headers),
    );
    return response;
  }

  /// Post Request

  // post request dio interceptors
  Future<Response> postRequest({
    required String baseUrl,
    required String path,
    Map<String, dynamic>? queryParameters,
    Object? data,
    Map<String, dynamic>? headers,
  }) async {
    Dio dio = Dio(
      BaseOptions(
        //baseUrl: baseUrl,
        validateStatus: (status) => true,
      ),
    );
    dio.interceptors.add(PrettyDioLogger());

    Response response = await dio.post(
      baseUrl + path,
      queryParameters: queryParameters,
      data: data, // Body form-data
      options: Options(headers: headers),
    );
    return response;
  }

  // post request dio without interceptors
  Future<Response> postRequestAdvanced(
      String baseUrl,
      String path,
      Map<String, dynamic> queryParameters,
      ) async {
    Response response = await Dio(
      BaseOptions(baseUrl: baseUrl),
    ).post(path, queryParameters: queryParameters);
    return response;
  }
}