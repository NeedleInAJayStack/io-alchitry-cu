# Serial for Alchitry Cu v2 FPGA

This follows [a Alchitry tutorial](https://alchitry.com/tutorials/serial-interface/).

To run it, download [the Alchitry Labs tool](https://alchitry.com/Alchitry-Labs-V2/download.html), open this directory, and follow the tutorial.

Alternatively, to build and load from the command line:

```bash
alchitry build ./serial-alchitry-cu.alp && \
alchitry load -e -p ./serial-alchitry-cu.alp && \
alchitry load -f -p ./serial-alchitry-cu.alp
```
