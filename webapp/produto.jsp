<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.vinheria.data.CatalogoVinhos" %>
<%@ page import="com.vinheria.model.Vinho" %>
<%@ page import="java.util.Optional" %>
<%
    int id = -1;
    try {
        id = Integer.parseInt(request.getParameter("id"));
    } catch (Exception ignored) {
    }

    Optional<Vinho> vinhoOpt = CatalogoVinhos.buscarPorId(id);
    String assetVersion = "20260414-4";
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Detalhe do Produto | Vinheria Agnello</title>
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

            <input class="nav-toggle" type="checkbox" id="nav-toggle-produto">
            <label class="nav-toggle-button" for="nav-toggle-produto" aria-label="Abrir menu">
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

    <main class="section">
        <div class="container">
            <% if (vinhoOpt.isPresent()) {
                Vinho vinho = vinhoOpt.get();
            %>
            <article class="product-detail reveal">
                <img class="product-image" src="<%= vinho.getImagem() %>?v=<%= assetVersion %>" alt="<%= vinho.getNome() %>">
                <div class="product-content">
                    <p class="eyebrow">Rótulo selecionado</p>
                    <h1><%= vinho.getNome() %></h1>
                    <p class="product-description"><%= vinho.getDescricaoDetalhada() %></p>

                    <ul class="product-specs">
                        <li><strong>Uva:</strong> <%= vinho.getUva() %></li>
                        <li><strong>Safra:</strong> <%= vinho.getSafra() %></li>
                        <li><strong>Origem:</strong> <%= vinho.getPais() %></li>
                        <li><strong>Volume:</strong> <%= vinho.getVolumeMl() %>ml</li>
                    </ul>

                    <div class="product-buy">
                        <span class="price-lg">R$ <%= vinho.getPreco() %></span>
                        <a class="btn btn-primary" href="carrinho.jsp?acao=add&id=<%= vinho.getId() %>">Adicionar ao carrinho</a>
                    </div>
                </div>
            </article>
            <% } else { %>
            <section class="empty-state">
                <h1>Produto não encontrado</h1>
                <p>O item selecionado não está disponível no momento.</p>
                <a class="btn btn-primary" href="produtos.jsp">Voltar ao catálogo</a>
            </section>
            <% } %>
        </div>
    </main>

    <jsp:include page="WEB-INF/jspf/footer.jspf" />
</body>
</html>
