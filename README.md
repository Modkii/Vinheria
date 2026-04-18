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

## Deploy no Tomcat (Windows)

Neste ambiente, o Tomcat está em `C:\Program Files\Apache Software Foundation\Tomcat 9.0` e o conector HTTP está na porta `2525`.

URL da aplicação:

- `http://localhost:2525/vinheria-agnello/`

### Opção A: deploy limpo (recomendado)

Use esta opção quando tiver permissão para parar/iniciar o serviço `Tomcat9`.

```powershell
$tomcatBase = "C:\Program Files\Apache Software Foundation\Tomcat 9.0"
$appName = "vinheria-agnello"

Stop-Service Tomcat9
Remove-Item -Recurse -Force "$tomcatBase\webapps\$appName" -ErrorAction SilentlyContinue
Remove-Item -Recurse -Force "$tomcatBase\work\Catalina\localhost\$appName" -ErrorAction SilentlyContinue
Copy-Item ".\target\$appName.war" "$tomcatBase\webapps\$appName.war" -Force
Start-Service Tomcat9
```

### Opção B: hot deploy (sem parar serviço)

Use quando não houver permissão para `Stop-Service` no terminal atual.

```powershell
$tomcatBase = "C:\Program Files\Apache Software Foundation\Tomcat 9.0"
Copy-Item ".\target\vinheria-agnello.war" "$tomcatBase\webapps\vinheria-agnello.war" -Force
```

Depois valide no navegador:

- `http://localhost:2525/vinheria-agnello/carrinho.jsp`

## Tomcat não atualiza? (checklist rápido)

1. Gere artefato novo:

```powershell
mvn clean package
Get-Item .\target\vinheria-agnello.war | Select-Object FullName,Length,LastWriteTime
```

2. Verifique se o serviço e a porta estão ativos:

```powershell
Get-Service Tomcat9
Get-NetTCPConnection -State Listen | Where-Object { $_.LocalPort -in 2525,8005,8080 } | Select-Object LocalPort,OwningProcess
```

3. Se o conteúdo antigo persistir, execute a Opção A (deploy limpo).

## Diagnóstico rápido de startup (Windows)

Se o Tomcat "crasha" ao subir, normalmente já existe outra instância em execução usando as mesmas portas.

1. Descubra o processo dono da porta:

```powershell
Get-CimInstance Win32_Process -Filter "ProcessId=<PID>" | Select-Object ProcessId,Name,CommandLine
```

2. Prefira controlar o Tomcat apenas por serviço do Windows (evite abrir uma segunda instância manual).

## Estrutura atual

- `webapp/`: JSP, CSS e recursos estáticos
- `src/`: classes Java (modelo e catálogo)
- `pom.xml`: build Maven para WAR

## Observações cloud

- O catálogo está em `src/com/vinheria/data/CatalogoVinhos.java` e pode ser substituído por persistência em banco.
- Login/cadastro estão prontos para integração futura com provedores de autenticação cloud.
