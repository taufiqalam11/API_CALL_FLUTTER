import 'package:get/get.dart';
import 'package:getx_api/model/user_model.dart';
import 'package:getx_api/service/api_service.dart';

class userController extends GetxController {
  var isLoading = true.obs;
  var userList = <UserModel>[].obs;

  fetchUsers() async {
    try {
      isLoading(true);
      var userData = await apiService().fetchUserData();

      userList.addAll(userData);
    } catch (e) {
      print("error fetching user data $e");
    } finally {
      isLoading(false);
    }
  }

  @override
  void onInit() {
    fetchUsers();
    super.onInit();
  }
}
