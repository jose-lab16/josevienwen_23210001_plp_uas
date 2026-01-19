import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:josevienwen_23210001_plp_uas/mobile/NavBar_Mobile.dart';

void _launchUrl(String url) async {
  final Uri uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri);
  } else {
    throw 'Could not launch $url';
  }
}

Widget _buildSocialIcon2({
  required String label,
  required String url,
  required String svgPath,
  required Color color,
}) {
  return IconButton(
    icon: SvgPicture.asset(svgPath, color: color, width: 35, height: 35),
    tooltip: label,
    onPressed: () => _launchUrl(url),
  );
}

class HomeMobile extends StatefulWidget {
  const HomeMobile({super.key});

  @override
  State<HomeMobile> createState() => _HomeMobileState();
}

class _HomeMobileState extends State<HomeMobile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: const Text(''),
        actions: [
          Builder(
            builder: (context) {
              return NavBar(
                onMenuPressed: () {
                  Scaffold.of(context).openEndDrawer();
                },
              );
            },
          ),
          const SizedBox(width: 16),
        ],
        elevation: 0,
      ),
      endDrawer: Drawer(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              bottomLeft: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage('images/FOTO2.jpg'),
                backgroundColor: Colors.transparent,
                foregroundColor: Colors.black,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black, width: 3),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              Container(
                alignment: Alignment.center,
                child: SizedBox(
                  width: 150,
                  child: Divider(color: const Color(0x80808080), thickness: 1),
                ),
              ),

              ...List.generate(
                5,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        ['Home', 'Works', 'Blog', 'About', 'Contact'][index],
                        style: GoogleFonts.roboto(
                          fontSize: 18,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialIcon2(
                    label: 'Instagram',
                    url: 'https://instagram.com/josevien.wen',
                    svgPath: 'assets/icons/instagram.svg',
                    color: Colors.black,
                  ),
                  const SizedBox(width: 40),
                  _buildSocialIcon2(
                    label: 'Tiktok',
                    url: 'https://tiktok.com/@josvnwn',
                    svgPath: 'assets/icons/tiktok.svg',
                    color: Colors.black,
                  ),
                  const SizedBox(width: 40),
                  _buildSocialIcon2(
                    label: 'Whatsapp',
                    url: 'https://wa.me/6281319869047',
                    svgPath: 'assets/icons/whatsapp.svg',
                    color: Colors.black,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),

            Align(
              alignment: Alignment.center,
              child: Container(
                width: 250,
                height: 250,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFF64FFDA), width: 4),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'images/IMG_8542.jpeg',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Center(
                        child: Icon(Icons.person, size: 80, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF64FFDA),
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.zero,
                ),
              ),
              child: Text(
                'Hello I\'m',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'Josevien Wen',
              style: GoogleFonts.roboto(
                fontSize: 45,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            Text(
              'Content Creator',
              style: GoogleFonts.roboto(
                fontSize: 30,
                fontWeight: FontWeight.w300,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 15),

            _buildContactRow(Icons.email, 'wenjosevien88@gmail.com'),
            const SizedBox(height: 10),
            _buildContactRow(Icons.phone, '+62 813 1986 9047'),
            const SizedBox(height: 10),
            _buildContactRow(Icons.location_on, 'Pontianak'),

            const SizedBox(height: 100),

            Text(
              'About Me',
              style: GoogleFonts.roboto(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              'Hai! Aku Josevien Wen, seorang Content Creator yang suka mengubah ide jadi konten yang engaging dan relatable. Mulai dari konsep, produksi, sampai editing, aku senang menciptakan konten yang bukan cuma enak dilihat, tapi juga punya cerita dan tujuan.',
              style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
            ),

            const SizedBox(height: 30),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _buildSkillBadge('Content Creation'),
                _buildSkillBadge('Creative Copywriting'),
                _buildSkillBadge('Content Strategy'),
                _buildSkillBadge('Video Editing'),
                _buildSkillBadge('Visual Storytelling'),
                _buildSkillBadge('Photography & Reels'),
              ],
            ),

            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.roboto(fontSize: 16, color: Colors.black),
          ),
        ),
      ],
    );
  }

  Widget _buildSkillBadge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF64FFDA)),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
    );
  }
}
