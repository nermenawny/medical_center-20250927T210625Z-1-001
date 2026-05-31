import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:medical_center/Presentation/cubit/auth_cubit_cubit.dart';
import 'package:medical_center/Presentation/ui/widgets/pickimage.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Profile')),
      body: BlocConsumer<AuthCubit, AuthCubitState>(
        listener: (context, state) {
          if (state is AUthSuccess || state is SignUpSuccess) {
            context.read<AuthCubit>().getUserData();
          }
          if (state is ProfilePictureUploaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile picture updated')),
            );
          }
          if (state is ProfilePictureDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile picture deleted')),
            );
          }
          if (state is AuthError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        builder: (context, state) {
          if (state is GetUserLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is GetUserSuccess) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const PickImage(),
                  const SizedBox(height: 20),
                  Text('Name: ${state.user.name}', style: const TextStyle(fontSize: 18)),
                  Text('Email: ${state.user.email}', style: const TextStyle(fontSize: 18)),
                  Text('Phone: ${state.user.phone}', style: const TextStyle(fontSize: 18)),
                  Text(
                      'Gender: ${state.user.gender == 1 ? "Male" : "Female"}',
                      style: const TextStyle(fontSize: 18)),
                  Text('Age: ${state.user.age}', style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () async {
                      final picker = ImagePicker();
                      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
                      if (pickedFile != null) {

                       context.read<AuthCubit>().uploadImage(pickedFile);
                      }
                    },
                    child: const Text('Upload Profile Picture'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      context.read<AuthCubit>().deleteProfilePicture();
                    },
                    child: const Text('Delete Profile Picture'),
                  ),
                ],
              ),
            );
          } else {
            return const Center(child: Text('No user data found'));
          }
        },
      ),
    );
  }
}