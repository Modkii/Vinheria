<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cadastro | Vinheria Agnello</title>
    <link rel="stylesheet" href="css/styles.css?v=20260414-8">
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

            <input class="nav-toggle" type="checkbox" id="nav-toggle-cadastro">
            <label class="nav-toggle-button" for="nav-toggle-cadastro" aria-label="Abrir menu">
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
                <p class="eyebrow">Novo cliente</p>
                <h1>Criar conta</h1>
                <p>Cadastre-se para uma experiência de compra mais rápida e personalizada.</p>
                <form class="auth-form" action="#" method="post">
                    <label for="nome">Nome completo</label>
                    <input id="nome" type="text" name="nome" placeholder="Seu nome" required>

                    <label for="emailCadastro">E-mail</label>
                    <input id="emailCadastro" type="email" name="email" placeholder="seu@email.com" required>

                    <label for="senhaCadastro">Senha</label>
                    <input id="senhaCadastro" type="password" name="senha" placeholder="Crie uma senha" required>

                    <label for="confirmacaoSenha">Confirmar senha</label>
                    <input id="confirmacaoSenha" type="password" name="confirmacaoSenha" placeholder="Repita a senha" required>

                    <button class="btn btn-primary" type="submit">Cadastrar</button>
                </form>
                <p class="auth-note">Já possui conta? <a class="text-link" href="login.jsp">Fazer login</a></p>
                <!-- Futuro cloud: persistir usuario em banco e adicionar validacao server-side. -->
            </section>

            <aside class="auth-aside reveal">
                <h2>Benefícios</h2>
                <ul>
                    <li>Acesso a ofertas exclusivas</li>
                    <li>Rastreamento de pedidos</li>
                    <li>Listas de favoritos por ocasião</li>
                </ul>
                <div class="auth-logo-spot">
                    <img src="<%= basePath %>/images/logo2.png?v=20260414-7" alt="Logo Vinheria Agnello">
                </div>
            </aside>
        </div>
    </main>

    <jsp:include page="WEB-INF/jspf/footer.jspf" />
</body>
</html>
