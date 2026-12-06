# Roteiro de gravação

Grave em 1080p, esconda tokens e senhas e mantenha o Console Output legível. Sugestão: dois vídeos de 4 a 6 minutos.

## Vídeo 1: pipeline concluído com sucesso

1. **Abertura, 20 s:** apresente o objetivo e mostre o repositório no GitHub.
2. **Arquivos, 60 s:** abra o `Jenkinsfile`, `compose.build.yml` e `compose.test.yml`. Destaque `run --rm`, imagens Maven iguais e volumes de cache diferentes.
3. **Jenkins, 30 s:** mostre a configuração Pipeline script from SCM, a branch `main` e o caminho `Jenkinsfile`.
4. **Execução, 2 a 3 min:** clique em Build Now e acompanhe o Console Output. Aponte a criação e remoção do container de build. Depois, aponte a criação do container de testes.
5. **Evidências, 40 s:** mostre `BUILD SUCCESS`, os quatro testes aprovados, o relatório JUnit e o status final SUCCESS.
6. **Fechamento, 20 s:** explique que os containers foram efêmeros e que apenas o workspace guardou artefatos e relatórios.

Frase sugerida: “O Jenkins apenas orquestra. O Maven não precisa estar instalado no host nem no Jenkins. Cada etapa recebe seu próprio ambiente descartável.”

## Vídeo 2: falha durante a compilação

1. **Abertura, 15 s:** informe que o objetivo é comprovar a interrupção do pipeline quando o fonte não compila.
2. **Alteração controlada, 40 s:** execute `enable-build-failure.ps1` e mostre a linha sem ponto e vírgula. Faça commit e push.
3. **Execução, 1 a 2 min:** clique em Build Now. No Console Output, aponte o container de build e o erro `';' expected`.
4. **Comportamento do pipeline, 30 s:** mostre a etapa de testes marcada como skipped e o resultado FAILURE.
5. **Restauração, 40 s:** execute `restore-success.ps1`, faça commit e push. Explique que o repositório volta a terminar em estado funcional.

## Capturas úteis para a apresentação

- visão Stage View do cenário de sucesso;
- trecho do console com o container de build;
- resumo dos quatro testes;
- Stage View com build vermelho e testes ignorados;
- trecho exato do erro de compilação.

Envie os vídeos ao Google Drive ou YouTube e substitua os campos de link na apresentação.

