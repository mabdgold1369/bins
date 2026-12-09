library(duckdb)
library(DBI)

con <- dbConnect(duckdb(), dbdir = "bins.duckdb", read_only = TRUE)
df <- dbGetQuery(con, "SELECT * FROM bin_report")

print(df)

dbDisconnect(con, shutdown = TRUE)
