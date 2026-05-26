# Linux System Health Monitoring Project

## Overview

A Bash-based Linux monitoring and automation project.

This project monitors:
- RAM usage
- Disk usage
- System uptime
- CPU intensive processes
- Memory intensive processes

Logs are automatically generated and rotated using cron jobs.

---

## Project Structure

linux-monitor-project/
├── logs/
├── reports/
├── scripts/
│   ├── monitor.sh
│   └── cleanup.sh
├── setup.sh
├── README.md

---

## Setup Instructions

Clone the repository:

```bash
git clone https://github.com/Rohith2806/linux-monitor-project.git
```

Go inside project:

```bash
cd linux-monitor-project
```

Give execute permission:

```bash
chmod +x setup.sh
```

Run setup script:

```bash
./setup.sh
```

---

## What setup.sh does

The setup script automatically:

- Creates required folders
- Gives execute permissions
- Configures cron jobs
- Prepares logging system

---

## Manual Script Run

```bash
./scripts/monitor.sh
```

---

## Logs Location

Logs are stored inside:

logs/system_health.log

---

## Technologies Used

- Linux
- Bash scripting
- Cron jobs
- Git & GitHub
