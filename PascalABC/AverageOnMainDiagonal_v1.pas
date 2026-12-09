program AverageOnMainDiagonal_v1;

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
  sum := 0;

  Writeln('Введіть елементи масиву:');
  for i := 0 to n - 1 do
    for j := 0 to n - 1 do
    begin
      Write('A[', i + 1, ',', j + 1, '] = ');
      Readln(a[i, j]);
    end;

  for i := 0 to n - 1 do
    sum := sum + a[i, i];

  average := sum / n;
  Writeln('Середнє арифметичне головної діагоналі: ', average:0:2);
end.
