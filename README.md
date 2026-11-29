Net2008-PA3 Log to Web pipeline: Takes access logs, summarize it in a container and display the result in a page. 

Requirement:
Docker, Terraform, Ansible with community.docker, Python 3

How to run:
1. Insert log into data/access.log
2. Run "./run.sh" and wait until "OK total_requests"
3. Open http://localhost:8800
4. Run "./run.sh destroy" to clean up
