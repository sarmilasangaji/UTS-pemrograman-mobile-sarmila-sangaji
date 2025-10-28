// kelas abstrak
abstract class Transportasi {
  String id, nama;           
  double _tarifDasar;        
  int kapasitas;             

  Transportasi(this.id, this.nama, this._tarifDasar, this.kapasitas);

  double get tarifDasar => _tarifDasar; 
  double hitungTarif(int jumlahPenumpang); 
  void tampilInfo() => print('[$id] $nama | Kapasitas: $kapasitas | Tarif dasar: $_tarifDasar');
}

// kelas taksi

class Taksi extends Transportasi {
  double jarak; 
  Taksi(String id, String nama, double tarifDasar, int kapasitas, this.jarak)
      : super(id, nama, tarifDasar, kapasitas);

  
  @override
  double hitungTarif(int jumlahPenumpang) => tarifDasar * jarak;
}

// class bus
class Bus extends Transportasi {
  bool adaWifi; 

  Bus(String id, String nama, double tarifDasar, int kapasitas, this.adaWifi)
      : super(id, nama, tarifDasar, kapasitas);

  
  @override
  double hitungTarif(int jumlahPenumpang) =>
      (tarifDasar * jumlahPenumpang) + (adaWifi ? 5000 : 0);
}

// class pesawat
class Pesawat extends Transportasi {
  String kelas; 

  Pesawat(String id, String nama, double tarifDasar, int kapasitas, this.kelas)
      : super(id, nama, tarifDasar, kapasitas);

  
  @override
  double hitungTarif(int jumlahPenumpang) =>
      tarifDasar * jumlahPenumpang * (kelas == "Bisnis" ? 1.5 : 1.0);
}

// class pemesanan
class Pemesanan {
  String idPemesanan, namaPelanggan;
  Transportasi transportasi; 
  int jumlahPenumpang;
  double totalTarif;

  Pemesanan(this.idPemesanan, this.namaPelanggan, this.transportasi,
      this.jumlahPenumpang, this.totalTarif);

  
  void cetakStruk() {
    print('\n=== STRUK PEMESANAN ===');
    print('ID: $idPemesanan | Nama: $namaPelanggan');
    transportasi.tampilInfo();
    print('Jumlah Penumpang: $jumlahPenumpang | Total Tarif: Rp$totalTarif');
  }
}

// Fungsi Global


Pemesanan buatPemesanan(Transportasi t, String nama, int jml) {
  double total = t.hitungTarif(jml); 
  return Pemesanan('P${DateTime.now().millisecondsSinceEpoch}', nama, t, jml, total);
}


void tampilSemuaPemesanan(List<Pemesanan> daftar) {
  print('\n=== DAFTAR SEMUA PEMESANAN ===');
  for (var p in daftar) p.cetakStruk();
}

// fungsi main
void main() {
  
  var taksi = Taksi('T001', 'red', 10000, 4, 10);
  var bus = Bus('B001', 'surabaya', 3000, 40, true);
  var pesawat = Pesawat('P001', 'lion air', 800000, 150, 'Bisnis');

  
  var daftar = [
    buatPemesanan(taksi, 'Mila', 3),
    buatPemesanan(bus, 'cici', 2,),
    buatPemesanan(pesawat, 'nursan', 6)
  ];

// output tampilan pemesanan
  tampilSemuaPemesanan(daftar);
}
