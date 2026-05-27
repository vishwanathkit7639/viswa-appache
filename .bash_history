apt update -y
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl.sha256"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
kubectl version --client
# for ARM systems, set ARCH to: `arm64`, `armv6` or `armv7`
ARCH=amd64
PLATFORM=$(uname -s)_$ARCH
curl -sLO "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_$PLATFORM.tar.gz"
# (Optional) Verify checksum
curl -sL "https://github.com/eksctl-io/eksctl/releases/latest/download/eksctl_checksums.txt" | grep $PLATFORM | sha256sum --check
tar -xzf eksctl_$PLATFORM.tar.gz -C /tmp && rm eksctl_$PLATFORM.tar.gz
sudo install -m 0755 /tmp/eksctl /usr/local/bin && rm /tmp/eksctl
apt install unzip
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
eksctl create cluster --name vishwacluster --region ap-northeast-1 --nodegroup-name workers --node-type t3.small --nodes 2 --nodes-min 1 --nodes-max 3 --managed
aws configure
eksctl create cluster --name vishwacluster --region ap-northeast-1 --nodegroup-name workers --node-type t3.small --nodes 2 --nodes-min 1 --nodes-max 3 --managed
kubectl create namespace backend
kubectl get ns
vi backend-deployment.yaml
kubectl apply -f backend-deployment.yaml
kubectl get pods
kubectl get pods -n backend
kubectl get nodes
vi backend-service.yaml
kubectl apply -f backend-service.yaml
kubectl get svc -n backend
kubectl run client --image=busybox -n frontend -it -- /bin/sh
kubectl get endpoints
kubectl get endpoints -n backend
kubectl describe svc backend-service
kubectl describe svc backend-service -n backend
kubectl get pods -n backend --show-labels
vi backend-service.yaml
kubectl apply -f backend-service.yaml
kubectl get endpoints -n backend
kubectl run client --image=busybox -n frontend -it -- /bin/sh
wget -qO- backend-service.backend.svc.cluster.local
kubectl run client --image=busybox -n frontend -it -- /bin/sh
kubectl get pods -n frontend
kubectl exec -it client -n frontend -- /bin/sh
kubectl get nodes
kubectl get pods
kubectl get ns
kubectl get pods -n backend
kubectl get pods -n frontend
kubectl get pods -n backend -o wide
kubectl get pods -n backend --show-labels
vi backend-service.yaml
kubectl apply -f backend-service.yaml
vi backend-deployment.yaml
kubectl apply -f backend-deployment.yaml
kubectl get pods -n backend -o wide
kubectl get svc -n backend
vi backend-service.yaml
kubectl apply -f backend-service.yaml
vi backend-service.yaml
kubectl apply -f backend-service.yaml
kubectl get pods -n backend -o wide
kubectl get svc -n backend
kubectl get pods -n backend -o wide
kubectl get svc -n backend
vi backend-deployment.yaml
kubectl apply -f backend-deployment.yaml
vi backend-service.yaml
kubectl apply -f backend-service.yaml
kubectl get svc -n backend
vi backend-deployment.yaml
kubectl apply -f backend-deployment.yaml
vi backend-deployment.yaml
kubectl apply -f backend-deployment.yaml
vi backend-deployment.yaml
kubectl apply -f backend-deployment.yaml
vi backend-service.yaml
kubectl apply -f backend-service.yaml
vi backend-deployment.yaml
kubectl apply -f backend-deployment.yaml
vi backend-service.yaml
kubectl apply -f backend-service.yaml
kubectl get svc -n backend
sudo apt update
sudo apt install fontconfig openjdk-21-jre
java -version
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc   https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]"   https://pkg.jenkins.io/debian-stable binary/ | sudo tee   /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update
sudo apt install jenkins
apt install docker.io -y
kubectl get nodes
docker --version
java -version
jenkins --version
usermod -aG docker jenkins
systemctl restart jenkins
su - jenkins
docker ps
kubectl get nodes
cat /var/lib/jenkins/secrets/initialAdminPassword
