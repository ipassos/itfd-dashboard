# ==============================================================================
# DASHBOARD INTERATIVO: Índice Territorial de Fricção Digital (ITFD)
# ARQUIVO: server.R (backend)
# ==============================================================================

function(input, output, session) {
  
  # Título do dashboard
  output$titulo_dinamico <- renderText({ t_txt("titulo_app", input$idioma) })
  
  # Constrói toda a interface baseada no idioma escolhido
  # Constrói toda a interface baseada no idioma escolhido
  output$interface_principal <- renderUI({
    lang <- input$idioma
    
    # --------------------------------------------------------------------------
    # CONSTRUÇÃO DO MENU AGRUPADO
    # --------------------------------------------------------------------------
    lista_escolhas <- list()
    
    # Grupo 1: O Indicador Geral
    lista_escolhas[[t_txt("grp_indicador", lang)]] <- c(
      setNames("ITFD_score", t_txt("ITFD_score", lang))
    )
    
    # Grupo 2: As Dimensões do PCA
    lista_escolhas[[t_txt("grp_dimensoes", lang)]] <- c(
      setNames("dim1_deserto_direitos_score", t_txt("dim1_deserto_direitos_score", lang)),
      setNames("dim2_saude_cuidado_score",    t_txt("dim2_saude_cuidado_score", lang)),
      setNames("dim3_apagao_escolar_score",   t_txt("dim3_apagao_escolar_score", lang)),
      setNames("dim4_isolamento_mov_score",   t_txt("dim4_isolamento_mov_score", lang))
    )
    
    # Grupo 3: Variáveis de Saúde e Assistência
    lista_escolhas[[t_txt("grp_estatal", lang)]] <- c(
      setNames("custo_social_cras",     t_txt("custo_social_cras", lang)),
      setNames("custo_social_creas",    t_txt("custo_social_creas", lang)),
      setNames("distancia_ubs_metros",  t_txt("distancia_ubs_metros", lang)),
      setNames("habitantes_por_ubs",    t_txt("habitantes_por_ubs", lang))
    )
    
    # Grupo 4: Variáveis Tech e Educação
    lista_escolhas[[t_txt("grp_tech_edu", lang)]] <- c(
      setNames("dist_antena_metros",           t_txt("dist_antena_metros", lang)),
      setNames("mediana_download_micro",       t_txt("mediana_download_micro", lang)),
      setNames("precariedade_digital_entorno", t_txt("precariedade_digital_entorno", lang)),
      setNames("tx_letramento_digital_entorno", t_txt("tx_letramento_digital_entorno", lang)),
      setNames("alunos_por_pc_entorno",        t_txt("alunos_por_pc_entorno", lang)),
      setNames("taxa_abandono_entorno",        t_txt("taxa_abandono_entorno", lang))
    )
    
    # Grupo 5: Variáveis Urbanas e Logística
    lista_escolhas[[t_txt("grp_urbana", lang)]] <- c(
      setNames("log_oferta_onibus",     t_txt("log_oferta_onibus", lang)),
      setNames("dist_banco_m",          t_txt("dist_banco_m", lang)),
      setNames("friccao_logistica",     t_txt("friccao_logistica", lang)),
      setNames("friccao_pedestre",      t_txt("friccao_pedestre", lang)),
      setNames("falha_infraestrutura",  t_txt("falha_infraestrutura", lang)),
      setNames("friccao_invisibilidade", t_txt("friccao_invisibilidade", lang)),
      setNames("flag_risco_ambiental",  t_txt("flag_risco_ambiental", lang))
    )
    
    # --------------------------------------------------------------------------
    # ESTRUTURA VISUAL DO APLICATIVO
    # --------------------------------------------------------------------------
    tabsetPanel(
      
      # ABA 1: Explorador Espacial
      tabPanel(t_txt("aba_mapa", lang), icon = icon("map"),
               br(),
               sidebarLayout(
                 sidebarPanel(
                   h4(t_txt("titulo_controles", lang)),
                   p(t_txt("desc_controles", lang)),
                   
                   # NOVO BOTÃO: Escolha de Setor vs Bairro
                   radioButtons("nivel_espacial", t_txt("label_nivel", lang),
                                choices = setNames(
                                  c("bairro", "setor"), 
                                  c(t_txt("nivel_bairro", lang), t_txt("nivel_setor", lang))
                                ), 
                                selected = "bairro", inline = TRUE),
                   
                   hr(),
                   
                   # MENU SUSPENSO AGRUPADO
                   selectInput("variavel_selecionada", t_txt("label_variavel", lang), 
                               choices = lista_escolhas, selected = "ITFD_score"),
                   
                   uiOutput("caixa_explicativa"),
                   hr(),
                   p(em(t_txt("msg_rodape", lang))),
                   p(strong(t_txt("fonte", lang)))
                 ),
                 
                 mainPanel(
                   h4(t_txt("tiulo_mapa", lang)),
                   leafletOutput(outputId = "mapa_interativo", height = "600px"),
                   hr(),
                   h4(t_txt("titulo_tabela", lang)),
                   DTOutput(outputId = "tabela_dados")
                 )
               )
      ),
      
      # ABA 2: Sobre o Projeto
      tabPanel(t_txt("aba_sobre", lang), icon = icon("book"),
               br(),
               fluidRow(
                 column(10, offset = 1, 
                        h4(t_txt("titulo_sobre", lang)),
                        p(t_txt("texto_sobre_1", lang)),
                        p(t_txt("texto_sobre_2", lang)),
                        p(t_txt("texto_sobre_3", lang)),
                        
                        tags$ul(style = "margin-bottom: 25px; font-size: 1.05em;",
                                tags$li(t_txt("texto_sobre_eixo1", lang)),
                                tags$li(t_txt("texto_sobre_eixo2", lang)),
                                tags$li(t_txt("texto_sobre_eixo3", lang)),
                                tags$li(t_txt("texto_sobre_eixo4", lang))
                        ),
                        
                        hr(), 
                        
                        # Autoria e contexto
                        h4(t_txt("titulo_autoria", lang)),
                        p(t_txt("texto_autoria", lang)),
                        
                        br(),
                        
                        # Código aberto e link codeberg
                        h4(t_txt("titulo_codigo", lang)),
                        p(t_txt("texto_codigo", lang)),
                        tags$a(
                          href = "https://codeberg.org/ipassos/itfd-dashboard.git", 
                          target = "_blank", 
                          class = "btn btn-outline-primary", 
                          style = "margin-bottom: 20px;",
                          icon("code-branch"), 
                          t_txt("botao_codeberg", lang)
                        ),
                        
                        hr(),
                        
                        # Metodologia PCA
                        h2(t_txt("titulo_proximos_passos", lang), style = "margin-top: 30px;"),
                        p(strong(t_txt("subtítulo_pca", lang))),
                        
                        p(
                          em(t_txt("nota_atualizacao_label", lang)), 
                          t_txt("texto_pca_detalhe", lang)
                        )
                 ) 
               ) 
      ) 
    ) 
  })
  # ----------------------------------------------------------------------------
  # Texto Dinâmica
  # ----------------------------------------------------------------------------
  output$caixa_explicativa <- renderUI({
    req(input$variavel_selecionada) 
    lang <- input$idioma
    var_plot <- input$variavel_selecionada
    
    linha_explicacao <- dicionario %>% 
      filter(tipo == "explicacao", chave == var_plot) %>% 
      pull(.data[[lang]]) 
    
    if(length(linha_explicacao) == 0) {
      texto <- t_txt("sem_texto", lang)
    } else {
      texto <- linha_explicacao[1]
    }
    
    card(
      card_header(t_txt("titulo_caixa_exp", lang), class = "bg-primary"),
      card_body(texto)
    )
  })
  
  # ----------------------------------------------------------------------------
  # Mapa Interativo
  # ----------------------------------------------------------------------------
  output$mapa_interativo <- renderLeaflet({
    req(input$variavel_selecionada, input$nivel_espacial)
    var_plot <- input$variavel_selecionada
    lang <- input$idioma
    nivel <- input$nivel_espacial
    
    # 1. Escolhe a base de dados dependendo do nível espacial
    dados_sf <- if (nivel == "bairro") base_bairros else base_tcc
    
    nome_exibicao <- t_txt(var_plot, lang)
    valores <- dados_sf[[var_plot]]
    
    sep_milhar <- ifelse(lang == "pt", ".", ",")
    sep_decimal <- ifelse(lang == "pt", ",", ".")
    
    # 2. Lógica Condicional de Escala (Discreta vs Contínua)
    # Só é binário se for Favela/Risco E estivermos olhando para o setor censitário
    is_discrete <- var_plot %in% c("flag_favela", "flag_risco_ambiental") && nivel == "setor"
    
    if (is_discrete) {
      # Mapeia 0 e 1 para cores categóricas fixas
      paleta_cores <- colorFactor(palette = c("#2c7bb6", "#d7191c"), domain = c(0, 1))
      
      valores_formatados <- ifelse(valores == 1, t_txt("label_sim", lang), t_txt("label_nao", lang))
      
      # Legenda categórica
      formatacao_legenda <- function(type, cuts, p) {
        c(t_txt("label_nao", lang), t_txt("label_sim", lang))
      }
      
    } else {
      # Mapeia valores numéricos contínuos
      paleta_cores <- colorNumeric(palette = "inferno", domain = valores, reverse = TRUE, na.color = "transparent")
      
      valores_formatados <- format(round(valores, 2), big.mark = sep_milhar, decimal.mark = sep_decimal, nsmall = 2)
      
      # Legenda contínua
      formatacao_legenda <- function(type, cuts, p) {
        format(round(cuts, 2), big.mark = sep_milhar, decimal.mark = sep_decimal, nsmall = 2, scientific = FALSE)
      }
    }
    
    # 3. Textos do Tooltip dinâmicos de acordo com o nível de agregação
    if (nivel == "bairro") {
      tooltip_texto <- sprintf(
        "<strong>%s:</strong> %s<br/><strong>População:</strong> %s<br/><strong>%s:</strong> %s",
        t_txt("col_bairro", lang), dados_sf$name_neighborhood,      
        format(round(dados_sf$populacao, 0), big.mark = sep_milhar),
        nome_exibicao, valores_formatados
      ) %>% lapply(htmltools::HTML)
    } else {
      tooltip_texto <- sprintf(
        "<strong>%s:</strong> %s<br/><strong>%s:</strong> %s<br/><strong>%s:</strong> %s",
        t_txt("col_setor", lang), dados_sf$code_tract, 
        t_txt("col_bairro", lang), dados_sf$name_neighborhood,      
        nome_exibicao, valores_formatados
      ) %>% lapply(htmltools::HTML)
    }
    
    # 4. Renderiza o mapa com Leaflet
    leaflet(dados_sf, options = leafletOptions(minZoom = 10, maxZoom = 18)) %>%
      addProviderTiles(providers$CartoDB.Positron) %>% 
      # setMaxBounds opcional, deixe se quiser travar em Porto Alegre
      addPolygons(
        fillColor = ~paleta_cores(valores), weight = if(nivel == "bairro") 1.5 else 0.5, 
        opacity = 1, color = "white",
        dashArray = if(nivel == "bairro") "" else "3", fillOpacity = 0.85,
        highlightOptions = highlightOptions(weight = 3, color = "#333", dashArray = "", fillOpacity = 1, bringToFront = TRUE),
        label = tooltip_texto,
        labelOptions = labelOptions(style = list("font-weight" = "normal", padding = "3px 8px"), textsize = "13px", direction = "auto")
      ) %>%
      addLegend(
        pal = paleta_cores, 
        values = if(is_discrete) c(0, 1) else valores, 
        opacity = 0.9, 
        title = nome_exibicao, 
        position = "bottomright",
        labFormat = formatacao_legenda
      )
  })
  
  # ----------------------------------------------------------------------------
  # Tabela Interativa
  # ----------------------------------------------------------------------------
  output$tabela_dados <- renderDT({
    req(input$variavel_selecionada)
    var_plot <- input$variavel_selecionada
    lang <- input$idioma
    
    nome_exibicao <- t_txt(var_plot, lang)
    nome_setor <- t_txt("col_setor", lang)
    nome_bairro <- t_txt("col_bairro", lang) 
    nome_regiao_op <- t_txt("col_regiao_op", lang)
    nome_pop <- t_txt("col_pop", lang)
    
    sep_milhar <- ifelse(lang == "pt", ".", ",")
    sep_decimal <- ifelse(lang == "pt", ",", ".")
    
    base_tcc %>%
      st_drop_geometry() %>% 
      select(code_tract, name_neighborhood, regiao_op, populacao, all_of(var_plot)) %>%
      arrange(desc(.data[[var_plot]])) %>%
      rename(
        !!nome_setor := code_tract,
        !!nome_bairro := name_neighborhood,
        !!nome_regiao_op := regiao_op,
        !!nome_pop := populacao,
        !!nome_exibicao := all_of(var_plot)
      ) %>%
      datatable(options = list(pageLength = 5, scrollX = TRUE, dom = 'ftp'), rownames = FALSE) %>%
      formatRound(
        columns = nome_exibicao, 
        digits = 2, 
        mark = sep_milhar, 
        dec.mark = sep_decimal
      ) %>%
      formatRound(
        columns = nome_pop, 
        digits = 0, 
        mark = sep_milhar, 
        dec.mark = sep_decimal
      )
  })
}