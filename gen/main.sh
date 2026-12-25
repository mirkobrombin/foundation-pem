#!/bin/sh
# Makes the files of the tests with OpenSSL.
set -e
cd "$(dirname "$0")/../testdata"
openssl genpkey -algorithm ed25519 -out key.pem
openssl pkey -in key.pem -outform der -out key.der
openssl req -new -x509 -key key.pem -subj /CN=test -days 3650 -text -out chain.pem
openssl genrsa -traditional -aes128 -passout pass:x -out old.pem 1024
openssl rsa -in old.pem -passin pass:x -pubout -out public.pem
openssl rsa -in old.pem -passin pass:x -pubout -outform der -out public.der
cat public.pem >> chain.pem
printf '\r\nmore text\r\n' >> chain.pem
