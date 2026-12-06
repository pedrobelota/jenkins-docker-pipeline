# Jenkins com Docker: build e testes isolados

Projeto demonstrativo para executar a compilação e os testes de uma aplicação Java em containers Docker distintos, orquestrados por um pipeline Jenkins.

**Integrantes:** Miguel Oliveira Moraes de Souza e Pedro Henrique Belota Gadelha.

**Repositório:** <https://github.com/pedrobelota/jenkins-docker-pipeline>

## Arquitetura

```text
GitHub -> Jenkins Pipeline
             |-- compose.build.yml -> container Maven de build -> target/*.jar
             `-- compose.test.yml  -> outro container Maven    -> relatórios JUnit
```

Cada comando `docker compose run --rm` cria um container efêmero. Os serviços usam volumes de cache Maven diferentes. A única área compartilhada intencionalmente é o workspace do job, onde ficam o código, o artefato e os relatórios.

## Pré-requisitos

- Docker Desktop em execução;
- Git e uma conta no GitHub;
- portas 8080 e 50000 livres;
- no Windows, Docker Desktop configurado para Linux containers.

## 1. Publicar no GitHub

Crie um repositório vazio no GitHub e execute, a partir desta pasta:

```bash
git init
git add .
git commit -m "Configura pipeline Jenkins com Docker"
git branch -M main
git remote add origin https://github.com/pedrobelota/jenkins-docker-pipeline.git
git push -u origin main
```

Para repositório privado, cadastre no Jenkins uma credencial do tipo Username with password, usando um token do GitHub como senha.

## 2. Subir o Jenkins local

```bash
docker compose -f jenkins/docker-compose.yml up -d --build
docker exec jenkins-docker-lab cat /var/jenkins_home/secrets/initialAdminPassword
```

Abra <http://localhost:8080>, informe a senha inicial, instale os plugins sugeridos e crie o usuário administrador.

O container Jenkins recebe o socket `/var/run/docker.sock`. Assim, o Jenkins usa o Docker Engine do host para criar os containers das etapas. Esta configuração é adequada para laboratório local. Em produção, restrinja o acesso ao socket e use agentes dedicados.

## 3. Integrar o job ao GitHub

1. No Jenkins, selecione **New Item**.
2. Informe `jenkins-docker-pipeline`, escolha **Pipeline** e confirme.
3. Em **Pipeline**, escolha **Pipeline script from SCM**.
4. Em **SCM**, escolha **Git** e informe a URL do repositório.
5. Se necessário, selecione a credencial do GitHub.
6. Em **Branch Specifier**, use `*/main`.
7. Em **Script Path**, use `Jenkinsfile`.
8. Salve. A execução continuará manual, conforme o enunciado.

## 4. Testar os containers antes da gravação

```bash
docker compose -f docker/compose.build.yml run --rm build
docker compose -f docker/compose.test.yml run --rm test
```

Para evidenciar o isolamento:

```bash
docker compose -f docker/compose.build.yml run --rm build sh -c 'hostname; mvn -version'
docker compose -f docker/compose.test.yml run --rm test sh -c 'hostname; mvn -version'
```

Os hostnames devem ser diferentes.

## 5. Cenário 1: tudo certo

1. Confirme que `TemperatureConverter.java` não contém erro proposital.
2. Faça commit e push.
3. No Jenkins, clique em **Build Now**.
4. Abra **Console Output**.
5. Mostre a criação do container de build, o `BUILD SUCCESS`, a criação de outro container para testes e `Tests run: 4, Failures: 0, Errors: 0`.
6. Mostre o resultado **SUCCESS** e o relatório JUnit.

## 6. Cenário 2: falha na compilação

No Windows PowerShell:

```powershell
./scripts/enable-build-failure.ps1
git add src/main/java/br/edu/portfolio/TemperatureConverter.java
git commit -m "Demonstra falha de compilação"
git push
```

No Jenkins, clique em **Build Now**. A etapa de build deve exibir o erro `';' expected`. A etapa de testes ficará como **skipped**, pois o pipeline declarativo interrompe as etapas seguintes após a falha.

Depois da gravação, restaure o projeto:

```powershell
./scripts/restore-success.ps1
git add src/main/java/br/edu/portfolio/TemperatureConverter.java
git commit -m "Restaura versão válida"
git push
```

## Arquivos principais

- `Jenkinsfile`: define checkout, build, testes e limpeza;
- `docker/compose.build.yml`: container exclusivo para compilação e empacotamento;
- `docker/compose.test.yml`: container exclusivo para testes JUnit;
- `jenkins/docker-compose.yml`: sobe o Jenkins local;
- `jenkins/Dockerfile`: adiciona Docker CLI, Compose e plugins ao Jenkins;
- `ROTEIRO_VIDEOS.md`: roteiro de gravação dos dois cenários;
- `CHECKLIST_ENTREGA.md`: conferência final antes do envio.

