import 'package:shared_preferences/shared_preferences.dart';

class SessionHelper{
  static Future saveUserId(
      String id
      ) async {
    final prefs=
    await SharedPreferences
        .getInstance();
    await prefs.setString(
        "userId",
        id
    );
  }
  static Future<String?>
  getUserId() async {
    final prefs=
    await SharedPreferences
        .getInstance();
    return prefs.getString(
        "userId"
    );
  }
  static Future clearSession()
  async{
    final prefs=
    await SharedPreferences
        .getInstance();
    await prefs.clear();
  }
}