import 'package:shared_preferences/shared_preferences.dart';

class TokenServices {
  static Future<void> saveToken(String token) async{
    final preference = await SharedPreferences.getInstance();
    await preference.setString("token", token);
  }

  static Future<String?> getToken() async{
    final preference = await SharedPreferences.getInstance();
    return await preference.getString("token");
  }

  static Future<String?> clearToken() async{
    final preference = await SharedPreferences.getInstance();
    await preference.remove("token");
  }
}