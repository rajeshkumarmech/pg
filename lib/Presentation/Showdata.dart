import 'package:flutter/material.dart';
import 'package:ps_software/Model/usermodel.dart';
import 'package:ps_software/Service/Rep/apicall.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({Key? key}) : super(key: key);

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final repo = UserRepository();
  late Future<List<Data>> _userFuture;

  @override
  void initState() {
    super.initState();
    _userFuture = repo.fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'User List',
          style: TextStyle(
            fontSize: isTablet ? 24 : 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: FutureBuilder<List<Data>>(
        future: _userFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: TextStyle(
                  fontSize: isTablet ? 20 : 16,
                  color: Colors.red,
                ),
                textAlign: TextAlign.center,
              ),
            );
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Text(
                'No users found',
                style: TextStyle(
                  fontSize: isTablet ? 20 : 16,
                  color: Colors.grey,
                ),
              ),
            );
          }

          final users = snapshot.data!;

          return LayoutBuilder(
            builder: (context, constraints) {
              final cardPadding = isTablet ? 16.0 : 10.0;
              final avatarRadius = isTablet ? 35.0 : 25.0;
              final titleFontSize = isTablet ? 20.0 : 16.0;
              final subtitleFontSize = isTablet ? 16.0 : 13.0;
              final cardElevation = isTablet ? 8.0 : 4.0;

              return ListView.builder(
                padding: EdgeInsets.all(cardPadding),
                itemCount: users.length,
                itemBuilder: (context, index) {
                  final user = users[index];

                  final firstLetter = (user.name != null &&
                          user.name!.isNotEmpty)
                      ? user.name!.substring(0, 1).toUpperCase()
                      : '?';

                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: cardElevation,
                    child: Padding(
                      padding: EdgeInsets.all(isTablet ? 12 : 8),
                      child: ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          radius: avatarRadius,
                          backgroundColor: Colors.blueAccent,
                          backgroundImage: (user.photo != null &&
                                  user.photo!.isNotEmpty)
                              ? NetworkImage(user.photo!)
                              : null,
                          child: (user.photo == null ||
                                  user.photo!.isEmpty)
                              ? Text(
                                  firstLetter,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: isTablet ? 22 : 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : null,
                        ),
                        title: Text(
                          user.name ?? 'No Name',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: titleFontSize,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Gender: ${user.gender ?? 'No Gender'}',
                                style: TextStyle(fontSize: subtitleFontSize),
                              ),
                              Text(
                                'Email: ${user.email ?? 'No Mail ID'}',
                                style: TextStyle(fontSize: subtitleFontSize),
                              ),
                              Text(
                                'Mobile: ${user.mobile ?? 'No Mobile'}',
                                style: TextStyle(fontSize: subtitleFontSize),
                              ),
                              Text(
                                'City: ${user.city ?? 'No City'}',
                                style: TextStyle(fontSize: subtitleFontSize),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
