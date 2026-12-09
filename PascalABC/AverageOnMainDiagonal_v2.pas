program AverageOnMainDiagonal_v2;

var
  n, i, j, sum: integer;
  a: array[,] of integer;
  average: real;

begin
  Write('Введіть порядок квадратного масиву N: ');
  Readln(n);

  if n <= 0 then
  begin
    Writeln('Розмір масиву має бути додатним.');
    exit;
  end;

  SetLength(a, n, n);
  Randomize;
  sum := 0;

  Writeln('Згенерований масив:');
  for i := 0 to n - 1 do
  begin
    for j := 0 to n - 1 do
    begin
      a[i, j] := Random(-100, 101);
      Write(a[i, j]:5);
    end;
    Writeln;
  end;

  for i := 0 to n - 1 do
    sum := sum + a[i, i];

  average := sum / n;
  Writeln('Середнє арифметичне головної діагоналі: ', average:0:2);
end.
