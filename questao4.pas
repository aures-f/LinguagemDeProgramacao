program Questao4_Matriz;

var
  n, i, j: integer;
  m: array[1..15,1..15] of integer;
  somaPrincipal, somaSecundaria: integer;

begin
  write('Digite o valor de n (1 a 15): ');
  readln(n);

  Randomize;
  somaPrincipal := 0;
  somaSecundaria := 0;

  writeln('Matriz gerada:');
  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      m[i,j] := Random(10) + 1;
      write(m[i,j]:4);

      if i = j then
        somaPrincipal := somaPrincipal + m[i,j];

      if i + j = n + 1 then
        somaSecundaria := somaSecundaria + m[i,j];
    end;
    writeln;
  end;

  writeln('Soma da diagonal principal: ', somaPrincipal);
  writeln('Soma da diagonal secundaria: ', somaSecundaria);
end.
