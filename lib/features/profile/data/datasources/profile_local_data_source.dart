import 'dart:async';
import 'package:cleanarchitecturetemplate/features/profile/data/models/profile_model.dart';

class ProfileLocalDataSource {
  //getprofile function
  Future<ProfileModel> getProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));

    final Map<String, dynamic> dummyResponse = {
      'name': 'Youmna Saifullah',
      'email': 'xyz@gmail.com',
      'image_url': 'https://i.pravatar.cc/300?img=47',
    };

    return ProfileModel.fromJson(dummyResponse);
  }

  Future<void> logout() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
  }

  Future<void> deleteAccount() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
  }
}
