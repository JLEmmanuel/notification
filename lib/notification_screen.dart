// ============================================================
//   lib/notification_screen.dart
//   Design : Dark theme moderne — gradient indigo/violet
//   UI : Kat glassmorphism + animasyon subtil + badge tag
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'main.dart';

// ── Palèt koulè global ────────────────────────────────────────
const Color _bg        = Color(0xFF0D0D1A);
const Color _surface   = Color(0xFF16172B);
const Color _accent    = Color(0xFF6C63FF);
const Color _accentAlt = Color(0xFF00D4AA);
const Color _textLight = Color(0xFFEEEEFF);
const Color _textMuted = Color(0xFF8888AA);

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  // ──────────────────────────────────────────────────────────
  // BOUTON 1 — Notifikasyon Lokal Imedya
  // ──────────────────────────────────────────────────────────
  Future<void> _notifImmediate(BuildContext context) async {
    const AndroidNotificationDetails android = AndroidNotificationDetails(
      'kanal_immediat', 'Notifikasyon Imedya',
      channelDescription: 'Notifikasyon ki parèt tousuit',
      importance: Importance.max,
      priority: Priority.high,
    );
    await flutterLocalNotificationsPlugin.show(
      1,
      '⚡ Notif Imedya — Teste!',
      'Ou klike epi notif la parèt menm kote a. Imedyatman!',
      const NotificationDetails(android: android),
      payload: 'immediat',
    );
    _snack(context, '⚡ Notifikasyon imedya voye!', _accent);
  }

  // ──────────────────────────────────────────────────────────
  // BOUTON 2 — Notifikasyon Pwograme pou Pita
  // ──────────────────────────────────────────────────────────
  Future<void> _notifScheduled(BuildContext context) async {
    const AndroidNotificationDetails android = AndroidNotificationDetails(
      'kanal_pwograme', 'Notifikasyon Pwograme',
      channelDescription: 'Notifikasyon ki parèt apre yon delè',
      importance: Importance.high,
      priority: Priority.high,
    );
    await flutterLocalNotificationsPlugin.zonedSchedule(
      2,
      '🕐 Rappèl Pwograme',
      'Ou te pwograme notif sa a 5 segonn pase — nou la!',
      tz.TZDateTime.now(tz.local).add(const Duration(seconds: 5)),
      const NotificationDetails(android: android),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: 'pwograme',
    );
    _snack(context, '🕐 Notif ap parèt nan 5 segonn...', Colors.amber);
  }

  // ──────────────────────────────────────────────────────────
  // BOUTON 3 — Notifikasyon ki Repete
  // ──────────────────────────────────────────────────────────
  Future<void> _notifRepeating(BuildContext context) async {
    const AndroidNotificationDetails android = AndroidNotificationDetails(
      'kanal_repete', 'Notifikasyon Repetitif',
      channelDescription: 'Notifikasyon ki repete chak minit',
      importance: Importance.low,
      priority: Priority.low,
    );
    await flutterLocalNotificationsPlugin.periodicallyShow(
      3,
      '🔁 Rappèl Otomatik',
      'Notif sa a ap tounen chak minit. Klike "Efase Tout" pou kanpe.',
      RepeatInterval.everyMinute,
      const NotificationDetails(android: android),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      payload: 'repete',
    );
    _snack(context, '🔁 Repetisyon aktive — chak minit!', Colors.redAccent);
  }

  // ──────────────────────────────────────────────────────────
  // BOUTON 4 — Notifikasyon BigText (Tèks Long)
  // ──────────────────────────────────────────────────────────
  Future<void> _notifBigText(BuildContext context) async {
    final AndroidNotificationDetails android = AndroidNotificationDetails(
      'kanal_bigtext', 'Notifikasyon Tèks Long',
      channelDescription: 'Notifikasyon ak tèks dewoule',
      importance: Importance.high,
      priority: Priority.high,
      styleInformation: BigTextStyleInformation(
        'Bravo! Ou ap teste notifikasyon BigText sou Flutter. '
        'Lè ou glise desann sou notif la, tout mesaj long sa a '
        'ap dewoule pou ou li konplèteman. Estilo sa a parfè pou '
        'email, nouvèl enpòtan, oswa nenpòt mesaj ki bezwen espas. '
        'Android jere l nan yon fason pwòp ak elegant!',
        contentTitle: '📰 Mesaj Long — Glise pou li',
        summaryText: 'Klike pou wè tout detay yo',
      ),
    );
    await flutterLocalNotificationsPlugin.show(
      4,
      '📰 Notif Tèks Long',
      'Glise notif la desann pou wè mesaj konplè a...',
      NotificationDetails(android: android),
      payload: 'bigtext',
    );
    _snack(context, '📰 BigText notif voye!', Colors.deepPurple);
  }

  // ──────────────────────────────────────────────────────────
  // BOUTON 5 — Notifikasyon ak Bouton Aksyon
  // ──────────────────────────────────────────────────────────
  Future<void> _notifActions(BuildContext context) async {
    const AndroidNotificationDetails android = AndroidNotificationDetails(
      'kanal_aksyon', 'Notifikasyon ak Aksyon',
      channelDescription: 'Notifikasyon ak bouton interaktif',
      importance: Importance.max,
      priority: Priority.high,
      actions: <AndroidNotificationAction>[
        AndroidNotificationAction(
          'aksyon_wi', '✅ Aksepte',
          showsUserInterface: true,
        ),
        AndroidNotificationAction(
          'aksyon_non', '❌ Refize',
          cancelNotification: true,
        ),
      ],
    );
    await flutterLocalNotificationsPlugin.show(
      5,
      '📩 Nouvo Envitasyon',
      'Jean-Pierre envite ou nan yon reyinyon. Reponn dirèkteman.',
      const NotificationDetails(android: android),
      payload: 'aksyon',
    );
    _snack(context, '📩 Notif ak bouton aksyon voye!', Colors.teal);
  }

  // ──────────────────────────────────────────────────────────
  // BOUTON 6 — Firebase Cloud Messaging (FCM)
  // ──────────────────────────────────────────────────────────
  void _showFCMDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: _surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.deepOrange.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.cloud, color: Colors.deepOrange, size: 28),
              ),
              const SizedBox(width: 14),
              const Text('Firebase Cloud Messaging',
                style: TextStyle(
                  color: _textLight, fontSize: 18,
                  fontWeight: FontWeight.bold,
                )),
            ]),
            const SizedBox(height: 16),
            const Text(
              'FCM pèmèt yon sèvè voye notifikasyon dirèkteman '
              'nan aparèy itilizatè a — menm lè app la fèmen.',
              style: TextStyle(color: _textMuted, fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 16),
            _fcmStep('1', 'Ajoute firebase_core ak firebase_messaging nan pubspec.yaml'),
            _fcmStep('2', 'Kreye pwojè sou console.firebase.google.com'),
            _fcmStep('3', 'Ajoute google-services.json nan android/app/'),
            _fcmStep('4', 'Initialize Firebase nan main() ak await Firebase.initializeApp()'),
            _fcmStep('5', 'Koute mesaj ak FirebaseMessaging.onMessage.listen(...)'),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.orange.withOpacity(0.3)),
              ),
              child: const Row(children: [
                Icon(Icons.info_outline, color: Colors.orange, size: 16),
                SizedBox(width: 8),
                Expanded(child: Text(
                  'FCM bezwen kont Firebase reyèl — li pa ka teste lokal.',
                  style: TextStyle(color: Colors.orange, fontSize: 12),
                )),
              ]),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _fcmStep(String num, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22, height: 22,
          decoration: BoxDecoration(
            color: _accent.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Center(child: Text(num,
            style: const TextStyle(color: _accent, fontSize: 11,
              fontWeight: FontWeight.bold))),
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(text,
          style: const TextStyle(color: _textMuted, fontSize: 13, height: 1.4))),
      ],
    ),
  );

  // ── Anile tout notifikasyon ───────────────────────────────
  Future<void> _cancelAll(BuildContext context) async {
    await flutterLocalNotificationsPlugin.cancelAll();
    _snack(context, '🗑️ Tout notifikasyon efase!', Colors.grey);
  }

  void _snack(BuildContext context, String msg, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(msg, style: const TextStyle(fontWeight: FontWeight.w600)),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(12),
      duration: const Duration(seconds: 2),
    ));
  }

  // ──────────────────────────────────────────────────────────
  // BUILD
  // ──────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        slivers: [

          // ── AppBar gradient ──────────────────────────────
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            backgroundColor: _bg,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1A1040), Color(0xFF0D0D1A)],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 8),
                        Row(children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: _accent.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.notifications_rounded,
                              color: _accent, size: 22),
                          ),
                          const SizedBox(width: 12),
                          const Text('Notification Demo',
                            style: TextStyle(
                              color: _textLight,
                              fontSize: 22,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            )),
                        ]),
                        const SizedBox(height: 8),
                        const Text(
                          'Teste 6 tip notifikasyon diferan',
                          style: TextStyle(color: _textMuted, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Kontni ──────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([

                // ── Kat 1 : Imedya ─────────────────────────
                _NotifCard(
                  gradient: const LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF9C27B0)]),
                  icon: Icons.bolt_rounded,
                  tag: 'LOCAL',
                  title: 'Notifikasyon Imedya',
                  description: 'Parèt tousuit lè ou klike — aucun délai. '
                    'Itil pou alèt ijan, konfimasyon, oswa mesaj enpòtan.',
                  buttonLabel: 'Voye Maintenant ⚡',
                  onPressed: () => _notifImmediate(context),
                ),
                const SizedBox(height: 12),

                // ── Kat 2 : Pwograme ───────────────────────
                _NotifCard(
                  gradient: const LinearGradient(colors: [Color(0xFFFF8F00), Color(0xFFFF6F00)]),
                  icon: Icons.schedule_rounded,
                  tag: 'DÉLAI',
                  title: 'Notifikasyon Pwograme',
                  description: 'Pwograme pou parèt egzakteman nan 5 segonn. '
                    'Ou ka kite app la — notif la ap parèt kanmenm.',
                  buttonLabel: 'Pwograme (5 sèk) 🕐',
                  onPressed: () => _notifScheduled(context),
                ),
                const SizedBox(height: 12),

                // ── Kat 3 : Repete ─────────────────────────
                _NotifCard(
                  gradient: const LinearGradient(colors: [Color(0xFFE53935), Color(0xFFC62828)]),
                  icon: Icons.repeat_rounded,
                  tag: 'AUTO',
                  title: 'Notifikasyon Repetitif',
                  description: 'Repete otomatikman chak minit san rete. '
                    'Parfè pou rappèl medikal, egzèsis, oswa alèt regilye.',
                  buttonLabel: 'Aktive Repetisyon 🔁',
                  onPressed: () => _notifRepeating(context),
                ),
                const SizedBox(height: 12),

                // ── Kat 4 : BigText ────────────────────────
                _NotifCard(
                  gradient: const LinearGradient(colors: [Color(0xFF7B1FA2), Color(0xFF4A148C)]),
                  icon: Icons.article_rounded,
                  tag: 'BIG TEXT',
                  title: 'Notifikasyon Tèks Long',
                  description: 'Glise desann sou notif la pou dewoule yon '
                    'mesaj long konplè. Estilo BigText Android.',
                  buttonLabel: 'Voye Tèks Long 📰',
                  onPressed: () => _notifBigText(context),
                ),
                const SizedBox(height: 12),

                // ── Kat 5 : Aksyon ─────────────────────────
                _NotifCard(
                  gradient: const LinearGradient(colors: [Color(0xFF00897B), Color(0xFF00695C)]),
                  icon: Icons.touch_app_rounded,
                  tag: 'AKSYON',
                  title: 'Notifikasyon ak Bouton',
                  description: 'Notif gen bouton "Aksepte" ak "Refize" ladan l. '
                    'Reponn dirèkteman — san ouvri aplikasyon an.',
                  buttonLabel: 'Voye ak Bouton 👆',
                  onPressed: () => _notifActions(context),
                ),
                const SizedBox(height: 12),

                // ── Kat 6 : FCM ────────────────────────────
                _NotifCard(
                  gradient: const LinearGradient(colors: [Color(0xFFE64A19), Color(0xFFBF360C)]),
                  icon: Icons.cloud_rounded,
                  tag: 'FIREBASE',
                  title: 'Firebase Cloud Messaging',
                  description: 'Notif ki sòti depi yon sèvè Firebase — pa lokal. '
                    'Mache menm lè app la fèmen. Klike pou wè konfigirasyon.',
                  buttonLabel: 'Wè Detay FCM ☁️',
                  onPressed: () => _showFCMDialog(context),
                  isFCM: true,
                ),

                const SizedBox(height: 24),

                // ── Bouton Efase Tout ──────────────────────
                GestureDetector(
                  onTap: () => _cancelAll(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.red.withOpacity(0.3)),
                      borderRadius: BorderRadius.circular(14),
                      color: Colors.red.withOpacity(0.05),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.delete_sweep_rounded,
                          color: Colors.redAccent, size: 20),
                        SizedBox(width: 8),
                        Text('Efase Tout Notifikasyon',
                          style: TextStyle(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          )),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================
//   Widget _NotifCard — Kat glassmorphism ak gradient
// ============================================================
class _NotifCard extends StatelessWidget {
  final LinearGradient gradient;
  final IconData icon;
  final String tag;
  final String title;
  final String description;
  final String buttonLabel;
  final VoidCallback onPressed;
  final bool isFCM;

  const _NotifCard({
    required this.gradient,
    required this.icon,
    required this.tag,
    required this.title,
    required this.description,
    required this.buttonLabel,
    required this.onPressed,
    this.isFCM = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color baseColor = gradient.colors.first;

    return Container(
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: baseColor.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: baseColor.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ── Entèt : ikòn + tit + badge ────────────────
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    gradient: gradient,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: baseColor.withOpacity(0.35),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(icon, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(title,
                    style: const TextStyle(
                      color: _textLight,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    )),
                ),
                // Badge tag
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: baseColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: baseColor.withOpacity(0.3)),
                  ),
                  child: Text(tag,
                    style: TextStyle(
                      color: baseColor.withOpacity(0.9),
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.8,
                    )),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // ── Deskripsyon ───────────────────────────────
            Text(description,
              style: const TextStyle(
                color: _textMuted,
                fontSize: 13,
                height: 1.5,
              )),

            const SizedBox(height: 14),

            // ── Bouton gradient ───────────────────────────
            GestureDetector(
              onTap: onPressed,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 13),
                decoration: BoxDecoration(
                  gradient: isFCM ? null : gradient,
                  color: isFCM ? baseColor.withOpacity(0.15) : null,
                  borderRadius: BorderRadius.circular(10),
                  border: isFCM
                    ? Border.all(color: baseColor.withOpacity(0.4))
                    : null,
                  boxShadow: isFCM
                    ? null
                    : [BoxShadow(
                        color: baseColor.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )],
                ),
                child: Text(buttonLabel,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: isFCM ? baseColor : Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    letterSpacing: 0.3,
                  )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
