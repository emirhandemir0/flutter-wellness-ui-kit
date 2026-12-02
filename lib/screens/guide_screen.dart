import 'package:flutter/material.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: const [
        Card(
          color: Color(0xFFFFF8E1),
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline, color: Color(0xFF8D6E63)),
                    SizedBox(width: 8),
                    Text(
                      'Sağlıklı Yaşam Rehberliği Bildirimi',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'Bu uygulama tıbbi teşhis veya tedavi amacı taşımaz; yalnızca sağlıklı yaşam ve egzersiz takibi için hazırlanmış bir arayüz şablonudur. Ağrı veya acil belirtilerde sağlık profesyoneline veya 112 Acil Servise başvurun.',
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: Icon(Icons.privacy_tip_outlined, color: Color(0xFF1A5276)),
            title: Text('Cihaz İçi Gizlilik İlkesi'),
            subtitle: Text(
              'Kamera kareleri cihaz içinde işlenir; yalnızca sayısal eklem açıları ve form puanları özetlenir.',
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: Icon(Icons.accessibility_new, color: Color(0xFF1A5276)),
            title: Text('Erişilebilir Egzersiz Kütüphanesi'),
            subtitle: Text(
              'Farklı hareket seviyelerine göre uyarlanabilir temel esneme ve mobilite akışları.',
            ),
          ),
        ),
      ],
    );
  }
}
