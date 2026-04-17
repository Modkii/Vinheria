<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.vinheria.data.CatalogoVinhos" %>
<%@ page import="com.vinheria.model.Vinho" %>
<%@ page import="java.util.List" %>
<%
    List<Vinho> destaques = CatalogoVinhos.listarTodos();
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vinheria Agnello | Rótulos Premium</title>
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

            <input class="nav-toggle" type="checkbox" id="nav-toggle-index">
            <label class="nav-toggle-button" for="nav-toggle-index" aria-label="Abrir menu">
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

    <main>
        <section class="hero">
            <div class="container hero-layout">
                <div class="hero-content">
                    <p class="eyebrow">Seleção exclusiva</p>
                    <h1>Elegância em cada taça</h1>
                    <p>Na Vinheria Agnello, cada rótulo é escolhido para proporcionar uma experiência sofisticada e memorável.</p>
                    <div class="hero-actions">
                        <a class="btn btn-primary" href="produtos.jsp">Explorar Vinhos</a>
                        <a class="btn btn-secondary" href="cadastro.jsp">Criar Conta</a>
                    </div>
                </div>
                <div class="hero-visual" aria-hidden="true">
                    <img src="<%= basePath %>/images/logo2.png?v=20260414-2" onerror="this.onerror=null;this.src='images/logo2.png?v=20260414-2';" alt="Logo Vinheria Agnello">
                </div>
            </div>
        </section>

        <section class="section">
            <div class="container">
                <div class="section-heading">
                    <h2>Destaques da casa</h2>
                    <a class="text-link" href="produtos.jsp">Ver catálogo completo</a>
                </div>
                <div class="cards-grid">
                    <%
                        int limite = Math.min(3, destaques.size());
                        for (int i = 0; i < limite; i++) {
                            Vinho vinho = destaques.get(i);
                    %>
                    <article class="wine-card reveal">
                        <div class="wine-card-image">
                            <img src="<%= vinho.getImagem() %>" alt="<%= vinho.getNome() %>">
                        </div>
                        <div class="card-body">
                            <h3><%= vinho.getNome() %></h3>
                            <p><%= vinho.getDescricaoCurta() %></p>
                            <div class="card-footer">
                                <span class="price">R$ <%= vinho.getPreco() %></span>
                                <a class="btn btn-tertiary" href="produto.jsp?id=<%= vinho.getId() %>">Ver mais</a>
                            </div>
                        </div>
                    </article>
                    <% } %>
                </div>
            </div>
        </section>
    </main>

    <jsp:include page="WEB-INF/jspf/footer.jspf" />
</body>
</html>
