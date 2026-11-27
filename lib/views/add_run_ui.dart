// ignore_for_file: sort_child_properties_last
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_run_tracker_app/models/run.dart';
import 'package:flutter_run_tracker_app/services/supabase_service.dart';
import 'package:image_picker/image_picker.dart';

class AddRunUI extends StatefulWidget {
  const AddRunUI({super.key});

  @override
  State<AddRunUI> createState() => _AddRunUIState();
}

class _AddRunUIState extends State<AddRunUI> {
  //ควบคุม TextField
  TextEditingController runWhereCtrl = TextEditingController();
  TextEditingController runPersonCtrl = TextEditingController();
  TextEditingController runDistanceCtrl = TextEditingController();

  /*
  //---------------------------------------------------------
  // ตัวแปรเก็บไฟล์รูปภาพที่เลือกจากกล้องหรือ Gallery
  File? imageFileSelected;

  // เมธอดของการเปิดกล้องเพื่อถ่ายรูป
  Future<void> selectImageFromCamera() async {
    //เปิดกล้องเพื่อถ่ายรูป
    final pickImage = await ImagePicker()
        .pickImage(source: ImageSource.camera, imageQuality: 80);

    //ตรวจสอบว่าได้ถ่ายหรือยกเลิก
    if (pickImage != null) {
      setState(() {
        imageFileSelected = File(pickImage.path);
      });
    }
  }

  // เมธอดของการเปิด Gallery เพื่อเลือกรูปภาพ
  Future<void> selectImageFromGallery() async {
    //เปิด Gallery เพื่อเลือกรูปภาพ
    final pickImage = await ImagePicker()
        .pickImage(source: ImageSource.gallery, imageQuality: 80);

    //ตรวจสอบว่าได้เลือกหรือยกเลิก
    if (pickImage != null) {
      setState(() {
        imageFileSelected = File(pickImage.path);
      });
    }
  }
  //---------------------------------------------------------
  */

  //----
  // ตัวแปรเก็บไฟล์รูปภาพที่เลือกจากกล้องหรือ Gallery
  Uint8List? imageBytes;
  XFile? pickImage;

  // เมธอดของการเปิดกล้องเพื่อถ่ายรูป
  Future<void> selectImageFromCamera() async {
    //เปิดกล้องเพื่อถ่ายรูป
    pickImage = await ImagePicker()
        .pickImage(source: ImageSource.camera, imageQuality: 80);

    //ตรวจสอบว่าได้ถ่ายหรือยกเลิก
    if (pickImage != null) {
      final bytes = await pickImage!.readAsBytes();
      setState(() {
        imageBytes = bytes;
      });
    }
  }
  //----

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ส่วนของ appBar
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 2, 18, 84),
        title: Text(
          'Run Tracker (เพิ่ม)',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
          ),
        ),
      ),
      // ส่วนของ body
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(
            top: 65,
            left: 40,
            right: 40,
            bottom: 50,
          ),
          child: Center(
            child: Column(
              children: [
                // ternary operator -> ____ ? ____ : ______
                /*
                imageFileSelected == null
                    ? InkWell(
                        // หรือใช้ GestureDetector() ก็ได้
                        onTap: () {
                          // เปิดกล้องเพื่อถ่ายรูป หรือเปิด Gallery เพื่อเลือกรูปภาพ
                          selectImageFromCamera();
                        },
                        child: Icon(
                          Icons.add_a_photo,
                          size: MediaQuery.of(context).size.width * 0.45,
                          color: Colors.grey,
                        ),
                      )
                    : InkWell(
                        // หรือใช้ GestureDetector() ก็ได้
                        onTap: () {
                          // เปิดกล้องเพื่อถ่ายรูป หรือเปิด Gallery เพื่อเลือกรูปภาพ
                          selectImageFromCamera();
                        },
                        child: Image.file(
                          imageFileSelected!,
                          width: MediaQuery.of(context).size.width * 0.45,
                          height: MediaQuery.of(context).size.width * 0.45,
                          fit: BoxFit.cover,
                        ),
                      ),
                */
                imageBytes == null
                    ? InkWell(
                        // หรือใช้ GestureDetector() ก็ได้
                        onTap: () {
                          // เปิดกล้องเพื่อถ่ายรูป หรือเปิด Gallery เพื่อเลือกรูปภาพ
                          selectImageFromCamera();
                        },
                        child: Icon(
                          Icons.add_a_photo,
                          size: MediaQuery.of(context).size.width * 0.45,
                          color: Colors.grey,
                        ),
                      )
                    : InkWell(
                        // หรือใช้ GestureDetector() ก็ได้
                        onTap: () {
                          // เปิดกล้องเพื่อถ่ายรูป หรือเปิด Gallery เพื่อเลือกรูปภาพ
                          selectImageFromCamera();
                        },
                        child: Image.memory(
                          imageBytes!,
                          width: MediaQuery.of(context).size.width * 0.45,
                          height: MediaQuery.of(context).size.width * 0.45,
                          fit: BoxFit.cover,
                        ),
                      ),
                SizedBox(
                  height: 45,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'วิ่งที่ไหน',
                  ),
                ),
                TextField(
                  controller: runWhereCtrl,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    hintText: 'เช่น สวนสาธารณะ, .....',
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'วิ่งกับใคร',
                  ),
                ),
                TextField(
                  controller: runPersonCtrl,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    hintText: 'เช่น คุณเพื่อน, ครอบครัว, .....',
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ระยะทาง (kg)',
                  ),
                ),
                TextField(
                  controller: runDistanceCtrl,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                    hintText: 'เช่น 1, 5, .....',
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                ElevatedButton(
                  onPressed: () async {
                    // ปุ่มบันทึกข้อมูล
                    String imageUrl = await SupabaseService()
                        .uploadImageToSupabase(pickImage!);

                    Run run = Run(
                      runWhere: runWhereCtrl.text,
                      runPerson: runPersonCtrl.text,
                      runDistance: int.parse(runDistanceCtrl.text),
                      runImageUrl: imageUrl,
                    );

                    await SupabaseService().insertRunData(run);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('บันทึกข้อมูลเรียบร้อยแล้ว'),
                      ),
                    );

                    Navigator.pop(context);
                  },
                  child: Text(
                    'บันทึกข้อมูล',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.height * 0.02,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 36, 145, 3),
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      55,
                    ),
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                ElevatedButton(
                  onPressed: () {
                    // ปุ่มยกเลิก
                  },
                  child: Text(
                    'ยกเลิก',
                    style: TextStyle(
                      fontSize: MediaQuery.of(context).size.height * 0.02,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    fixedSize: Size(
                      MediaQuery.of(context).size.width,
                      55,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
