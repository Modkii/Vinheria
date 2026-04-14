package com.vinheria.data;

import com.vinheria.model.Vinho;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

public final class CatalogoVinhos {
    private static final List<Vinho> VINHOS;
    private static final Map<Integer, Vinho> VINHOS_POR_ID;

    static {
        List<Vinho> vinhos = new ArrayList<>();

        vinhos.add(new Vinho(
            1,
            "Barolo Classico DOCG",
            new BigDecimal("289.90"),
            "Vermelho intenso e estruturado, com notas de cereja madura e especiarias.",
            "Um rótulo italiano elegante para ocasiões especiais. Apresenta taninos finos, acidez equilibrada e final persistente. Harmoniza com carnes nobres, risotos trufados e queijos curados.",
            "Nebbiolo",
            2018,
            "Itália",
            750,
            "images/vinho-barolo.jpg"
        ));

        vinhos.add(new Vinho(
            2,
            "Chardonnay Reserve",
            new BigDecimal("159.50"),
            "Branco encorpado, com toque amanteigado e frutas tropicais.",
            "Vinho branco sofisticado, fermentado parcialmente em barrica, trazendo textura cremosa e excelente equilíbrio. Ideal com frutos do mar, peixes gordos e massas com molho branco.",
            "Chardonnay",
            2021,
            "Chile",
            750,
            "images/vinho-chardonnay.jpg"
        ));

        vinhos.add(new Vinho(
            3,
            "Malbec Gran Reserva",
            new BigDecimal("198.00"),
            "Aromas de ameixa, violeta e leve toque de carvalho.",
            "Malbec de altitude com ótima concentração e frescor. Seu perfil elegante combina taninos macios e final frutado, perfeito para grelhados e pratos de sabor marcante.",
            "Malbec",
            2020,
            "Argentina",
            750,
            "images/vinho-malbec.jpg"
        ));

        vinhos.add(new Vinho(
            4,
            "Rosé de Provence",
            new BigDecimal("142.90"),
            "Rosé delicado, seco e refrescante com notas florais.",
            "Um clássico da Provence com perfil leve e refinado. Excelente para dias quentes, entradas, saladas e cozinha mediterrânea. Final limpo e vibrante.",
            "Grenache, Cinsault",
            2022,
            "França",
            750,
            "images/vinho-rose.jpg"
        ));

        vinhos.add(new Vinho(
            5,
            "Douro Selection",
            new BigDecimal("176.40"),
            "Blend português complexo, com frutas negras e toque mineral.",
            "Produzido no Vale do Douro, entrega corpo médio-alto, boa concentração e elegância. Excelente com cordeiro, embutidos artesanais e pratos de longa cocção.",
            "Touriga Nacional, Tinta Roriz",
            2019,
            "Portugal",
            750,
            "images/vinho-douro.jpg"
        ));

        vinhos.add(new Vinho(
            6,
            "Cabernet Sauvignon Gran Reserva",
            new BigDecimal("214.90"),
            "Estruturado, com notas de cassis, tabaco e madeira elegante.",
            "Um Cabernet clássico, com taninos firmes e final prolongado. Ideal para harmonizar com carnes vermelhas, assados e queijos intensos, mantendo um perfil sofisticado e equilibrado.",
            "Cabernet Sauvignon",
            2020,
            "Brasil",
            750,
            "images/vinho-cabernet.jpg"
        ));

        VINHOS = Collections.unmodifiableList(vinhos);

        Map<Integer, Vinho> porId = new LinkedHashMap<>();
        for (Vinho vinho : VINHOS) {
            porId.put(vinho.getId(), vinho);
        }
        VINHOS_POR_ID = Collections.unmodifiableMap(porId);
    }

    private CatalogoVinhos() {
    }

    public static List<Vinho> listarTodos() {
        return VINHOS;
    }

    public static Optional<Vinho> buscarPorId(int id) {
        return Optional.ofNullable(VINHOS_POR_ID.get(id));
    }

    // Ponto de extensao para cloud:
    // no futuro, trocar este catalogo fixo por consultas em banco de dados.
}
