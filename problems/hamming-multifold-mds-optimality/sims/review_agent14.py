#!/usr/bin/env python3
"""Independent additive incidence check of the exact 66-word witness."""
from collections import Counter
from itertools import product
# Transcribed from the manuscript's ordered codeword list (not from its masks).
ids=(2,4,13,14,16,21,25,26,35,36,39,41,50,51,58,61,65,71,72,73,79,80,90,94,97,98,102,105,112,118,119,124,127,129,130,131,136,149,155,156,158,159,163,164,166,168,181,182,187,188,198,199,200,206,208,213,215,219,232,237,238,239,241,250,251,253)
assert len(ids)==len(set(ids))==66 and all(0<=i<256 for i in ids)
# Accumulate from balls of selected words, not by testing all center-word distances.
counts=[0]*256
for i in ids:
    ball={i}
    for k in range(4):
        d=4**k
        line_base=i-(i//d%4)*d
        ball.update(line_base+t*d for t in range(4))
    assert len(ball)==13 and all(0<=j<256 for j in ball)
    for j in ball: counts[j]+=1
assert len(counts)==256 and sum(counts)==858 and max(counts)==4
assert Counter(counts)=={0:2,1:10,2:22,3:84,4:138}
# Independently verify the 16 16-bit masks printed in the manuscript.
masks='6014 0621 0298 240C 8382 4401 0246 90C1 010E D820 0158 1860 41C0 08A1 E100 2C02'.split()
assert {16*h+j for h,m in enumerate(masks) for j in range(16) if int(m,16)>>j&1}==set(ids)
print('PASS: 66 distinct words, 858 ball incidences, maximum occupancy',max(counts),'histogram',sorted(Counter(counts).items()))
print('occupancy grid (rows indexed by high two digits):')
for j in range(0,256,16): print(''.join(map(str,counts[j:j+16])))
