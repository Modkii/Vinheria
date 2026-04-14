# Vinheria Agnello (JSP + Tomcat)

Projeto web JSP pronto para execução local no Apache Tomcat.

## Requisitos

- Java 17+
- Maven 3.8+
- Tomcat 10.1+ (usa namespace `jakarta.*`)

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
   - `http://localhost:8080/vinheria-agnello/`

## Estrutura atual

- `webapp/`: JSP, CSS e recursos estáticos
- `src/`: classes Java (modelo e catálogo)
- `pom.xml`: build Maven para WAR

## Observações cloud

- O catálogo está em `src/com/vinheria/data/CatalogoVinhos.java` e pode ser substituído por persistência em banco.
- Login/cadastro estão prontos para integração futura com provedores de autenticação cloud.
