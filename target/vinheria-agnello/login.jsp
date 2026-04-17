<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Vinheria Agnello</title>
    <link rel="stylesheet" href="css/styles.css?v=20260414-5">
</head>
<body>
    <%
        String basePath = request.getContextPath();
    %>
    <header class="navbar">
        <div class="container navbar-inner">
            <a class="logo" href="<%= basePath %>/index.jsp" aria-label="Vinheria Agnello - Página Inicial">
                <img class="logo-image" src="<%= basePath %>/images/logo1.png" alt="Logo Vinheria Agnello">
                <span class="logo-text">Vinheria Agnello</span>
            </a>

            <input class="nav-toggle" type="checkbox" id="nav-toggle-login">
            <label class="nav-toggle-button" for="nav-toggle-login" aria-label="Abrir menu">
                <span></span>
                <span></span>
                <span></span>
            </label>

            <nav class="nav-menu" aria-label="Navegação principal">
                <ul class="nav-links">
                    <li><a href="<%= basePath %>/index.jsp">Home</a></li>
                    <li><a href="<%= basePath %>/produtos.jsp">Produtos</a></li>
                    <li><a href="<%= basePath %>/carrinho.jsp">Carrinho</a></li>
                    <li class="nav-cta"><a href="<%= basePath %>/login.jsp">Login</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main class="section auth-section">
        <div class="container auth-grid">
            <section class="auth-panel reveal">
                <p class="eyebrow">Acesso do cliente</p>
                <h1>Entrar na sua conta</h1>
                <p>Gerencie pedidos, acompanhe favoritos e receba sugestões personalizadas.</p>
                <form class="auth-form" action="#" method="post">
                    <label for="email">E-mail</label>
                    <input id="email" type="email" name="email" placeholder="seu@email.com" required>

                    <label for="senha">Senha</label>
                    <input id="senha" type="password" name="senha" placeholder="••••••••" required>

                    <button class="btn btn-primary" type="submit">Entrar</button>
                </form>
                <p class="auth-note">Ainda não possui conta? <a class="text-link" href="cadastro.jsp">Cadastre-se</a></p>
                <!-- Futuro cloud: integrar autenticação com Firebase Auth, AWS Cognito ou similar. -->
            </section>

            <aside class="auth-aside reveal">
                <h2>Experiência Agnello</h2>
                <ul>
                    <li>Curadoria premium de rótulos</li>
                    <li>Recomendações por perfil de paladar</li>
                    <li>Histórico de compras e preferências</li>
                </ul>
                <div class="auth-logo-spot" aria-hidden="true">
                    <img src="<%= basePath %>/images/logo2.png" alt="">
                </div>
            </aside>
        </div>
    </main>

    <jsp:include page="WEB-INF/jspf/footer.jspf" />
</body>
</html>
