program Questao5_Espiral;

var
  n, i, j, valor: integer;
  inicio, fim: integer;
  m: array[1..9,1..9] of integer;

begin
  write('Digite n (1 a 9): ');
  readln(n);

  inicio := 1;
  fim := n;
  valor := 1;

  while inicio <= fim do
  begin
    for j := inicio to fim do
    begin
      m[inicio,j] := valor;
      valor := valor + 1;
    end;

    for i := inicio + 1 to fim do
    begin
      m[i,fim] := valor;
      valor := valor + 1;
    end;

    for j := fim - 1 downto inicio do
    begin
      m[fim,j] := valor;
      valor := valor + 1;
    end;

    for i := fim - 1 downto inicio + 1 do
    begin
      m[i,inicio] := valor;
      valor := valor + 1;
    end;

    inicio := inicio + 1;
    fim := fim - 1;
  end;

  writeln('Matriz em espiral:');
  for i := 1 to n do
  begin
    for j := 1 to n do
      write(m[i,j]:4);
    writeln;
  end;
end.
