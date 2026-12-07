library(dplyr)
library(readr)
library(igraph)
library(tidygraph)
library(ggraph)
library(visNetwork)

# Chesapeake Bay food web data.
# `group.type` codes the trophic category of each node (1-5); `stock` is the biomass.
nodes <- read_csv("dataraw/Ches_Bay_nodes.csv", show_col_types = FALSE) |>
  mutate(
    group.type = factor(group.type,
                        levels = 1:5,
                        labels = c("Primary Producers & Detritus", "Primary Consumers",
                                   "Secondary Consumers", "Tertiary Consumers", "Apex Predator"))
  )

edges <- read_csv("dataraw/Ches_Bay_edges.csv", show_col_types = FALSE) |>
  distinct(from, to, .keep_all = TRUE)

fw_graph <- tbl_graph(nodes = nodes, edges = edges, directed = TRUE)

# 1-1
fw_graph |> activate(nodes) |> as_tibble() |> arrange(desc(stock))

# 2
row_layout <- fw_graph |>
  activate(nodes) |>
  as_tibble() |>
  mutate(y = as.integer(group.type)) |>  # row number = the numeric code behind group.type
  group_by(y) |>
  mutate(x = row_number() - (n() + 1) / 2) |>  # spread nodes within a row around x = 0
  ungroup() |>
  transmute(x, y)

# 3
ggraph(fw_graph, layout = "manual", x = row_layout$x, y = row_layout$y) + 
  geom_node_point(aes(color = group.type, size = log10(stock + 10))) +
  ggraph::geom_edge_diagonal(color = "gray30", alpha = 0.5,
                             arrow = arrow(length = unit(2, "mm"))) + 
  geom_node_text(aes(label = group), repel = TRUE, size = 3) + 
  theme_void()
  

# 4
ggraph(fw_graph, layout = "fr") +
  geom_node_point(aes(color = group.type, size = log10(stock + 10))) +
  ggraph::geom_edge_diagonal(color = "gray30", alpha = 0.5,
                             end_cap = circle(2, "mm"), #arrows 2mm apart
                             arrow = arrow(length = unit(2, "mm"))) + 
  geom_node_text(aes(label = group), repel = TRUE, size = 3) +
  theme_void()


# 5
vis_nodes <- fw_graph |>
  as_tibble() |>
  mutate(
    label = group,
    level = as.integer(group.type),
    group = group.type,
    value = log10(stock + 10),
    title = paste0("<b>", label, "</b><br>Group: ", group, "<br>Stock: ", stock)
  )

visNetwork(vis_nodes, edges) |>
  visEdges(arrows = "to", color = list(opacity = 0.3)) |>
  visOptions(highlightNearest = FALSE, nodesIdSelection = TRUE) |>
  visGroups(groupname = "Primary Producers & Detritus", color = "green4") |>
  visGroups(groupname = "Primary Consumers", color = "cornflowerblue") |>
  visGroups(groupname = "Secondary Consumers", color = "tomato") |>
  visGroups(groupname = "Tertiary Consumers", color = "maroon4") |>
  visGroups(groupname = "Apex Predator", color = "pink") |>
  visLegend() |>
  visHierarchicalLayout(direction = "DU")


# 2-1
fw_stats <- fw_graph |>
  activate(nodes) |>
  mutate(
    in_degree     = centrality_degree(mode = "in"),
    out_degree    = centrality_degree(mode = "out"),
    total_degree  = centrality_degree(mode = "all"),
    betweenness   = centrality_betweenness(directed = TRUE, normalized = TRUE),
    closeness_in  = centrality_closeness(mode = "in"),
    closeness_out = centrality_closeness(mode = "out"),
    eigen         = centrality_eigen(directed = TRUE, scale = TRUE)
  ) |>
  as_tibble()

# 2
G = as.igraph(fw_graph)

# order
vcount(G)

# size 
ecount(G)

# density
igraph::edge_density((G))






# 3
fw_stats |> slice_max(in_degree, n = 5)

fw_stats |> slice_max(betweenes, n = 5)

