# Базовое задание

# Создать папку folder1. Создать внутри этой папки папку folder2. В папке folder2 создать файл 1.txt и файл 2.txt. Удалить папку folder2.

mkdir -p folder1/folder2 &&
test -d folder1/folder2 &&
cd folder1/folder2 &&
pwd &&
touch 1.txt 2.txt &&
test -f 1.txt && 
echo "1.txt PASS" &&
test -f 2.txt &&
echo "2.txt PASS" &&
cd .. && 
ls -R &&
rm -r folder2 &&
test ! -e folder2 && 
echo "delete folder PASS"

# Создать файл в главной корневой папке с названием hello1.txt
touch hello1.txt

# Добавить туда текст Hello I am from USA.
echo "Hello I am from USA." >> hello1.txt

# Затем через команду nano добавить еще текст в этот же файл I love USA
nano hello1.txt

# Затем через команду echo добавить еще одну фразу I love ESTONIA (не затирая предыдущие фразы)
echo "I love ESTONIA" >> hello1.txt

# Скопировать данный файл в папку folder1
cp hello1.txt folder1


# Задания #2

# Условие: Ты в терминале. Выведи полный путь где ты сейчас, покажи все файлы включая скрытые с правами, и сколько места занимает текущая папка.

pwd && ls -a -l && du -s

# Условие: Создай в /tmp структуру labs/task2/a/b/c. Создай внутри c пустой файл test.txt. Потом вернись в предыдущую папку одной командой

cd /tmp &&
mkdir -p labs/task2/a/b/c &&
cd labs/task2/a/b/c &&
touch test.txt && 
cd -


# Условие: Скопируй папку /tmp/labs/task2 в /tmp/labs/task2_backup целиком. Удали оригинал /tmp/labs/task2.

test ! -e /tmp/labs/task2_backup &&
cp -R /tmp/labs/task2 /tmp/labs/task2_backup &&
diff -r /tmp/labs/task2 /tmp/labs/task2_backup &&
rm -r /tmp/labs/task2 

# Условие: В файле /var/log/auth.log посмотри последние 50 строк и включи слежение в реальном времени. Вторым способом выведи первые 20 строк.

tail -f -n 50 /var/log/system.log
head -n 20 /var/log/system.log

# Условие: Найди все файлы с расширением .log во всей системе, но скрой ошибки "Permission denied".

find / -type f  -name "*.log" 2>/dev/null

# Условие: Найди во всех файлах в /var/log/ строки со словами "Failed password" без учета регистра, покажи номер строки и имя файла.

grep -rinH "Failed password" /var/log/

# Условие: В файле /etc/passwd найди все строки где есть IP-адрес. Выведи только их.

grep -E '([0-9]{1,3}\.){3}[0-9]{1,3}' /etc/passwd

# Условие: Из /var/log/auth.log вытащи все IP с неудачных попыток входа "Failed password", посчитай сколько раз каждый IP пытался войти и выведи топ-10 самых частых.

set -o pipefail && grep -i "Failed password" /var/log/auth.log | grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' | sort | uniq -c | sort -nr | head -n 10

# Условие: Есть файл script.sh. Сделай его исполняемым только для владельца. Потом смени ему права на 644. Покажи права до и после.

chmod u+x,go-x script.sh
ls -l script.sh >> -rwxr--r--@ 1 vlad  wheel  0 Dec 21 16:17 script.sh

chmod 644 script.sh
ls -l script.sh  >> -rw-r--r--@ 1 vlad  wheel  0 Dec 21 16:17 script.sh

# Условие: Выведи свой ID, группы, кто ты, кто еще залогинен в системе и последние 10 логинов в систему.

id && groups && whoami && who && w && last -n 10

# Условие: Найди все процессы с именем apache или nginx. Заверши процесс с PID 1234. Найди процесс который слушает порт 4444.

