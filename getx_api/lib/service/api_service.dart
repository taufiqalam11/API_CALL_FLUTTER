import 'package:getx_api/model/user_model.dart';
import 'package:http/http.dart' as http;

class apiService {
  Future<List<UserModel>> fetchUserData() async {
    var Url = "https://jsonplaceholder.typicode.com/users";

    var responce = await http.get(Uri.parse(Url));

    if (responce.statusCode == 200) {
      return userModelFromJson(responce.body);
    } else {
      throw Exception("network error");
    }
  }
}
