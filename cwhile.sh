while IFS= read -r linea || [[ -n "$linea" ]]; do
  echo "Línea: $linea"
done < disk_usage_report.txt
