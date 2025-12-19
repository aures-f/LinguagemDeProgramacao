program Questao3_Palavras;

var
  frase: string;
  i, cont: integer;

begin
  writeln('Digite uma frase:');
  readln(frase);

  cont := 0;

  if (Length(frase) > 0) and (frase[1] <> ' ') then
    cont := 1;

  for i := 2 to Length(frase) do
  begin
    if (frase[i] <> ' ') and (frase[i-1] = ' ') then
      cont := cont + 1;
  end;

  writeln('Quantidade de palavras: ', cont);
end.
