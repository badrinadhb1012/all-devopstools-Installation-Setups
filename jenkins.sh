#Installation of Jenkins Latest updated on 12/08/26
yum install java-21-amazon-corretto -y
sudo wget -O /etc/yum.repos.d/jenkins.repo     https://pkg.jenkins.io/rpm-stable/jenkins.repo
yum install jenkins -y
systemctl start jenkins
systemctl enable jenkins
#systemctl status jenkins

.........................................................................................................................................................
#After Installation , we get the jenkins dashabord , in that  leftside BUILD EXECUTOR STATUS gets failed in that time we need to increase the tmp size
# normally the tmp size is below 500M , now by using the command we need change to 4gb
#commands to change
#df -h --> 
#sudo rm -rf /tmp/* 
#sudo mount -o remount,size=4G /tmp 
#After by using df -h command it get tmps value is 4gb.
#Now restart the jenkins -->
#systemctl restart jenkins 
#check the jenkins --> 
#systemctl status jenkins 
............................................................................................................................................................
#what if we need to change the jenkins portnumber
#Jenkins Process:
#/usr/lib/systemd/system/
#ll
#in that Jenkins.servie fie is their by use vim in that
#line no:72 
#environment='JENKINS_PORT' = 8080 WE can change here.
#after change
#sudo systemctl daemon-reload
#systemctl restart Jenkins
#make sure that port number it will be add security group , ignore if security group have all traffic permissions. and access dashboard.
............................................................................................................................................................
