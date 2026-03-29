import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getx_api/controller/user_controller.dart';
import 'package:http/http.dart';

class UserView extends StatelessWidget {
  var UserController = Get.put(userController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Data")),
      body: Center(
        child: Column(
          children: [
            Container(
              width: 550,
              child: Obx(() {
                if (UserController.isLoading.value) {
                  return const Center(child: CircularProgressIndicator());
                }
                return ListView.builder(
                  itemCount: UserController.userList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Container(
                        color: Colors.lightBlue,
                        child: ListTile(
                          title: Text(UserController.userList[index].name),
                          subtitle: Text(UserController.userList[index].email),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
