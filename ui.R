# ==============================================================================
# DASHBOARD INTERATIVO: Índice Territorial de Fricção Digital (ITFD)
# ARQUIVO: ui.R (interface rstática e vabeçalho)
# ==============================================================================

fluidPage(
  theme = bs_theme(
    version = 5, bootswatch = "lux", primary = "#722F37",
    base_font = font_google("Lora"), heading_font = font_google("Lora")
  ),
  tags$head(
    tags$style(HTML("
      h2, h4 { color: #722F37 !important; font-weight: bold; }
      .card-header { background-color: #722F37 !important; color: white !important; }
    "))
  ),
  
  # Cabeçalho com os botões de idioma e dark mode
  fluidRow(
    column(8, h2(uiOutput("titulo_dinamico"), style = "margin-bottom: 20px; margin-top: 15px;")),
    
    column(4, style = "margin-top: 20px; display: flex; justify-content: flex-end; align-items: center; gap: 20px;", 
           
           # Botão de idioma
           radioButtons("idioma", label = NULL, 
                        choices = c("🇧🇷 PT" = "pt", "🇺🇸 EN" = "en"), 
                        inline = TRUE),
           
           # Botão de dark mode
           input_dark_mode(id = "modo_escuro", mode = "light")
    )
  ),
  
  # Puxa o front-end
  uiOutput("interface_principal")
)