pgrep -il "apache|nginx|httpd|zsh"
kill -15 1234
lsof -nP -iTCP:4444 -sTCP:LISTEN

# Условие: Покажи все IP адреса машины, все слушающие порты с процессами, пропингуй 8.8.8.8 3 раза и скачай заголовки сайта https://example.com.

ifconfig
sudo lsof -nP -iTCP -iUDP -sTCP:LISTEN
ping -c 3 8.8.8.8
curl -I https://example.com

# Условие: В папке /tmp/logs/ лежит 100 файлов. Нужно в одну команду найти во всех файлах строки с "error", посчитать сколько всего таких строк, и сохранить результат в /tmp/error_count.txt.

grep -ir "error" /tmp/logs/ | wc -l > /tmp/error_count.txt

# Условие: Есть подозрительный бинарь /tmp/malware.bin. Вытащи из него все читаемые строки и найди среди них URL, IP и слова "password", "key".

strings -a /tmp/malware.bin | grep -iE "password|key|https?://|([0-9]{1,3}\.){3}[0-9]{1,3}"

# Условие: На сервере кто-то запустил майнер. Твоя задача:
# Найти процесс который грузит CPU больше всех
# Узнать кто его запустил и откуда запущен бинарь
# Узнать какой порт он слушает
# Запустить listener на 4444 чтобы проверить если он стучится обратно

process=$(ps -axo pid,ppid,user,%cpu,command | tail -n +2 | sort -nr -k 4,4 | head -n 1)
pid=$(echo "$process" | awk '{print $1}')
binary=$(ps -p "$pid" -o comm=)
echo "Process: $process" 
echo "Pid: $pid"
echo "Binary: $binary"
echo "Listening TCP ports:"
sudo lsof -p "$pid" -iTCP -sTCP:LISTEN -nPa
echo "All network sockets:"
sudo lsof -p "$pid" -i -nPa
nc -lvn 127.0.0.1 4444

# Задания #3

# Сделать скрипт. 
# Пользователь с клавиатуры вводит свое имя (например, Джон)
# Ему в ответ приходит сообщение - Привет, Джон!

#!/bin/bash
read -rp "Введите имя:" name
echo "Привет, $name!"

# Сделать функцию, которая выводит сообщение - Hello - my name is Function

sayhello () {
    echo "Hello - my name is Function"
}
sayhello

# Сделать функцию. 
# Пользователь с клавиатуры вводит свое имя (например, Джон)
# Ему в ответ приходит сообщение - Привет, Джон!

helloJohn () {
    read -rp "Введите имя:" name
    echo "Привет, $name!"
}
helloJohn

# Сделать функция которая принимает один параметр (имя)
# Печатает - Привет (имя)
# Запустить функцию

hello_name () {
    echo "Привет, $1"
}
hello_name "John"

# Сделать функция которая принимает два параметра (2 числа)
# Печатает - Сумму этих двух чисел

calculate () {
    echo $(($1 + $2))
}
calculate 2 3

# Сделать функция которая принимает три параметра (3 числа)
# Печатает - Среднее число

middle_number () {
    if  (($1 >= $2 && $1 <= $3)) || (($1 <= $2 && $1 >= $3)); then
        echo $1
    elif (($2 >= $1 && $2 <= $3)) || (($2 <= $1 && $2 >= $3)); then
        echo $2
    else
        echo $3
    fi
}

middle_number 1 2 3	
middle_number 3 2 1	
middle_number 2 3 1	
middle_number 3 1 2	
middle_number 1 3 2	
middle_number 2 1 3	
middle_number 5 5 3	
middle_number 5 5 5	
middle_number -5 0 -3

# Есть переменная с именем Alice
# Сделать проверку - если имя Alice - печатаем - Привет (имя переменной)
# Если не Alice - печатаем - Вы ктто?

name="Alice"

if [[ "$name" == "Alice" ]]; then
    echo "Привет $name"
else
    echo "Вы кто?"
fi

