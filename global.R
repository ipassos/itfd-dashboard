# ==============================================================================
# DASHBOARD INTERATIVO: Índice Territorial de Fricção Digital (ITFD)
# ARQUIVO: global.R (pacotes, dados e configurações globais)
# ==============================================================================

library(shiny)
library(sf)
library(dplyr)
library(bslib)
library(leaflet)
library(DT)
library(readr)
library(htmltools)
library(viridisLite)

# ------------------------------------------------------------------------------
# CARREGAMENTO DOS DADOS, LIMITES E DICIONÁRIO
# ------------------------------------------------------------------------------
ler_camada_wgs84 <- function(caminho) {
  obj <- readRDS(caminho)
  if (is.na(st_crs(obj)) || st_crs(obj)$epsg != 4326) {
    obj <- st_transform(obj, 4326)
  }
  obj
}

base_tcc     <- ler_camada_wgs84("data/base_tcc_itfd.rds")
base_bairros <- ler_camada_wgs84("data/base_bairros_itfd.rds")

# Extrai as 4 pontas geográficas de Porto Alegre (opcional para setMaxBounds)
bbox <- st_bbox(base_tcc)

# Lê o dicionário unificado (UTF-8, separado por ponto e vírgula)
dicionario <- read_csv2("translation/dicionario_app.csv", show_col_types = FALSE)

# Busca rótulos de interface e nomes de variáveis sem colidir com 'explicacao'
t_txt <- function(chave_busca, idioma) {
  res <- dicionario[[idioma]][dicionario$chave == chave_busca & dicionario$tipo != "explicacao"]
  if (length(res) == 0 || is.na(res[1])) return(chave_busca)
  res[1]
}