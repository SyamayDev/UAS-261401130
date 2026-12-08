program Soal3;

uses crt;

type
    TBarang = record
        Kode, NamaBarang: string;
        Harga, Jumlah, Subtotal: longint;
end;

function HitungDiskon(total: longint): longint;
begin
    if total >= 200000 then
        HitungDiskon := total * 10 div 100
    else
        HitungDiskon := 0;
end;

procedure CetakStruk(namaBarang: string; total, diskon: longint);
begin
    clrscr;
    textcolor(Green);
    writeln('===== STRUK =====');
    writeln('Nama Barang: ', namaBarang);
    writeln('Total: ', total);
    writeln('Diskon: ', diskon);
    writeln('Total Akhir: ', total - diskon);
end;

var
    barang: TBarang;
    total, diskon: longint;
begin
    clrscr;
    textcolor(Cyan);
    write('Masukkan nama barang : '); readln(barang.NamaBarang);
    write('Masukkan harga barang : '); readln(barang.Harga);
    write('Masukkan jumlah barang : '); readln(barang.Jumlah);
    
    barang.Subtotal := barang.Harga * barang.Jumlah;
    
    diskon := HitungDiskon(barang.Subtotal);
    
    CetakStruk(barang.NamaBarang, barang.Subtotal, diskon);
end.