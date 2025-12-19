program Questao1_Pandigital;

var
  n, aux, dig: integer;
  usado: array[0..9] of boolean;
  i: integer;
  ehPandigital: boolean;

begin
  writeln('Digite um numero inteiro positivo: ');
  readln(n);

  for i := 0 to 9 do
    usado[i] := false;

  aux := n;
  ehPandigital := true;

  while aux > 0 do
  begin
    dig := aux mod 10;

    if usado[dig] then
      ehPandigital := false
    else
      usado[dig] := true;

    aux := aux div 10;
  end;

  if ehPandigital then
    writeln('O numero eh pandigital.')
  else
    writeln('O numero nao eh pandigital.');
end.
