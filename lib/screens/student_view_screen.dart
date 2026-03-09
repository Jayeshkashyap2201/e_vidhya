import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/Unit.dart';

class StudentViewScreen extends StatefulWidget {
  final Unit unit;
  final List<Map<String, dynamic>> uploads;
  const StudentViewScreen({super.key, required this.unit, required this.uploads});

  @override
  State<StudentViewScreen> createState() => _StudentViewScreenState();
}

class _StudentViewScreenState extends State<StudentViewScreen> {
  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: CustomScrollView(
        scrollDirection: Axis.vertical,
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            elevation: 3,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(widget.unit.thumbnail,fit: BoxFit.cover,),
            ),
          ),
      SliverList(
        delegate: SliverChildBuilderDelegate(
          childCount: widget.uploads.length,
          (context, index) {
            final item = widget.uploads[index];
            return Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Card(
                margin: const EdgeInsets.symmetric(
                    horizontal: 15, vertical: 5),
                child: ListTile(
                  title: Text(item['file_name'] ?? ''),
                  subtitle: Text(item['description'] ?? ''),
                  trailing: IconButton(
                    icon: const Icon(Icons.download),
                    onPressed: () async {
                      final url = item['file_url'];
                      if (url != null) {
                        await launchUrl(
                          Uri.parse(url),
                          mode: LaunchMode.externalApplication,
                        );
                      }
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
        ],
      ),
    );
  }
}
