# Vinheria Agnello (JSP + Tomcat)

Projeto web JSP pronto para execução local no Apache Tomcat.

## Requisitos

- Java 8+ (recomendado Java 17 ou 21)
- Maven 3.8+
- Tomcat 9+

## Build do WAR

Na raiz do projeto:

```bash
mvn clean package
```

Artefato gerado:

- `target/vinheria-agnello.war`

## Deploy no Tomcat

1. Copie `target/vinheria-agnello.war` para a pasta `webapps` do Tomcat.
2. Inicie o Tomcat.
3. Acesse:
   - `http://localhost:<porta-do-connector>/vinheria-agnello/`

Observação: neste ambiente, o `server.xml` do Tomcat está configurado com porta `2525`.

## Diagnóstico rápido de startup (Windows)

Se o Tomcat "crasha" ao subir, normalmente é porque já existe outra instância em execução usando as mesmas portas.

1. Verifique portas em uso:

```powershell
Get-NetTCPConnection -State Listen | Where-Object { $_.LocalPort -in 2525,8005,8080 } | Select-Object LocalPort,OwningProcess
```

2. Descubra o processo dono da porta:

```powershell
Get-CimInstance Win32_Process -Filter "ProcessId=<PID>" | Select-Object ProcessId,Name,CommandLine
```

3. Se estiver usando serviço do Windows, prefira controlar só por serviço (evite abrir uma segunda instância manual):

```powershell
Get-Service Tomcat9
Stop-Service Tomcat9
Start-Service Tomcat9
```

4. Refaça o deploy com build limpo:

```powershell
mvn clean package
```

## Estrutura atual

- `webapp/`: JSP, CSS e recursos estáticos
- `src/`: classes Java (modelo e catálogo)
- `pom.xml`: build Maven para WAR

## Observações cloud

- O catálogo está em `src/com/vinheria/data/CatalogoVinhos.java` e pode ser substituído por persistência em banco.
- Login/cadastro estão prontos para integração futura com provedores de autenticação cloud.
