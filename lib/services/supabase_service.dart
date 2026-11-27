// ไฟล์นี้เป็นไฟล์ที่จะทำงานกับ Supabase (Database, Storage, .....)
import 'dart:io';

import 'package:flutter_run_tracker_app/models/run.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  //*** ก่อนจะทำงานใดๆ อย่าลืมสร้าง instance/object/ตัวแทน ของ Supabase เพื่อที่จะทำงานใดๆ ***
  final supabase = Supabase.instance.client;

  //1. เมธอดอัปโหลดรูปไปยัง Bucket: run_bk
  // Future<String> uploadImageToSupabase(File imageFile) async {
  //   //ก่อนอัปโหลดสร้างชื่อไฟล์ใหม่เพื่อป้องกันชื่อซ้ำ โดยเก็บในตัวแปร
  //   final newFileName = "${DateTime.now().millisecondsSinceEpoch}_${imageFile.path.split('/').last}";

  //   //อัปโหลดไฟล์ไปยัง Supabase Storage Bucket: run_bk
  //   await supabase.storage.from('run_bk').upload(newFileName, imageFile);

  //   //เอาที่อยู่ของไฟล์ที่อัปโหลดส่งกลับไปที่ส่วนของการเรียกใช้เมธอดนี้
  //   return supabase.storage.from('run_bk').getPublicUrl(newFileName);
  // }
  Future<String> uploadImageToSupabase(XFile imageFile) async {
    //ก่อนอัปโหลดสร้างชื่อไฟล์ใหม่เพื่อป้องกันชื่อซ้ำ โดยเก็บในตัวแปร
    final newFileName =
        "${DateTime.now().millisecondsSinceEpoch}_${imageFile.name}";

    //อัปโหลดไฟล์ไปยัง Supabase Storage Bucket: run_bk
    await supabase.storage.from('run_bk').uploadBinary(
          newFileName,
          await imageFile.readAsBytes(),
          fileOptions: FileOptions(contentType: imageFile.mimeType),
        );

    //เอาที่อยู่ของไฟล์ที่อัปโหลดส่งกลับไปที่ส่วนของการเรียกใช้เมธอดนี้
    return supabase.storage.from('run_bk').getPublicUrl(newFileName);
  }

  //2. เมธอดเพิ่มข้อมูลไปยัง Table:run_tb
  Future<void> insertRunData(Run run) async {
    await supabase.from('run_tb').insert(run.toJson());
  }

  //3. เมธอดดึงข้อมูลทั้งหมดจาก Table:run_tb
  Future<List<Run>> getRunData() async {
    final response = await supabase.from('run_tb').select('*');
    return response.map((e) => Run.fromJson(e)).toList();
  }

  //4. เมธอดแก้ไขข้อมูลใน Table:run_tb
  Future<void> updateRunData(Run run,String id) async {
    await supabase.from('run_tb').update(run.toJson()).eq('id', id);
  }

  //5. เมธอดลบข้อมูลออกจาก Table:run_tb
  Future<void> deleteRunData(String id) async {
    await supabase.from('run_tb').delete().eq('id', id);
  }

  //6. ลบ ไฟล์ออกจาก Bucket: run_bk
  Future<void> deleteImageFromSupabase(String fileName) async {
    await supabase.storage.from('run_bk').remove([fileName]);
  }
}