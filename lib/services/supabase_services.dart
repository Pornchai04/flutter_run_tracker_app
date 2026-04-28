import 'package:flutter_run_tracker_app/models/run.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  //สร้าง object/instance ของ SupabaseClient เพื่อใช้กับ Supabase
  final supabase = Supabase.instance.client;

//ส่วนของ Methods เพื่อใช้กับ Supabase
//เช่นการเพิ่ม...,การลบ...,การแก้ไข...ข้อมูลต่างๆ ที่เกี่ยวข้องกับ Supabase

// สร้างเมธอดสำหรับการดึงข้อมูลทั้งหมดจาก food_tb ใน Supabase
  Future<List<Run>> getAllRun() async {
//ดึงข้อมูลทั้งหมดจากตาราง food_tb ใน Supabase
    final data = await supabase
        .from('tracker')
        .select()
        .order('runWhere', ascending: false);
//แปลงข้อมูลที่ได้จาก Supabase ซึ่งเป็น JSON มาใช้ในแอปฯ แล้วส่งผลลัพธ์ไปยังหน้าที่เรียกใช้เมธอด
    return data.map<Run>((e) => Run.fromJson(e)).toList();
  }

// สร้างเมธอดสำหรับการเพิ่มข้อมูลใหม่ลงใน food_tb ใน Supabase
  Future insertRun(Run run) async {
    await supabase.from('tracker').insert(run.toJson());
  }

// สร้างเมธอดสำหรับการแก้ไขข้อมูลใน food_tb ใน Supabase
  Future updateRun(String id, Run run) async {
    await supabase.from('tracker').update(run.toJson()).eq('id', id);
  }

// สร้างเมธอดสำหรับการลบข้อมูลใน food_tb ใน Supabase
  Future deleteRun(String id) async {
    await supabase.from('tracker').delete().eq('id', id);
  }
}