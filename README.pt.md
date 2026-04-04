# Índice Territorial de Fricção Digital (ITFD) | Dashboard

[![Acesso ao Dashboard](https://img.shields.io/badge/Acesso_ao_Dashboard-ShinyApps.io-blue?style=for-the-badge)](https://ipassos.shinyapps.io/itfd-dashboard/)

[ 🇺🇸 English Version ](README.en.md) 

---

### Sobre o projeto

Bem-vindo(a) ao painel interativo de mapeamento das desigualdades sociotécnicas de Porto Alegre, Brasil. Esta aplicação de código aberto é o produto de um Trabalho de Conclusão de Curso (TCC) em Estatística na Universidade Federal do Rio Grande do Sul (UFRGS), sob orientação do Prof. Cristiano Lima Hackmann.

![Interface do Dashboard](prints/itdf-pt-1.png)

O **Índice Territorial de Fricção Digital (ITFD)** propõe que a exclusão digital não se resume à posse de um smartphone, mas a um acúmulo de fricções materiais e burocráticas impostas pelo território no capitalismo de plataforma. 

Atualmente, o painel disponibiliza tanto o mapeamento das variáveis brutas quanto do indicador sintético definitivo, derivado de uma Análise de Componentes Principais (PCA) que reduziu o território a quatro eixos fundamentais:

* **Fricção estatal:** distância física e saturação burocrática de equipamentos públicos de saúde e assistência social.
* **Fricção tecnológica e ambiental:** mapeamento de desertos de conectividade (antenas/ERBs) e sobreposição de áreas de risco climático.
* **Fricção de mobilidade:** acessibilidade ao transporte público, compreendido como o hardware essencial para a circulação urbana.
* **Fricção educacional:** indicadores de precariedade de infraestrutura digital escolar e taxas de evasão.

* **Dimensão 1 (Deserto de Direitos):** O eixo principal de exclusão, evidenciando a ausência simultânea de pavimentação, saneamento e assistência social (Pobreza Sincronizada).
* **Dimensão 2 (Isolamento da Saúde):** Captura o distanciamento da rede de Atenção Básica, mostrando territórios com severo déficit de acesso primário ao SUS.
* **Dimensão 3 (Apagão Escolar Digital):** Isola a exclusão tecnológica escolar, mapeando os bolsões onde faltam internet, laboratórios e letramento nas escolas do entorno.
* **Dimensão 4 (Isolamento de Mobilidade):** Demonstra a variação na densidade de transporte público atrelada aos índices de evasão escolar.

<<<<<<< HEAD
*Nota: O **ITFD Geral (Score 0-100)** é a soma ponderada dessas componentes, sintetizando a exclusão espacial do capitalismo de plataforma em Porto Alegre.*
=======
>>>>>>> e3bc9aa0dc0a6f497824cd904d931916f3966ed2

###  Tecnologias e arquitetura

Este painel foi construído inteiramente com ferramentas de código aberto:

* **R & Shiny:** framework principal para processamento de dados e aplicação web reativa.
* **sf & leaflet:** manipulação de dados espaciais e mapeamento web interativo.
* **bslib & DT:** estilização da interface (bootswatch) e tabelas de dados interativas.
* **i18n:** dicionário dinâmico customizado para tradução em tempo real (PT/EN).

**Estrutura de arquivos:**
A aplicação segue uma arquitetura modular para separação de responsabilidades (*separation of concerns*):
- `global.R`: carrega pacotes, bases espaciais (`.rds`) e o dicionário de tradução.
- `ui.R`: define o esqueleto HTML estático, layout da interface e botões de modo escuro.
- `server.R`: gerencia a lógica reativa, cruzamentos espaciais e componentes interativos.

### Como rodar localmente

Este projeto utiliza o `renv` para gerenciamento de dependências, garantindo total reprodutibilidade.

1. Clone este repositório:

   ```bash
   git clone https://codeberg.org/ipassos/itfd-dashboard.git
   ```
   
2. Abra o projeto no RStudio (abrindo o arquivo `.Rproj`, se disponível).

3. O `renv` deve inicializar automaticamente. Caso não ocorra, execute:

```r
install.packages("renv")
```

4. Restaure o ambiente com as versões exatas dos pacotes:

```r
renv::restore()
```

5. Execute a aplicação:

```r
shiny::runApp()
```

### Sobre a autora

Iara Cunha Passos

Engenheira/Cientista de Dados e Socióloga. Entusiasta da soberania de dados, tecnologias de código aberto e do mapeamento de vulnerabilidades algorítmicas.

Organizadora de comunidades na R-Ladies Porto Alegre e AI Inclusive.

