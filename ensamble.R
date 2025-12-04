library (data.table)
prediccion <- fread("/home/anirbasroja/buckets/b1/exp_script2/apo-001/prediccion.txt", sep = "\t")
prediccion2 <- fread("/home/anirbasroja/buckets/b1/exp_script3/apo-001/prediccion.txt", sep = "\t")
prediccion3 <- fread("/home/anirbasroja/buckets/b1/exp_script4/apo-001/prediccion.txt", sep = "\t")
prediccion4 <- fread("/home/anirbasroja/buckets/b1/exp_script6/apo-001/prediccion.txt", sep = "\t")
predicicion <- rbind (prediccion, prediccion2, prediccion3)


# Calcular el promedio de prob por numero_de_cliente
df_final <- prediccion[, .(prob = mean(prob)), by = numero_de_cliente]

# Ordenar descendentemente
df_final <- df_final[order(-prob)]

setDT(df_final)

nrow(df_final)

df_final <- df_final[1:11000]

fwrite(
  df_final[, .(numero_de_cliente)], 
  "/home/anirbasroja/buckets/b1/exp_script/apo-001/clientes_top_11000.csv",
  col.names = FALSE
)