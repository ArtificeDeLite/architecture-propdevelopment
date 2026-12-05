# pod-reader
kubectl create role pod-reader --verb=get,list,watch --resource=pods --namespace=propdevelopment

# secret-reader
kubectl create role secret-reader --verb=get,list,watch --resource=secrets --namespace=propdevelopment

# cluster-maintainer
kubectl create clusterrole cluster-maintainer --verb=create,delete,list --resource=pods