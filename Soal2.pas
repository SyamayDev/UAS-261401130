program Soal2;

uses crt;

var
  omset: array of integer;
  total, rataRata, tertinggi, N, i: integer;
begin
  clrscr;
  write('Masukkan Omset Berapa Hari (N <= 30): ');
  readln(N);
  
  if (N <= 30) then
  begin
    SetLength(omset, N);
    
    for i := 0 to N - 1 do
    begin
      write('Masukkan Omset Hari Ke - ', i + 1, ': ');
      readln(omset[i]);
    end;
    
    total := 0;
    tertinggi := omset[0];
    
    for i := 0 to N - 1 do
    begin
      total := total + omset[i];
      if omset[i] > tertinggi then
        tertinggi := omset[i];
    end;
    
    rataRata := total div N;
    
    writeln('Total omset: ', total);
    writeln('Rata-rata omset: ', rataRata);
    writeln('Omset terbesar: ', tertinggi);
  end
  else
    writeln('Input tidak boleh melewati 30');
end.