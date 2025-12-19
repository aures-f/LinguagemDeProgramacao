program Questao2_Vetor;

var
  v: array[1..10] of integer;
  i, maior, menor, soma: integer;
  media: real;

begin
  Randomize;

  writeln('Vetor gerado:');
  for i := 1 to 10 do
  begin
    v[i] := Random(100) + 1;
    write(v[i], ' ');
  end;
  writeln;

  maior := v[1];
  menor := v[1];
  soma := 0;

  for i := 1 to 10 do
  begin
    if v[i] > maior then
      maior := v[i];

    if v[i] < menor then
      menor := v[i];

    soma := soma + v[i];
  end;

  media := soma / 10;

  writeln('Maior valor: ', maior);
  writeln('Menor valor: ', menor);
  writeln('Media: ', media:0:2);
end.
