program Soal5;

uses crt;

type
  TBarang = record
    Kode, NamaBarang: string;
    Harga, Jumlah, Subtotal: integer;
  end;

var
  barang: array[1..30] of TBarang;
  N, i, totalBelanja, pilihan, jumlah: integer;
  diskon: integer;

begin
  clrscr;
  write('Masukkan jumlah barang (N <= 30): ');
  readln(N);
  
  if (N <= 30) then
  begin
    totalBelanja := 0;
    
    for i := 1 to N do
    begin
      writeln('Masukkan detail barang ke - ', i, ':');
      write('Kode: ');
      readln(barang[i].Kode);
      write('Nama Barang: ');
      readln(barang[i].NamaBarang);
      write('Harga: ');
      readln(barang[i].Harga);
      write('Jumlah: ');
      readln(barang[i].Jumlah);
      
      barang[i].Subtotal := barang[i].Harga * barang[i].Jumlah;
      totalBelanja := totalBelanja + barang[i].Subtotal;
    end;
    
    repeat
      writeln('Menu:');
      writeln('1. Hitung Total Harga Barang');
      writeln('2. Hitung Kembalian Pembayaran');
      writeln('3. Cek Status Stok');
      writeln('4. Keluar');
      write('Pilihan: ');
      readln(pilihan);
      
      case pilihan of
        1:
        begin
          writeln('Total Harga Barang: ', totalBelanja);
        end;
        2:
        begin
          write('Masukkan jumlah pembayaran: ');
          readln(jumlah);
          diskon := totalBelanja * 10 div 100;
          writeln('Kembalian: ', jumlah - diskon);
        end;
        3:
        begin
          for i := 1 to N do
          begin
            writeln('Barang ', i, ': ');
            writeln('Kode: ', barang[i].Kode);
            writeln('Nama Barang: ', barang[i].NamaBarang);
            writeln('Harga: ', barang[i].Harga);
            writeln('Jumlah: ', barang[i].Jumlah);
            writeln('Subtotal: ', barang[i].Subtotal);
            writeln('Status Stok: ', 
              if barang[i].Jumlah >= 10 then 'Aman' else 'Menipis');
            writeln;
          end;
        end;
        4:
        begin
          writeln('Keluar...');
        end
        else
        begin
          writeln('Pilihan tidak valid. Silakan coba lagi.');
        end;
      end;
      
    until pilihan = 4;
  end
  else
    writeln('Input tidak boleh melebihi 30!');
end.