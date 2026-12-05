kubectl create rolebinding pod-reader-binding --role=pod-reader --user=developer --namespace=propdevelopment

kubectl create rolebinding secret-reader-binding --role=secret-reader --user=devops --namespace=propdevelopment

kubectl create clusterrolebinding cluster-maintainer-binding --clusterrole=cluster-maintainer --user=devops