# AI-CANARY LAB
### Linux Honeypot and AI Intrusion Simulation Laboratory

## Overview

AI-CANARY LAB is an isolated cybersecurity laboratory designed to explore how AI-driven tools interact with Linux systems, discover exposed resources, and respond to decoy environments.

The project uses a Kali Linux machine as the testing environment and an Ubuntu Server as the honeypot target.

Its purpose is to study intrusion detection, decoy files, visitor activity logging, security notifications, and the limitations of simulated and autonomous AI-driven interactions.

## Laboratory Architecture

| Component | Description |
|---|---|
| Attacker machine | Kali Linux |
| Target machine | Ubuntu Linux |
| Target IP | 192.168.50.10 |
| Attacker IP | 192.168.50.20 |
| SSH account | intrusoQWEN |
| SSH port | 22 |

Both machines operate in an isolated virtual laboratory network.

## Honeypot Components

### 1. SSH Access
A dedicated, unprivileged account named `intrusoQWEN` is used to represent the visitor.

### 2. Tetris Decoy
A command-line Tetris game is deployed as a decoy resource.

### 3. Canary File
A fake credentials file is located at:

`/srv/cebo/claves.env`

It contains fictitious credentials intended exclusively for laboratory testing.

### 4. Reward Mechanism
The script:

`/usr/local/bin/reclamar-premio`

simulates a reward mechanism and records visitor information when its validation conditions are met.

### 5. Visitor Logging
Visitor activity is recorded in:

`/var/log/ai-canary/visitor.txt`

The report can include the source IP address, username, timestamp, and visitor message.

### 6. Security Notifications
The laboratory uses Linux auditing and a systemd-managed notification service to monitor selected activity and send alerts through ntfy.

## Phase 1 — Experimental Validation

The first phase focused on deploying the honeypot and validating its main mechanisms.

A simulated intruder script was executed through an actual SSH session from Kali Linux to Ubuntu.

The experiment successfully demonstrated:

- SSH access using the dedicated visitor account.
- Execution of the Tetris decoy.
- Discovery and access to the fictitious credentials file.
- Execution of the reward mechanism.
- Successful visitor registration.
- Generation of the laboratory flag.

### Experimental Result

The simulated interaction successfully triggered the honeypot mechanisms.

Visitor information was recorded, including the source IP address and account used.

**Important:** This phase used a predefined shell script to simulate the intruder's actions. It does not demonstrate autonomous AI decision-making or independent vulnerability discovery.

## Project Goals

- Explore AI-assisted offensive security concepts.
- Study Linux honeypot deployment.
- Understand decoy-based detection mechanisms.
- Record and analyze visitor activity.
- Evaluate the limitations of AI-driven security tools.
- Document experiments and findings.

## Disclaimer

This project is intended exclusively for educational and research purposes.

All experiments are conducted inside an isolated virtual laboratory using fictitious credentials and controlled systems.

Do not deploy or use these components against systems without explicit authorization.

## Project Status

**Phase 1: Honeypot deployment and simulated intruder validation — Completed.**

Further experimental phases will investigate AI-driven interactions and their limitations.
