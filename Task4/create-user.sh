# Создаем namespace propdevelopment
NAMESPACE="propdevelopment"
kubectl create namespace "$NAMESPACE" --dry-run=client -o yaml | kubectl apply -f -


# Создаем первого пользователя - developer
USER_NAME="developer"

#  Генерируем приватный ключ
openssl genrsa -out ${USER_NAME}.key 2048

# Создаем запрос на сертификат
MSYS_NO_PATHCONV=1 openssl req -new -key ${USER_NAME}.key -out ${USER_NAME}.csr -subj "/CN=${USER_NAME}/0=propdevelopment"

# Подписываем сертификат
openssl x509 -req -in ${USER_NAME}.csr \
  -CA ~/.minikube/ca.crt \
  -CAkey ~/.minikube/ca.key \
  -CAcreateserial -out ${USER_NAME}.crt -days 10

# Добавляем пользователя и контекст в kubeconfig
kubectl config set-credentials ${USER_NAME} \
  --client-certificate=$(pwd)/${USER_NAME}.crt \
  --client-key=$(pwd)/${USER_NAME}.key

kubectl config set-context ${USER_NAME}-context \
  --cluster=minikube \
  --user=${USER_NAME} \
  --namespace=propdevelopment

# Создаем второго пользователя - devops

USER_NAME_2="devops"

#  Генерируем приватный ключ
openssl genrsa -out ${USER_NAME_2}.key 2048

# Создаем запрос на сертификат
MSYS_NO_PATHCONV=1 openssl req -new -key ${USER_NAME_2}.key -out ${USER_NAME_2}.csr -subj "/CN=${USER_NAME_2}/0=propdevelopment"

# Подписываем сертификат
openssl x509 -req -in ${USER_NAME_2}.csr \
  -CA ~/.minikube/ca.crt \
  -CAkey ~/.minikube/ca.key \
  -CAcreateserial -out ${USER_NAME_2}.crt -days 10

# Добавляем пользователя и контекст в kubeconfig
kubectl config set-credentials ${USER_NAME_2} \
  --client-certificate=$(pwd)/${USER_NAME_2}.crt \
  --client-key=$(pwd)/${USER_NAME_2}.key

kubectl config set-context ${USER_NAME_2}-context \
  --cluster=minikube \
  --user=${USER_NAME_2} \
  --namespace=propdevelopment