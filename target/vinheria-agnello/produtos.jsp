<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.vinheria.data.CatalogoVinhos" %>
<%@ page import="com.vinheria.model.Vinho" %>
<%@ page import="java.util.List" %>
<%
    List<Vinho> vinhos = CatalogoVinhos.listarTodos();
    String assetVersion = "20260414-4";
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Produtos | Vinheria Agnello</title>
    <link rel="stylesheet" href="css/styles.css?v=20260414-6">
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

            <input class="nav-toggle" type="checkbox" id="nav-toggle-produtos">
            <label class="nav-toggle-button" for="nav-toggle-produtos" aria-label="Abrir menu">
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
            <div class="section-heading">
                <h1>Nossos Vinhos</h1>
                <p class="subtitle">Rótulos selecionados para diferentes paladares e ocasiões.</p>
            </div>

            <div class="cards-grid">
                <% for (Vinho vinho : vinhos) { %>
                <article class="wine-card reveal">
                    <div class="wine-card-image">
                        <img src="<%= vinho.getImagem() %>?v=<%= assetVersion %>" alt="<%= vinho.getNome() %>">
                    </div>
                    <div class="card-body">
                        <h3><%= vinho.getNome() %></h3>
                        <p><%= vinho.getDescricaoCurta() %></p>
                        <div class="meta-line">
                            <span><%= vinho.getUva() %></span>
                            <span><%= vinho.getSafra() %></span>
                        </div>
                        <div class="card-footer">
                            <span class="price">R$ <%= vinho.getPreco() %></span>
                            <a class="btn btn-tertiary" href="produto.jsp?id=<%= vinho.getId() %>">Ver mais</a>
                        </div>
                    </div>
                </article>
                <% } %>
            </div>
        </div>
    </main>

    <jsp:include page="WEB-INF/jspf/footer.jspf" />
</body>
</html>
