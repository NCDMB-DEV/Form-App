import 'package:flutter/material.dart';

import '../../utils/data/data.dart';
import '../../utils/model/post_model.dart';

class UsersList extends StatelessWidget {

  UsersList({super.key});

  List<Post> postList = posts;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Users")),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text("Favorites Posts", style: TextStyle(fontSize: 20)),
              SizedBox(height: 10),
              SizedBox(
                height: 300,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children:  List.generate(5, (int postCount) => PostCard(post: postList[postCount]),)
                  ,
                ),
              ),
              SizedBox(height: 20),
              Text("Others Posts", style: TextStyle(fontSize: 20)),
              SizedBox(height: 10),
             ...List.generate(postList.length, (int postCount) => PostCard(post: postList[postCount],),),
            ],
          ),
        ),
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post});

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      margin: EdgeInsets.only(bottom: 10, right: 10),
      width: 300,
      decoration: BoxDecoration(
        color: Colors.white30,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(.4), spreadRadius: 2, blurRadius: .5, offset: Offset(2, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 50,
                child: Center(
                  child: Text(post.name[0].toUpperCase(), style: TextStyle(fontSize: 35, fontWeight: FontWeight.bold)),
                ),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text(post.name), Text(post.date), Text("@${post.username}")],
              ),
              Spacer(),
              Icon(Icons.more),
            ],
          ),
          SizedBox(height: 6),
          //! Post Text
          Text(post.post),
        ],
      ),
    );
  }
}
