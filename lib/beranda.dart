import 'package:flutter/material.dart';

class BerandaPage extends StatefulWidget {
  const BerandaPage({super.key});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final TextEditingController namaController = TextEditingController();
  final TextEditingController npmController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();

  String? prodi;
  String? kelas;
  String? gender;

  List<Map<String, dynamic>> dataList = [];
  String searchQuery = "";

  int? editIndex;

  final List<String> prodiList = [
    "Informatika",
    "Arsitektur",
    "Teknik Mesin",
    "Teknik Elektro",
    "Teknik Sipil",
    "Teknologi Pangan",
  ];

  final List<String> kelasList = ["A", "B", "C", "D", "E"];

  @override
  Widget build(BuildContext context) {
    final filteredData = dataList.where((item) {
      final q = searchQuery.toLowerCase();
      return item['nama'].toLowerCase().contains(q) ||
          item['npm'].toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFEFF1F5),
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Selamat Datang Mahasiswa Baru 👋",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            _input("Nama", namaController),
            _input("NPM", npmController),
            _input("Alamat", alamatController),

            _dropdown(
              "Prodi",
              prodiList,
              (v) => setState(() => prodi = v),
              prodi,
            ),
            const SizedBox(height: 12),

            _dropdown(
              "Kelas",
              kelasList,
              (v) => setState(() => kelas = v),
              kelas,
            ),
            const SizedBox(height: 12),

            _gender(),

            const SizedBox(height: 20),
            _saveButton(),

            const SizedBox(height: 28),
            _searchField(),
            const SizedBox(height: 12),

            const Text(
              "Data Tersimpan:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            Column(
              children: filteredData.asMap().entries.map((entry) {
                int index = entry.key;
                var item = entry.value;
                return _dataCard(item, index);
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // ========== Input ==========

  Widget _input(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 6),
        _neu(
          child: TextField(
            controller: controller,
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _dropdown(
    String label,
    List<String> items,
    Function(String?) onChange,
    String? val,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 6),
        _neu(
          child: DropdownButtonHideUnderline(
            child: DropdownButton(
              value: val,
              hint: Text("Pilih $label"),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              isExpanded: true,
              items: items
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: onChange,
            ),
          ),
        ),
      ],
    );
  }

  Widget _gender() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Jenis Kelamin"),
        const SizedBox(height: 10),
        Row(
          children: [
            _genderOption("Laki-laki"),
            const SizedBox(width: 12),
            _genderOption("Perempuan"),
          ],
        ),
      ],
    );
  }

  Widget _genderOption(String label) {
    final selected = (gender == label);
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => gender = label),
        child: _neu(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  color: selected ? Colors.blue : Colors.black87,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ========== Button Save ==========

  Widget _saveButton() {
    return GestureDetector(
      onTap: () {
        if (namaController.text.isEmpty ||
            npmController.text.isEmpty ||
            alamatController.text.isEmpty ||
            prodi == null ||
            kelas == null ||
            gender == null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("Lengkapi semua data!")));
          return;
        }

        final newData = {
          "nama": namaController.text,
          "npm": npmController.text,
          "alamat": alamatController.text,
          "prodi": prodi,
          "kelas": kelas,
          "gender": gender,
        };

        setState(() {
          if (editIndex == null) {
            dataList.add(newData);
          } else {
            dataList[editIndex!] = newData;
            editIndex = null;
          }

          namaController.clear();
          npmController.clear();
          alamatController.clear();
          prodi = null;
          kelas = null;
          gender = null;
        });
      },
      child: _neu(
        child: const Padding(
          padding: EdgeInsets.symmetric(vertical: 16),
          child: Center(
            child: Text(
              "Simpan Data",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }

  // ========== Search ==========

  Widget _searchField() {
    return _neu(
      child: TextField(
        onChanged: (v) => setState(() => searchQuery = v),
        decoration: const InputDecoration(
          border: InputBorder.none,
          hintText: "Cari nama atau NPM...",
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }

  // ========== Card Data ==========

  Widget _dataCard(Map<String, dynamic> item, int index) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: _neu(
        child: ListTile(
          title: Text("${item['nama']} • ${item['npm']}"),
          subtitle: Text(
            "${item['prodi']} - Kelas ${item['kelas']}\n${item['gender']} • ${item['alamat']}",
          ),

          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {
                  setState(() {
                    editIndex = index;
                    namaController.text = item['nama'];
                    npmController.text = item['npm'];
                    alamatController.text = item['alamat'];
                    prodi = item['prodi'];
                    kelas = item['kelas'];
                    gender = item['gender'];
                  });
                },
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => setState(() => dataList.removeAt(index)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ========== NEUMORPHIC CONTAINER ==========

  Widget _neu({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEFF1F5),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.white, offset: Offset(-4, -4), blurRadius: 6),
          BoxShadow(
            color: Color(0xFFB9BEC5),
            offset: Offset(4, 4),
            blurRadius: 6,
          ),
        ],
      ),
      child: child,
    );
  }
}
