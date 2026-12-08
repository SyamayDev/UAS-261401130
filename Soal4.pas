program Soal4;

uses crt;

type
  TBarang = record
    Kode, NamaBarang: string;
    Jumlah: integer;
    Harga , Subtotal: longint;
  end;

procedure HitungSubtotal(var barang: TBarang);
begin
  barang.Subtotal := barang.Harga * barang.Jumlah;
end;

var
  barang: array[1..30] of TBarang;
  N, i, totalBelanja: longint;
begin
    clrscr;
    textcolor(Cyan);
    write('Masukkan jumlah data barang (N <= 30): '); readln(N);
    writeln;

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
        writeln;
        
        HitungSubtotal(barang[i]);
        totalBelanja := totalBelanja + barang[i].Subtotal;
        end;

        writeln;
        textcolor(Green);
        writeln('==== Rekap Data Barang ====');
        writeln;
        for i := 1 to N do
        begin
        writeln('Kode: ', barang[i].Kode);
        writeln('Nama Barang: ', barang[i].NamaBarang);
        writeln('Harga: ', barang[i].Harga);
        writeln('Jumlah: ', barang[i].Jumlah);
        writeln('Subtotal: ', barang[i].Subtotal);
        writeln;
        end;
        
        writeln('Total Belanja Keseluruhan: ', totalBelanja);
    end
    else
        writeln('Input tidak boleh melebihi 30!');
end.