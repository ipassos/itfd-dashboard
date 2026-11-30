# ==============================================================================
# DASHBOARD INTERATIVO: Índice Territorial de Fricção Digital (ITFD)
# ARQUIVO: server.R (backend)
# ==============================================================================

function(input, output, session) {
  
  # Título do dashboard
  output$titulo_dinamico <- renderText({
    t_txt("titulo_app", input$idioma)
  })
  
  # Constrói toda a interface baseada no idioma escolhido
  output$interface_principal <- renderUI({
    lang <- input$idioma
    
    # --------------------------------------------------------------------------
    # CONSTRUÇÃO DO MENU AGRUPADO (ITFD + 4 Dimensões + 16 Variáveis Finais)
    # --------------------------------------------------------------------------
    lista_escolhas <- list()
    
    # Grupo 1: O Indicador Geral
    lista_escolhas[[t_txt("grp_indicador", lang)]] <- c(
      setNames("ITFD_score", t_txt("ITFD_score", lang))
    )
    
    # Grupo 2: As 4 Dimensões da PCA
    lista_escolhas[[t_txt("grp_dimensoes", lang)]] <- c(
      setNames("dim1_score", t_txt("dim1_score", lang)),
      setNames("dim2_score", t_txt("dim2_score", lang)),
      setNames("dim3_score", t_txt("dim3_score", lang)),
      setNames("dim4_score", t_txt("dim4_score", lang))
    )
    
    # Grupo 3: Saúde, Assistência e Demografia
    lista_escolhas[[t_txt("grp_estatal", lang)]] <- c(
      setNames("distancia_ubs_metros", t_txt("distancia_ubs_metros", lang)),
      setNames("custo_social_creas",   t_txt("custo_social_creas", lang)),
      setNames("prop_idosos_70",       t_txt("prop_idosos_70", lang))
    )
    
    # Grupo 4: Conectividade e Educação
    lista_escolhas[[t_txt("grp_tech_edu", lang)]] <- c(
      setNames("dist_antena_metros",           t_txt("dist_antena_metros", lang)),
      setNames("mediana_download_micro",       t_txt("mediana_download_micro", lang)),
      setNames("precariedade_digital_entorno", t_txt("precariedade_digital_entorno", lang)),
      setNames("alunos_por_pc_entorno",        t_txt("alunos_por_pc_entorno", lang)),
      setNames("taxa_abandono_entorno",        t_txt("taxa_abandono_entorno", lang))
    )
    
    # Grupo 5: Infraestrutura Urbana, Mobilidade e Risco
    lista_escolhas[[t_txt("grp_urbana", lang)]] <- c(
      setNames("distancia_parada_metros", t_txt("distancia_parada_metros", lang)),
      setNames("log_oferta_onibus",       t_txt("log_oferta_onibus", lang)),
      setNames("dist_banco_m",            t_txt("dist_banco_m", lang)),
      setNames("friccao_logistica",       t_txt("friccao_logistica", lang)),
      setNames("friccao_pedestre",        t_txt("friccao_pedestre", lang)),
      setNames("falha_infraestrutura",    t_txt("falha_infraestrutura", lang)),
      setNames("friccao_invisibilidade",  t_txt("friccao_invisibilidade", lang)),
      setNames("prop_area_risco",         t_txt("prop_area_risco", lang))
    )
    
    # --------------------------------------------------------------------------
    # ESTRUTURA VISUAL DO APLICATIVO
    # --------------------------------------------------------------------------
    tabsetPanel(
      
      # ABA 1: Explorador Espacial
      tabPanel(
        t_txt("aba_mapa", lang), icon = icon("map"),
        br(),
        sidebarLayout(
          sidebarPanel(
            h4(t_txt("titulo_controles", lang)),
            p(t_txt("desc_controles", lang)),
            
            radioButtons(
              "nivel_espacial",
              t_txt("label_nivel", lang),
              choices = setNames(
                c("bairro", "setor"),
                c(t_txt("nivel_bairro", lang), t_txt("nivel_setor", lang))
              ),
              selected = "bairro",
              inline = TRUE
            ),
            
            hr(),
            
            selectInput(
              "variavel_selecionada",
              t_txt("label_variavel", lang),
              choices  = lista_escolhas,
              selected = "ITFD_score"
            ),
            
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
      tabPanel(
        t_txt("aba_sobre", lang), icon = icon("book"),
        br(),
        fluidRow(
          column(
            10, offset = 1,
            h4(t_txt("titulo_sobre", lang)),
            p(t_txt("texto_sobre_1", lang)),
            p(t_txt("texto_sobre_2", lang)),
            p(t_txt("texto_sobre_3", lang)),
            
            tags$ul(
              style = "margin-bottom: 25px; font-size: 1.05em;",
              tags$li(t_txt("texto_sobre_eixo1", lang)),
              tags$li(t_txt("texto_sobre_eixo2", lang)),
              tags$li(t_txt("texto_sobre_eixo3", lang)),
              tags$li(t_txt("texto_sobre_eixo4", lang))
            ),
            
            hr(),
            
            h4(t_txt("titulo_autoria", lang)),
            p(t_txt("texto_autoria", lang)),
            
            br(),
            
            h4(t_txt("titulo_codigo", lang)),
            p(t_txt("texto_codigo", lang)),
            tags$a(
              href   = "https://codeberg.org/ipassos/itfd-dashboard",
              target = "_blank",
              class  = "btn btn-outline-primary",
              style  = "margin-bottom: 20px;",
              icon("code-branch"),
              t_txt("botao_codeberg", lang)
            ),
            
            hr(),
            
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
  # Caixa Explicativa Dinâmica
  # ----------------------------------------------------------------------------
  output$caixa_explicativa <- renderUI({
    req(input$variavel_selecionada)
    lang     <- input$idioma
    var_plot <- input$variavel_selecionada
    
    linha_explicacao <- dicionario %>%
      filter(tipo == "explicacao", chave == var_plot) %>%
      pull(.data[[lang]])
    
    texto <- if (length(linha_explicacao) == 0) {
      t_txt("sem_texto", lang)
    } else {
      linha_explicacao[1]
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
    lang     <- input$idioma
    nivel    <- input$nivel_espacial
    
    dados_sf <- if (nivel == "bairro") base_bairros else base_tcc
    
    validate(
      need(
        var_plot %in% names(dados_sf),
        if (lang == "pt") {
          "Indicador disponível apenas na escala de setores censitários."
        } else {
          "Indicator available only at the census tract level."
        }
      )
    )
    
    nome_exibicao <- t_txt(var_plot, lang)
    valores       <- as.numeric(dados_sf[[var_plot]])
    
    sep_milhar  <- ifelse(lang == "pt", ".", ",")
    sep_decimal <- ifelse(lang == "pt", ",", ".")
    
    # Escala fixa 0-100 para ITFD e dimensões; dinâmica para indicadores brutos
    vars_escore <- c("ITFD_score", "dim1_score", "dim2_score", "dim3_score", "dim4_score")
    dominio     <- if (var_plot %in% vars_escore) c(0, 100) else range(valores, na.rm = TRUE)
    
    paleta_cores <- colorNumeric(
      palette  = "magma",
      domain   = dominio,
      reverse  = TRUE,
      na.color = "#d9d9d9"
    )
    
    valores_formatados <- ifelse(
      is.na(valores),
      "N/A",
      format(round(valores, 2), big.mark = sep_milhar, decimal.mark = sep_decimal, nsmall = 2, trim = TRUE)
    )
    
    formatacao_legenda <- function(type, cuts, p) {
      format(round(cuts, 2), big.mark = sep_milhar, decimal.mark = sep_decimal, nsmall = 2, scientific = FALSE, trim = TRUE)
    }
    
    pop_fmt <- format(
      round(as.numeric(dados_sf$populacao), 0),
      big.mark = sep_milhar, decimal.mark = sep_decimal, trim = TRUE
    )
    
    if (nivel == "bairro") {
      tooltip_texto <- sprintf(
        "<strong>%s:</strong> %s<br/><strong>%s:</strong> %s<br/><strong>%s:</strong> %s",
        t_txt("col_bairro", lang), dados_sf$name_neighborhood,
        t_txt("col_pop", lang),    pop_fmt,
        nome_exibicao,             valores_formatados
      ) %>% lapply(htmltools::HTML)
    } else {
      tooltip_texto <- sprintf(
        "<strong>%s:</strong> %s<br/><strong>%s:</strong> %s<br/><strong>%s:</strong> %s",
        t_txt("col_setor", lang),  dados_sf$code_tract,
        t_txt("col_bairro", lang), dados_sf$name_neighborhood,
        nome_exibicao,             valores_formatados
      ) %>% lapply(htmltools::HTML)
    }
    
    leaflet(dados_sf, options = leafletOptions(minZoom = 10, maxZoom = 18)) %>%
      addTiles(options = tileOptions(opacity = 0.75)) %>%
      addPolygons(
        fillColor   = paleta_cores(valores),
        weight      = if (nivel == "bairro") 1.4 else 0.4,
        opacity     = 1,
        color       = "white",
        dashArray   = if (nivel == "bairro") "" else "3",
        fillOpacity = 0.85,
        highlightOptions = highlightOptions(
          weight       = 2.5,
          color        = "#333",
          dashArray    = "",
          fillOpacity  = 1,
          bringToFront = TRUE
        ),
        label = tooltip_texto,
        labelOptions = labelOptions(
          style     = list("font-weight" = "normal", padding = "3px 8px"),
          textsize  = "13px",
          direction = "auto"
        )
      ) %>%
      addLegend(
        pal       = paleta_cores,
        values    = dominio,
        opacity   = 0.9,
        title     = nome_exibicao,
        position  = "bottomright",
        labFormat = formatacao_legenda
      )
  })
  
  # ----------------------------------------------------------------------------
  # Tabela Interativa (sincronizada com o nível espacial selecionado)
  # ----------------------------------------------------------------------------
  output$tabela_dados <- renderDT({
    req(input$variavel_selecionada, input$nivel_espacial)
    var_plot <- input$variavel_selecionada
    lang     <- input$idioma
    nivel    <- input$nivel_espacial
    
    dados_sf <- if (nivel == "bairro") base_bairros else base_tcc
    
    validate(
      need(var_plot %in% names(dados_sf), "")
    )
    
    nome_exibicao  <- t_txt(var_plot, lang)
    nome_setor     <- t_txt("col_setor", lang)
    nome_bairro    <- t_txt("col_bairro", lang)
    nome_regiao_op <- t_txt("col_regiao_op", lang)
    nome_pop       <- t_txt("col_pop", lang)
    
    sep_milhar  <- ifelse(lang == "pt", ".", ",")
    sep_decimal <- ifelse(lang == "pt", ",", ".")
    
    df_tab <- dados_sf %>%
      st_drop_geometry() %>%
      mutate(
        populacao = as.numeric(populacao),
        across(all_of(var_plot), as.numeric)
      ) %>%
      arrange(desc(.data[[var_plot]]))
    
    if (nivel == "bairro") {
      df_tab <- df_tab %>%
        select(name_neighborhood, populacao, all_of(var_plot)) %>%
        rename(
          !!nome_bairro   := name_neighborhood,
          !!nome_pop      := populacao,
          !!nome_exibicao := all_of(var_plot)
        )
    } else {
      df_tab <- df_tab %>%
        select(code_tract, name_neighborhood, any_of("regiao_op"), populacao, all_of(var_plot))
      
      if ("regiao_op" %in% names(df_tab)) {
        df_tab <- df_tab %>%
          rename(!!nome_regiao_op := regiao_op)
      }
      
      df_tab <- df_tab %>%
        rename(
          !!nome_setor    := code_tract,
          !!nome_bairro   := name_neighborhood,
          !!nome_pop      := populacao,
          !!nome_exibicao := all_of(var_plot)
        )
    }
    
    df_tab %>%
      datatable(
        options  = list(pageLength = 5, scrollX = TRUE, dom = "ftp"),
        rownames = FALSE
      ) %>%
      formatRound(columns = nome_exibicao, digits = 2, mark = sep_milhar, dec.mark = sep_decimal) %>%
      formatRound(columns = nome_pop,      digits = 0, mark = sep_milhar, dec.mark = sep_decimal)
  })
}