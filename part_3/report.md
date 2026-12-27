# What the change costs

Two free tools, Yosys and nextpnr, turned the block into parts of a real chip, the Lattice iCE40 HX1K. We ran them once for the old block and once for a changed block of our own. Yours may need one or two parts more or fewer.

| | Old block | Changed block | On the chip |
|---|---|---|---|
| Registers | 3 | 4 | 1,280 |
| Lookup tables | 4 | 7 | 1,280 |
| Slowest path from one register to the next | 4.3 ns | 4.3 ns | |
| Slowest path from a button to a register | 3.4 ns | 3.7 ns | |

In the old block, the white lamp is always off. The tools saw that and left its register out.

A **register** keeps one value, on or off, from one tick to the next.

A **lookup table** works out one yes or no from up to four inputs.

The **slowest path** is the longest time that a signal needs on its way to a register, from another register or from a button. It must be shorter than one tick. The times change a little from run to run, so a small difference says nothing.

ns means nanosecond. 1,000,000 ns are one thousandth of a second, and that is one tick of the desk.