# Сделать цикл от 1 до 5 и распечатать каждое число(for loop)

for i in {1..5}; do
    echo "$i"
done

# Сделать цикло от 4 до 12 и распечатать каждое число (for loop)

for i in {4..12}; do
    echo "$i"
done

# Сделать цикл и распечатать слово Hello 5 раз (for loop)

for i in {1..5}; do
    echo "Hello"
done

# Сделать функцию которая печатает текущее время

showtime () {
    date +"%H:%M:%S"
}
showtime

# Сделать цикл for от 1 до 10 и добавить проверку-  если число = 5 - то делаем прерывание

for i in {1..10}; do
    echo "$i"
    if (($i==5)); then
        break
    fi
done

# Сделать цикл for от 1 до 10 и добавить проверку-  если число = 5 - то пропускаем его и идем дальше 

for i in {1..10}; do
    if (($i==5)); then
        continue
    fi
    echo "$i"
done

# Через цикл While посчитать сумму чисел от 1 до 5

i=1
sum=0
while ((i<=5)); do
    ((sum+=i)) 
    ((i++))
done
echo "$sum"

# Сделать 2 переменные - 1) hello 2) world
# Сделать проверку - если строки равны - выводим - СТРОКИ РАВНЫ
# Иначе- СТРОКИ НЕ РАВНЫ

string1="hello"
string2="world"
if [[ $string1 == $string2 ]]; then
    echo "СТРОКИ РАВНЫ"
else
    echo "СТРОКИ НЕ РАВНЫ"
fi

# Сделать 2 переменные
# a=2 b=4
# Если они равны - выводит - ЧИСЛА РАВНЫ
# Иначе - ЧИСЛА НЕ РАВНЫ

num1=2
num2=4
if (($num1 == $num2)); then
    echo "ЧИСЛА РАВНЫ"
else
    echo "ЧИСЛА НЕ РАВНЫ"
fi

# Сделать цикл for от 1 до 20
# Вывести все нечетные числа

for i in {1..20}; do
    if (($i%2 != 0)); then
        echo "$i"
    fi
done

# Сделать цикл for от 1 до 20рВывести все четные числа	

for i in {1..20}; do
    if (($i%2 == 0)); then
        echo "$i"
    fi
done

# Сделать цикл for от 1 до 20
# Посчитать сумму всех нечетных чисел

sum=0
for i in {1..20}; do
    if (($i%2 != 0)); then
        ((sum+=$i))
    fi
done
echo "$sum"

# Дано 3 числа
# a=2 b=4 c=12
# Найти максимальное число

max_number () {
    if  (($1 >= $2 && $1 >= $3)); then
        echo $1
    elif (($2 >= $1 && $2 >= $3)); then
        echo $2
    else
        echo $3
    fi
}

max_number 2 4 12	

# Сделать цикл от 1 до 10 и подсчитать сумму чисел

sum=0
for i in {1..10}; do
    ((sum+=i))
done
echo "$sum"

# Сделать функция, которая имеет 2 параметра - Start End
# Посчитать сумму чисел от 1 до 10, вызывая функцию и передавая параметры Start End
# Пример f 1 5

sum_of_range() {
    sum=0;
    for (( i=$1; i<=$2; i++ )); do 
        ((sum += i))
    done
    echo "$sum"
}
sum_of_range 1 10


# Есть директория (в ней лежат какие-то файлы)
# Инициализировать директорию в переменную
# Сделать скрипт который считает сколько файлов в папке
# Сделать все нужные проверки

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

# Есть директория (в ней лежат какие-то файлы)
# Инициализировать директорию в переменную
# Сделать скрипт который считает сколько файлов в папке с рвсширением .sh
# Сделать все нужные проверки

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
if ! count=$(find "$directory"  -maxdepth 1 -name "*.sh" -type f | wc -l); then
    echo "Ошибка выполнения" >&2
    exit 1
fi
echo "$count"