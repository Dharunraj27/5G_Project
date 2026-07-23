#!/usr/bin/env python3
"""
UDP Throughput Test using iPerf3

This script runs a UDP throughput test using iperf3.
Ensure an iperf3 server is already running:

    iperf3 -s

Then execute:

    python3 udp_test.py
"""

import subprocess
import sys

SERVER = "127.0.0.1"
PORT = 5201
BANDWIDTH = "10M"
DURATION = 30

command = [
    "iperf3",
    "-c", SERVER,
    "-p", str(PORT),
    "-u",
    "-b", BANDWIDTH,
    "-t", str(DURATION),
]

print("=" * 50)
print(" UDP Throughput Test using iPerf3")
print("=" * 50)
print("Command:")
print(" ".join(command))
print()

try:
    subprocess.run(command, check=True)
    print("\nTest completed successfully.")
except FileNotFoundError:
    print("Error: iperf3 is not installed.")
    print("Install it using:")
    print("    sudo apt install iperf3")
    sys.exit(1)
except subprocess.CalledProcessError as e:
    print(f"\niperf3 exited with status {e.returncode}.")
    print("Make sure the server is running:")
    print("    iperf3 -s")
    sys.exit(e.returncode)
