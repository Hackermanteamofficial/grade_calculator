import 'package:flutter/material.dart';

class TrayCard extends StatefulWidget {
  final subjectController;
  final creditController;
  final scoreController;

  TrayCard({
    super.key,
    required this.subjectController,
    required this.creditController,
    required this.scoreController,
  });

  @override
  State<TrayCard> createState() => _TrayCardState();
}

class _TrayCardState extends State<TrayCard> {

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: TextField(
              controller: widget.subjectController,
              decoration: InputDecoration(
                label: Text(
                  "Subject",
                  style: TextStyle(fontSize: 15, color: Colors.black45),
                ),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            flex: 1,
            child: TextField(
              controller: widget.creditController,
              decoration: InputDecoration(
                label: Text(
                  "Credit",
                  style: TextStyle(fontSize: 14, color: Colors.black45),
                ),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            flex: 1,
            child: TextField(
              controller: widget.scoreController,
              decoration: InputDecoration(
                label: Text(
                  "Score",
                  style: TextStyle(fontSize: 15, color: Colors.black45),
                ),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.delete_forever, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}
