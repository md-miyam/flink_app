import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/user_claim_link_controller.dart';

class UserClaimLinkView extends GetView<UserClaimLinkController> {
  const UserClaimLinkView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UserClaimLinkView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'UserClaimLinkView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
