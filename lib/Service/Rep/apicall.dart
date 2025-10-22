import 'dart:io';

import 'package:dio/dio.dart';
import 'package:ps_software/Model/usermodel.dart';
import 'package:ps_software/Service/Rep/Url.dart';

class UserRepository {
  final Url url = Url();
  final Dio _dio = Dio();

  Future<List<Data>> fetchUsers() async {
    try {
      final response = await _dio.get(Url.baseUrl + Url.usersEndpoint);
      if (response.statusCode == 200 && response.data != null) {
        List data = (response.data['data'] ?? []) as List;
        return data.map((json) => Data.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load users');
      }
    } on DioException catch (e) {
      throw Exception('Error: ${e.response?.data ?? e.message}');
    }
  }

  Future<Response> registerUser({
    required String name,
    required String gender,
    required String mobile,
    required String email,
    required String address,
    required String city,
    File? photo,
  }) async {
    try {
      FormData formData = FormData.fromMap({
        'name': name,
        'gender': gender,
        'mobile': mobile,
        'email': email,
        'address': address,
        'city': city,
        if (photo != null)
          'photo': await MultipartFile.fromFile(photo.path,
              filename: photo.path.split('/').last),
      });

      Response response = await _dio.post(
        Url.baseUrl + Url.registerEndpoint,
        data: formData,
       
      );

      return response;
    } catch (e) {
      rethrow;
    }
  }
}
