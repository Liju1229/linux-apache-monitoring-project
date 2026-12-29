# Linux Web Server Deployment and Monitoring

## Project Overview
This project demonstrates Apache web server deployment
and automated monitoring using Bash and Cron.
## Technologies Used
- Rocky Linux
- Apache HTTP Server
- Bash Scripting
- Cron Scheduler
- Git and GitHub

## Project Features
- Apache web server deployment
- Custom HTML webpage
- Automated health monitoring
- HTTP status code checking using curl
- Timestamped monitoring logs
- Application downtime detection
- Application recovery testing

## Project Files
- index.html: Web application
- health_check.sh: Monitoring script
- .gitignore: Excludes log files

## Testing
The monitoring script was tested successfully.

1. Apache running: Application is Running
2. Apache stopped: Alert: Application is down
3. Apache restarted: Application is Running

## Future Improvements
- Email alert notifications
- Monitoring dashboard
- Log rotation
- Improved error handling

## Learning Outcomes
Gained hands-on experience with Linux administration,
Apache deployment, Bash scripting, Cron automation,
SSH connectivity, and application troubleshooting.


## Docker Containerization

The Apache web application is containerized using Docker.

### Docker Configuration
- Base image: httpd:2.4
- Application image: apache-monitoring-app:1.0
- Container name: apache-monitoring
- Host port: 8080
- Container port: 80
- Restart policy: unless-stopped

### Deployment Commands

Load the Docker image:

    sudo docker load -i apache-monitoring-app.tar.gz

Run the container:

    sudo docker run -d --name apache-monitoring -p 8080:80 --restart unless-stopped apache-monitoring-app:1.0

Verify deployment:

    sudo docker ps
    curl -I http://localhost:8080

Expected HTTP response: 200 OK.

## GitHub Actions Automation

Two GitHub Actions workflows are configured:

1. Bash Script CI
   - Validates Bash script syntax.
   - Installs Apache on the GitHub runner.
   - Deploys the HTML application.
   - Runs automated functional health testing.

2. Docker Build
   - Builds the Apache Docker image.
   - Saves the image as a compressed archive.
   - Uploads the image as a downloadable workflow artifact.

## Automated Docker Monitoring

The docker_monitor.sh script:
- Checks whether the Docker container is running.
- Verifies HTTP 200 from the application.
- Records health status in docker_monitor.log.
- Returns exit code 0 for success and 1 for failure.

A root cron job runs the monitoring script every five minutes.

Cron configuration:

    */5 * * * * root /home/student/devops-project/docker_monitor.sh

## Incident Simulation and Recovery

A controlled Docker container outage was simulated.

Testing procedure:

1. Stopped the Apache Docker container.
2. Executed docker_monitor.sh.
3. Confirmed an unhealthy alert and exit code 1.
4. Restarted the container.
5. Confirmed healthy status and exit code 0.

This demonstrates application monitoring, incident detection,
troubleshooting, and service recovery.

## Additional Skills Demonstrated

- Docker image creation and container deployment
- GitHub Actions CI automation
- Container health monitoring
- Cron scheduling
- Linux system administration
- Bash scripting
- Incident detection and recovery
- Git version control

