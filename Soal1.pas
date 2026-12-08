program Soal1;

uses crt;

var
    N, i, j: Integer;
begin
    clrscr;
    textcolor(Cyan);
    write('Masukkan Nilai N (3 <= N <= 20): '); read(N);
    writeln;
  
if (N >= 3) and (N <= 20) then
    begin
        for i := 1 to N do
        begin
        for j := 1 to N do
        begin
        textcolor(Green);
            if (i = 1) or (i = N) or (j = 1) or (j = N) then
            write('*')
            else
            write('-');
            Write(' ');
        end;
        writeln;
    end;
end
    else
        writeln('Input harus diantara 3 - 20');
end.