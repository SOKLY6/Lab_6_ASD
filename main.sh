
if [[ $# -ne 2 ]]; then
	echo "Количество аргументов должно быть 2"
	exit 1
fi

file=$1
dir=$2

if [[ ! -f "$file" ]]; then
	echo "Первым аргументом должен быть файл"
	exit 1
fi

if [[ ! -d "$dir" ]]; then
	echo "Второй аргумент должен быть директорией"
	exit 1
fi

inode=$(stat -c '%i' "$file")

find "$dir" -inum "$inode" -not -samefile "$file" -print -delete

exit 0
