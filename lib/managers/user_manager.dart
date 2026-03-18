import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/login_model.dart';
import '../models/profile_models.dart';
import '../models/register_models.dart';

class UserManager {
  // Singleton Pattern
  static final UserManager _instance = UserManager._();

  factory UserManager() {
    return _instance;
  }

  UserManager._();

  // data members
  String? profileId;

  // methods
  Future<void> logout() async {
    profileId = null;
  }

  Future<ProfileResponse?> getProfile(String id) async {
    try {
      // TODO 1 : get user profile by profile_id that obtains when logged in successfully.
      final url = 'https://cs356.azurewebsites.net/api/account/v1/profile?id=$id';
      final resp = await http.get(Uri.parse(url));

      // TODO 2 : check response status success (200)
      if (resp.statusCode != 200) {
      // In case unsuccessful
        return null;
      }

      // TODO 3 : convert response body to be profile object.
      final json = jsonDecode(resp.body);
      return ProfileResponse.fromJson(json);
    } on Exception {
      return null;
    }
  }

  Future<RegisterResponse?> register(
    String firstName,
    String lastName,
    String studentId,
    String email,
    String password,
  ) async {
    // TODO 1 : set up a URL for registering users.
    final url = 'https://cs356.azurewebsites.net/api/account/v1/register';

    // TODO 2 : set up headers for requests.
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'text/plain; charset=utf-8',
    };

    // TODO 3 : set up body data for requests.
    final body = {
      "studentId": studentId,
      "password": password,
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
    };

    try {
      // TODO 4 : post requests to web api with headers and body data.
      final resp = await http.post(Uri.parse(url), headers: headers, body: jsonEncode(body));

      // TODO 5 : decode json
      final json = jsonDecode(resp.body);

      // TODO 6 : convert the result from json (map) to be an object.
      final result = RegisterResponse.fromJson(json);

      // TODO 7 : check response status following Web API document.

      if (resp.statusCode != 201) {
        return RegisterResponse(
          isSuccess: false,
          message: 'Oops! could not register at the moment. \nError Code ${resp.statusCode} - ${result.message}',
        );
      }

      // TODO 8 : returns the registration result.
      return result;
    } on Exception catch (ex) {
      return RegisterResponse(
        isSuccess: false,
        message: 'Oops! could not register at the moment. \n${ex.toString()}',
      );
    }
  }

  Future<LoginResponseModel?> login(String email, String password) async {
    // TODO 1 : set up a URL for authenticating users.
    final url = 'https://cs356.azurewebsites.net/api/account/v1/login';

    // TODO 2 : set up headers for requests.
    final headers = {
      'Content-Type': 'application/json',
      'Accept': 'text/plain; charset=utf-8',
    };

    // TODO 3 : set up body data for requests.
    final body = {
      "email": email,
      "password": password,
    };

    // TODO 4 : post requests to web api with headers and body data.
    final resp = await http.post(Uri.parse(url), headers: headers, body: jsonEncode(body));

    try {
      // TODO 5 : decode json
      final json = jsonDecode(resp.body);

      // TODO 6 : convert the result from json (map) to be an object.
      final result = LoginResponseModel.fromJson(json);

      // TODO 7 : check response status following Web API document .

      if (resp.statusCode != 200) {
        return LoginResponseModel(
          isSuccess: false,
          message: 'Oops! could not Login at the moment. \nError Code ${resp.statusCode} - ${result.message}', profileId: '',
        );
      }

      // TODO 9 : store profile id for further steps.
      profileId = result.profileId;

      // TODO 10 : returns the authentication result.
      return result;
    } on Exception catch (e) {
      return LoginResponseModel(
        isSuccess: false,
        profileId: '',
        message: "Oops! something went wrong.\n${e.toString()}",
      );
    }
  }
}
