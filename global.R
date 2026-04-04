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

# ------------------------------------------------------------------------------
# CARREGAMENTO DOS DADOS, LIMITES E DICIONÁRIO
# ------------------------------------------------------------------------------
base_tcc <- readRDS("data/base_tcc_espacial_COMPLETA.rds") %>%
  st_transform(4326) 

base_bairros <- readRDS("data/base_bairros_itfd.rds") %>%
  st_transform(4326)

# Extrai as 4 pontas geográficas de Porto Alegre para travar o mapa (bounding box)
bbox <- st_bbox(base_tcc)

# Lê o dicionário unificado
dicionario <- read_csv2("translation/dicionario_app.csv", show_col_types = FALSE)

# Função auxiliar para buscar o texto certo dependendo do idioma selecionado
t_txt <- function(chave_busca, idioma) {
  res <- dicionario[[idioma]][dicionario$chave == chave_busca]
  if(length(res) == 0) return(chave_busca) 
  return(res[1])
}