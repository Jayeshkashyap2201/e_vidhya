import 'package:e_vidhya/screens/student_view_screen.dart';
import 'package:e_vidhya/services/upload_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/Unit.dart';
import '../widgets/custom_video_player.dart';

class DetailScreen extends StatefulWidget {
  final List<Unit> name;
  final int index;

  const DetailScreen({super.key, required this.name, required this.index});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final TextEditingController _noteController = TextEditingController();
  List<Map<String, dynamic>> uploads = [];
  bool screenLoad = true;

  @override
  void initState() {
    super.initState();
    fetchUploads();
  }

  Future<void> fetchUploads() async {
    try {
      final unit = widget.name[widget.index];

      final response = await UploadService().supabase
          .from('uploads')
          .select()
          .eq('unit_id', unit.id)
          .order('created_at', ascending: false);

      if (!mounted) return;

      setState(() {
        uploads = List<Map<String, dynamic>>.from(response);
        screenLoad = false;
      });
    } catch (e) {
      print("FETCH ERROR: $e");

      if (!mounted) return;

      setState(() {
        screenLoad = false;
      });
    }
  }
  @override
  Widget build(BuildContext context) {
    if(screenLoad == true){
      return const Scaffold(body: Center(child: SpinKitPianoWave(color: Colors.grey,size: 50,)));
    }
    else{
      return Scaffold(
        floatingActionButton: FloatingActionButton(onPressed: (){
          final unit = widget.name[widget.index];
          Navigator.push(context, MaterialPageRoute(builder: (context)=>StudentViewScreen(unit: unit, uploads: uploads,)));
        },
        child: Icon(CupertinoIcons.person_crop_rectangle),
        ),
        backgroundColor: Colors.white,
        body: CustomScrollView(
          scrollDirection: Axis.vertical,
          slivers: [
            SliverAppBar(
              expandedHeight: 280,
              systemOverlayStyle: SystemUiOverlayStyle.dark,
              centerTitle: true,
              title: null,
              pinned: true,
              surfaceTintColor: Colors.green,
              backgroundColor: Colors.white,
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                // title: Text(widget.name[widget.index].name,style: TextStyle(color: Colors.black54),),
                background: Image.asset(
                  widget.name[widget.index].thumbnail,
                  fit: BoxFit.cover,
                  cacheWidth: 700,
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    CustomVideoPlayer(),
                    Text("Note:- Upload your Files by clicking the button"),
                    SizedBox(height: 20,),
                    GestureDetector(
                      onTap: () async {
                        try {
                          final uploadService = UploadService();
                          final unit = widget.name[widget.index];

                          await showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: const Text("Add a note"),
                                content: TextFormField(
                                  controller: _noteController,
                                  keyboardType: TextInputType.text,
                                  decoration: const InputDecoration(
                                    hintText: "Enter description",
                                    border: OutlineInputBorder(),
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Text("Cancel"),
                                  ),
                                  ElevatedButton(
                                    onPressed: () async {
                                      Navigator.pop(context);

                                      await uploadService.uploadFile(
                                        courseId: unit.courseId,
                                        unitId: unit.id,
                                        description: _noteController.text.trim(),
                                      );

                                      await fetchUploads();

                                      if (mounted) {
                                        Future.microtask(() {
                                          ScaffoldMessenger.of(
                                            context,
                                          ).showSnackBar(
                                            const SnackBar(
                                              content: Text(
                                                "Uploaded Successfully",
                                              ),
                                            ),
                                          );
                                        });
                                      }

                                      _noteController.clear();
                                    },
                                    child: const Text("Upload"),
                                  ),
                                ],
                              );
                            },
                          );
                        } catch (e) {
                          if (mounted) {
                            Future.microtask(() {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    "Error occurred, please try again",
                                  ),
                                ),
                              );
                            });
                          }
                        }
                      },
                      child: SizedBox(
                        height: 50,
                        width: 50,
                        child: Card(
                          elevation: 3,
                          shadowColor: Colors.black,
                          surfaceTintColor: Colors.blue,
                          child: Icon(Icons.add, size: 30),
                        ),
                      ),
                    ),
                    const SizedBox(height: 1.0),
                    screenLoad
                        ? const CircularProgressIndicator()
                        : uploads.isEmpty
                        ? const Text("No uploads yet")
                        : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: uploads.length,
                      itemBuilder: (context, index) {
                        final item = uploads[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          child: ListTile(
                            leading: const Icon(Icons.insert_drive_file),
                            title: Text(item['file_name'] ?? ''),
                            subtitle: Text(item['description'] ?? ''),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.open_in_new),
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
                                IconButton(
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
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }
  }
}
