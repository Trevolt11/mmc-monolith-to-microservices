#!/bin/bash
#
if [ $# -ne 6 ];then

    echo "Usage: ./create-pull-secret.sh <k8s-namespace> <k8s-secret-name> <registry-name> <username> <password> <email>";
    exit -1;
fi

K8S_NAMESPACE=$1
K8S_SECRET_NAME=$2
REGISTRY_SERVER_NAME=$3
REGISTRY_USERNAME=$4
REGISTRY_PASSWORD=$5
REGISTRY_EMAIL=$6

kubectl create secret docker-registry ${K8S_SECRET_NAME} --namespace=${K8S_NAMESPACE} \
	 --docker-server=https://${REGISTRY_SERVER_NAME} \
	 --docker-username=${REGISTRY_USERNAME} \
	 --docker-password=${REGISTRY_PASSWORD} \
	 --docker-email=${REGISTRY_EMAIL}


echo "Include the following block to the yaml file:"

echo "    ..."
echo "    spec:"
echo "      imagePullSecrets:"
echo "      - name: ${K8S_SECRET_NAME}"
echo "      containers:"
echo "      - name: ..."



