import 'package:flutter/material.dart';
class Custom_card extends StatelessWidget {
  const Custom_card({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
      ),
      child: Column(
        children: [
          Image.network(
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRVSo6e1ehISCjF8WCZLKhQe7cstmP9NG5Txw&s',
          ),
          Text('A Lovely pussy Cat'),
        ],
      ),
    );
  }
}
