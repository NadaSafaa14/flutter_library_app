import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static SharedPreferences? sharedPreferences;

  static init() async
  {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static SaveData({required String key , required dynamic value}) async
  {
    if(value is String)
    {
      await sharedPreferences!.setString(key, value);
    }
    else if(value is int)
    {
      await sharedPreferences!.setInt(key, value);
    }
    else if(value is double)
    {
      await sharedPreferences!.setDouble(key, value);
    }
    else if(value is bool)
    {
      await sharedPreferences!.setBool(key, value);
    }
    else 
    {
      throw ArgumentError("Value type is not valid");
    }
  }

  static GetData({required String key}) 
  {
    return sharedPreferences!.get(key);
  }

  static RemoveData({required String key}) async
  {
    await sharedPreferences!.remove(key);
  }

  static ClearData() async
  {
    await sharedPreferences!.clear();
  }
  
}