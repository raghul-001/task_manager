import 'package:dio/dio.dart';
import 'package:task_manager/core/constatnt.dart';
import 'package:task_manager/core/network/handle_response.dart';
import 'package:task_manager/main.dart';

ApiService apiservice = ApiService();

class ApiService {
  final dio = Dio(
    BaseOptions(
      headers: {
        "Authorization": "Bearer $userToken",
        "Content-Type": "application/json",
      },
      baseUrl:
          'https://firestore.googleapis.com/v1/projects/task-manager-273bd/databases/(default)/documents/',
    ),
  );
  Future get(String endpoint) async {
    final response = await dio.get(endpoint);
    return handleResponse(response);
  }

  Future patch(String endpoint, dynamic req) async {
    final response = await dio.patch(endpoint, data: req);
    return handleResponse(response);
  }

  Future post(String endpoint, dynamic req) async {
    final response = await dio.post(endpoint, data: req);
    return handleResponse(response);
  }

  Future delete(String endpoint) async {
    final response = await dio.delete(endpoint);
    return handleResponse(response);
  }
}
