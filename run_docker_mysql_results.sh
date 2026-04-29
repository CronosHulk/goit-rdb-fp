#!/usr/bin/env bash
set -euo pipefail

container="goit-rdb-fp-mysql"
mysql_cmd=(docker exec -i "$container" mysql -uroot -proot --table)

docker compose down -v --remove-orphans
docker compose up -d

until docker exec "$container" mysqladmin ping -h 127.0.0.1 -uroot -proot --silent >/dev/null 2>&1; do
    sleep 1
done

"${mysql_cmd[@]}" < docker/mysql/queries/01_normalize.sql >/dev/null
"${mysql_cmd[@]}" < docker/mysql/queries/05_create_function.sql >/dev/null

"${mysql_cmd[@]}" < docker/mysql/queries/02_count.sql > result_2_count_docker.txt
"${mysql_cmd[@]}" < docker/mysql/queries/03_rabies_analysis.sql > result_3_rabies_analysis_docker.txt
"${mysql_cmd[@]}" < docker/mysql/queries/04_year_difference_builtin.sql > result_4_year_difference_builtin_docker.txt
"${mysql_cmd[@]}" < docker/mysql/queries/06_year_difference_function.sql > result_5_year_difference_function_docker.txt

diff -u result_2_count.txt result_2_count_docker.txt
diff -u result_3_rabies_analysis.txt result_3_rabies_analysis_docker.txt
diff -u result_4_year_difference_builtin.txt result_4_year_difference_builtin_docker.txt
diff -u result_5_year_difference_function.txt result_5_year_difference_function_docker.txt

echo "Docker MySQL results match expected files."
