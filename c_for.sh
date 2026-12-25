# Comprimir cada .log en /var/log
for archivo in /var/log/*.log; do
    gzip -k "$archivo"
done

# Rango numérico
for i in {1..5}; do
    echo "Iteración $i"
done   
