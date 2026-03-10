import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';

dynamic handleResponse(Response response) {
  switch (response.statusCode) {
    case 200:
      return response.data;
    case 400:
      Fluttertoast.showToast(msg: "Bad request (400)");
      break;
    case 401:
      Fluttertoast.showToast(msg: "Unauthorized (401)");
      break;
    case 403:
      Fluttertoast.showToast(msg: "Forbidden (403)");
      break;
    case 404:
      Fluttertoast.showToast(msg: "Not Found (404)");
      break;
    case 500:
      Fluttertoast.showToast(msg: "Internal server error (500)");
      break;
    default:
      Fluttertoast.showToast(
        msg:
            "Unexpected error: ${response.statusCode} ${response.statusMessage}",
      );
  }
  return null;
}
