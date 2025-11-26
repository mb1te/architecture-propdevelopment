#!/bin/bash

set -e

CERTS_DIR="./certs"
mkdir -p $CERTS_DIR

create_user() {
    local USERNAME=$1
    local GROUP=$2
    
    openssl genrsa -out $CERTS_DIR/$USERNAME.key 2048
        openssl req -new -key $CERTS_DIR/$USERNAME.key \
        -out $CERTS_DIR/$USERNAME.csr \
        -subj "/CN=$USERNAME/O=$GROUP"
    
    cat <<EOF | kubectl apply -f -
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: $USERNAME
spec:
  request: $(cat $CERTS_DIR/$USERNAME.csr | base64 | tr -d '\n')
  signerName: kubernetes.io/kube-apiserver-client
  usages:
  - client auth
EOF
    
    kubectl certificate approve $USERNAME
    kubectl get csr $USERNAME -o jsonpath='{.status.certificate}' | base64 -d > $CERTS_DIR/$USERNAME.crt
}

create_user "security-officer" "security"
create_user "devops-sales" "devops"
create_user "developer-sales" "developers"
