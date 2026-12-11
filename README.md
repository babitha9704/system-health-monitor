# System Health Monitor

A Bash script that monitors CPU, memory, and disk usage plus uptime on a Linux
server, flags a WARNING when usage crosses a threshold, and logs every check.
Scheduled with cron to run every 5 minutes.

## Features
- Monitors CPU, memory, disk usage and system uptime
- Configurable thresholds (default 80%)
- Timestamped logging to "logs/health.log"
- Automatic scheduling with cron
- Tested on Ubuntu (VirtualBox)

## Requirements
- Linux (tested on Ubuntu), Bash, cron

## Usage
git clone https://github.com/YOUR_USERNAME/system-health-monitor.git
cd system-health-monitor
chmod +x health_monitor.sh
./health_monitor.sh

## Schedule with cron
crontab -e
*/5 * * * * /full/path/to/health_monitor.sh

## Sample output
See "sample_output.txt" and the "screenshots/" folder.

## How it works
- "top", "free", and "df" provide raw CPU, memory, and disk data
- "awk" extracts the percentages
- "if" conditions compare them with thresholds
- Results are appended to a log file with a timestamp

## Future improvements
- Email and Slack alerts
- Log rotation
- Docker container
- Prometheus and Grafana dashboards	
