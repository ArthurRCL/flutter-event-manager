import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/form_provider.dart';
import 'user_list_item.dart';

class UserListView extends StatelessWidget {
  const UserListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FormProvider>(
      builder: (context, formProvider, child) {
        if (formProvider.users.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(32.0),
              child: Text(
                'Nenhum usuário cadastrado ainda.',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ),
          );
        }
        
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: formProvider.users.length,
          itemBuilder: (context, index) {
            final user = formProvider.users[index];
            return UserListItem(user: user);
          },
        );
      },
    );
  }
}
