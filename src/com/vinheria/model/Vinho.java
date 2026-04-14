package com.vinheria.model;

import java.math.BigDecimal;

public class Vinho {
    private final int id;
    private final String nome;
    private final BigDecimal preco;
    private final String descricaoCurta;
    private final String descricaoDetalhada;
    private final String uva;
    private final int safra;
    private final String pais;
    private final int volumeMl;
    private final String imagem;

    public Vinho(
        int id,
        String nome,
        BigDecimal preco,
        String descricaoCurta,
        String descricaoDetalhada,
        String uva,
        int safra,
        String pais,
        int volumeMl,
        String imagem
    ) {
        this.id = id;
        this.nome = nome;
        this.preco = preco;
        this.descricaoCurta = descricaoCurta;
        this.descricaoDetalhada = descricaoDetalhada;
        this.uva = uva;
        this.safra = safra;
        this.pais = pais;
        this.volumeMl = volumeMl;
        this.imagem = imagem;
    }

    public int getId() {
        return id;
    }

    public String getNome() {
        return nome;
    }

    public BigDecimal getPreco() {
        return preco;
    }

    public String getDescricaoCurta() {
        return descricaoCurta;
    }

    public String getDescricaoDetalhada() {
        return descricaoDetalhada;
    }

    public String getUva() {
        return uva;
    }

    public int getSafra() {
        return safra;
    }

    public String getPais() {
        return pais;
    }

    public int getVolumeMl() {
        return volumeMl;
    }

    public String getImagem() {
        return imagem;
    }
}
