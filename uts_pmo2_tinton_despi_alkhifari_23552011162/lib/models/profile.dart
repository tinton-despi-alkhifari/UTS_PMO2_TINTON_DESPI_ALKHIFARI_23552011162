enum StatusMahasiswa { aktif, cuti, lulus }

class Profile {
  String nama;
  String nim;
  String jurusan;
  String email;
  String telepon;
  List<String> hobi;
  List<String> skill;
  StatusMahasiswa status;

  Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.email,
    required this.telepon,
    required this.hobi,
    required this.skill,
    required this.status,
  });

  String getStatusText() {
    switch (status) {
      case StatusMahasiswa.aktif:
        return "Aktif";
      case StatusMahasiswa.cuti:
        return "Cuti";
      case StatusMahasiswa.lulus:
        return "Lulus";
    }
  }

  void tambahHobi(String h) => hobi.add(h);
  void tambahSkill(String s) => skill.add(s);
}
