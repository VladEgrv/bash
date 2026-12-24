directory="/var/log/"
if [[ -z "$directory" ]]; then
    echo "Передана пустая строка" >&2
    exit 1
fi
if [[ ! -e "$directory" ]]; then
    echo "Директории не существует" >&2
    exit 1
fi
if [[ ! -d "$directory" ]]; then
    echo "Передана не директория" >&2
    exit 1
fi
if [[ ! -r "$directory" ]]; then
    echo "Чтение директории недоступно" >&2
    exit 1
fi
if [[ ! -x "$directory" ]]; then
    echo "Проход в директорию запрещен" >&2
    exit 1
fi

set -o pipefail
if ! count=$(find "$directory"  -maxdepth 1 -type f | wc -l); then
    echo "Ошибка выполнения" >&2
    exit 1
fi
echo "$count"