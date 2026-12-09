program AverageOnMainDiagonal_v5;

var
  n, i, j, sum: integer;
  a: array[,] of integer;
  average: real;
  answer: char;

begin
  repeat
    repeat
      Write('Введіть порядок квадратного масиву N (від 1 до 100): ');
      Readln(n);
      if (n < 1) or (n > 100) then
        Writeln('Розмір має бути цілим числом від 1 до 100.');
    until (n >= 1) and (n <= 100);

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

    repeat
      Write('Обчислити ще раз? (т/н): ');
      Readln(answer);
    until (answer = 'т') or (answer = 'Т') or (answer = 'н') or (answer = 'Н');
  until (answer = 'н') or (answer = 'Н');
end.
