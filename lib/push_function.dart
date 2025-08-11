import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

Future<void> triggerNotificationFromSupabase(String title, String body) async {
  final url = Uri.parse(
    'https://cdyiwuiyjchsfqdkesor.functions.supabase.co/push_function',
  );

  final response = await http.post(
    url,
    headers: {
      'Content-Type': 'application/json',
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImNkeWl3dWl5amNoc2ZxZGtlc29yIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQ5MDgzNDAsImV4cCI6MjA3MDQ4NDM0MH0.Qiw75hpsPICmzeXAapJ3sBViX_vxzQ6cThqAvOfZBk0', // anon key from Supabase
    },
    body: jsonEncode({
      'title': title,
      'body': body,
      'token':
          'dTNdh8cERT6RrwZOv3IUVL:APA91bF4rs4NlOUEoWHCBCM-Us4P3ONkQNriuTbfdZmf8MM4MTQm8YKMx-tVStRrrKdQlL_Qs2FbqF1M1miNMM2rS3ebmms51qD9wkx1kUbM-s4O8zaRXhY', // the FCM token to send to
    }),
  );

  if (response.statusCode == 200) {
    debugPrint("Notification triggered successfully: ${response.body}");
  } else {
    debugPrint("Failed to trigger notification: ${response.body}");
  }
}
