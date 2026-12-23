Commands Executed

nc -4 -zv -w 5 guvi.com 9000
nc -4 -zv -w 5 guvi.com 443
curl -4 -v --connect-timeout 5 --max-time 15 http://guvi.com:9000
sudo ss -lntp | grep ':9000'
sudo systemctl status firewalld

TCP port 9000 on guvi.com is not reachable from the AWS EC2 instance, whereas TCP port 443 is accessible. 
