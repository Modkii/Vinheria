<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.vinheria.data.CatalogoVinhos" %>
<%@ page import="com.vinheria.model.Vinho" %>
<%@ page import="java.math.BigDecimal" %>
<%@ page import="java.util.LinkedHashMap" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.Optional" %>
<%
    Map<Integer, Integer> carrinho = (Map<Integer, Integer>) session.getAttribute("carrinho");
    if (carrinho == null) {
        carrinho = new LinkedHashMap<>();
        session.setAttribute("carrinho", carrinho);
    }

    String acao = request.getParameter("acao");

    if ("add".equalsIgnoreCase(acao)) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            int atual = carrinho.getOrDefault(id, 0);
            carrinho.put(id, atual + 1);
            response.sendRedirect("carrinho.jsp");
            return;
        } catch (Exception ignored) {
        }
    }

    if ("remove".equalsIgnoreCase(acao)) {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            carrinho.remove(id);
            response.sendRedirect("carrinho.jsp");
            return;
        } catch (Exception ignored) {
        }
    }

    if ("update".equalsIgnoreCase(acao)) {
        Map<Integer, Integer> atualizado = new LinkedHashMap<>();
        for (Integer id : carrinho.keySet()) {
            String parametro = request.getParameter("qtd_" + id);
            try {
                int qtd = Integer.parseInt(parametro);
                if (qtd > 0) {
                    atualizado.put(id, qtd);
                }
            } catch (Exception ignored) {
            }
        }
        carrinho.clear();
        carrinho.putAll(atualizado);
        response.sendRedirect("carrinho.jsp");
        return;
    }

    BigDecimal total = BigDecimal.ZERO;
%>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Carrinho | Vinheria Agnello</title>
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

            <input class="nav-toggle" type="checkbox" id="nav-toggle-carrinho">
            <label class="nav-toggle-button" for="nav-toggle-carrinho" aria-label="Abrir menu">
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
                <h1>Seu Carrinho</h1>
                <p class="subtitle">Revise os itens antes de finalizar a compra.</p>
            </div>

            <% if (carrinho.isEmpty()) { %>
            <section class="empty-state">
                <h2>Carrinho vazio</h2>
                <p>Adicione seus rótulos preferidos para começar.</p>
                <a class="btn btn-primary" href="produtos.jsp">Ir para produtos</a>
            </section>
            <% } else { %>
            <form method="post" action="carrinho.jsp" class="cart-table-wrap">
                <input type="hidden" name="acao" value="update">
                <table class="cart-table">
                    <thead>
                        <tr>
                            <th>Produto</th>
                            <th>Preço</th>
                            <th>Quantidade</th>
                            <th>Subtotal</th>
                            <th>Ação</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Map.Entry<Integer, Integer> item : carrinho.entrySet()) {
                            int id = item.getKey();
                            int quantidade = item.getValue();
                            Optional<Vinho> vinhoOpt = CatalogoVinhos.buscarPorId(id);
                            if (!vinhoOpt.isPresent()) {
                                continue;
                            }
                            Vinho vinho = vinhoOpt.get();
                            BigDecimal subtotal = vinho.getPreco().multiply(BigDecimal.valueOf(quantidade));
                            total = total.add(subtotal);
                        %>
                        <tr>
                            <td><%= vinho.getNome() %></td>
                            <td>R$ <%= vinho.getPreco() %></td>
                            <td>
                                <input
                                    class="qty-input"
                                    type="number"
                                    min="1"
                                    name="qtd_<%= id %>"
                                    value="<%= quantidade %>">
                            </td>
                            <td>R$ <%= subtotal %></td>
                            <td><a class="text-link danger" href="carrinho.jsp?acao=remove&id=<%= id %>">Remover</a></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>

                <div class="cart-actions">
                    <button class="btn btn-secondary" type="submit">Atualizar quantidades</button>
                    <div class="cart-total">Total: <strong>R$ <%= total %></strong></div>
                </div>

                <!-- Futuro cloud: ao integrar gateway de pagamento, iniciar checkout seguro aqui. -->
            </form>
            <% } %>
        </div>
    </main>

    <jsp:include page="WEB-INF/jspf/footer.jspf" />
</body>
</html>
