import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/profile.dart';
import '../widgets/info_card.dart';
import '../widgets/hobby_item.dart';
import '../widgets/skill_item.dart';

class ProfilPage extends StatefulWidget {
  const ProfilPage({super.key});

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  bool isDark = false;

  final profile = Profile(
    nama    : "Tinton Despi Alkhifari",
    nim     : "23552011162",
    jurusan : "Teknik Informatika",
    email   : "tintondespi@gmail.com",
    telepon : "0881-02270-8868",
    hobi    : ["Running", "Sepak Bola", "Kulineran"],
    skill   : ["Flutter", "UI/UX", "HTML"],
    status  : StatusMahasiswa.aktif,
  );

  String _getSkillImage(String skill) {
    switch (skill) {
      case "Flutter":
        return "assets/skills/flutter.png";
      case "UI/UX":
        return "assets/skills/uiux.png";
      case "HTML":
        return "assets/skills/html.png";
      default:
        return "assets/skills/default.png";
    }
  }

  TextStyle get headerStyle => const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      );

  @override
  Widget build(BuildContext context) {
    final themeColor = Colors.white.withOpacity(0.88);

    return Scaffold(
      backgroundColor: Colors.transparent,

      // APPBAR
      appBar: AppBar(
        backgroundColor: Colors.black.withOpacity(0.15),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Profil Mahasiswa",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),

      // BACKGROUND
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg.jpg"),
            fit: BoxFit.cover,
          ),
        ),

        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withOpacity(0.45),
                Colors.black.withOpacity(0.2),
                Colors.transparent,
              ],
            ),
          ),

          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
             
              // FOTO PROFIL
              Center(
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                  ),
                 child: ClipOval(
                  child: SizedBox(
                    width: 120,
                    height: 120,
                    child: FittedBox(
                  fit: BoxFit.cover,
                child: Image.asset("assets/profil.jpg"),
              ),
            ),
          ),
        ),
      ),
              
              const SizedBox(height: 20),

              // CARD
              Center(
                child: Container(
                  width: 350,
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                  decoration: BoxDecoration(
                    color: themeColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 12,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      InfoCard(icon: Icons.person, title: "Nama", value: profile.nama),
                      InfoCard(icon: Icons.confirmation_number, title: "NIM", value: profile.nim),
                      InfoCard(icon: Icons.school, title: "Jurusan", value: profile.jurusan),
                      InfoCard(icon: Icons.email, title: "Email", value: profile.email),
                      InfoCard(icon: Icons.phone, title: "Telepon", value: profile.telepon),
                      InfoCard(
                        icon: FontAwesomeIcons.userGraduate,
                        title: "Status",
                        value: profile.getStatusText(),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // HOBI
              Center(child: Text("Hobi", style: headerStyle)),
              const SizedBox(height: 10),

              ListView.builder(
                itemCount: profile.hobi.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, i) => Center(
                  child: SizedBox(
                    width: 320,
                    child: HobbyItem(hobby: profile.hobi[i]),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // SKILL
              Center(child: Text("Skill", style: headerStyle)),
              const SizedBox(height: 12),

              Center(
                child: SizedBox(
                  width: 330,
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                    ),
                    itemCount: profile.skill.length,
                    itemBuilder: (context, index) {
                      return SkillItem(
                        skill: profile.skill[index],
                        image: _getSkillImage(profile.skill[index]),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
