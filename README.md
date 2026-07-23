# UDP Throughput Test using iPerf3

## Project Overview

This project demonstrates a simple UDP throughput test using the `iperf3` tool on Ubuntu Linux. The objective is to measure UDP bandwidth, packet loss, and jitter between a client and a server running on the same system.

---

## Requirements

- Ubuntu Linux
- iperf3

Install iperf3:

```bash
sudo apt update
sudo apt install iperf3
```

---

## Project Structure

```
UDP_Test/
├── README.md
└── udp_test.sh
```

---

## Running the Test

### Step 1: Start the Server

```bash
iperf3 -s
```

### Step 2: Run the Client

```bash
iperf3 -c 127.0.0.1 -u -b 10M -t 30
```

---

## Command Explanation

| Option | Description |
|--------|-------------|
| `-c` | Client mode |
| `127.0.0.1` | Localhost |
| `-u` | UDP protocol |
| `-b 10M` | 10 Mbps bandwidth |
| `-t 30` | Run for 30 seconds |

---

## Sample Output

```text
Connecting to host 127.0.0.1, port 5201

Transfer: 35.8 MBytes
Bitrate : 10.0 Mbits/sec

Jitter: 0.05 ms
Lost/Total Datagrams: 0/1145 (0%)
```

---

## Conclusion

The UDP throughput test was successfully performed using `iperf3`. The test measured bandwidth, jitter, transfer rate, and packet loss over UDP communication between a client and server running on the local machine.
