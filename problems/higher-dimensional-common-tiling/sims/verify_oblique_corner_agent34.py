#!/usr/bin/env python3
"""Diagnostic of the exact interleaved corner rule; no proof depends on enumeration."""
from collections import Counter
counts=Counter()
for bits in range(1,1<<20):
    def bit(i):
        return (bits>>i)&1 if 0<=i<20 else 0
    if all(not (bit(i-1) or bit(i+1)) or bit(i)==(bit(i-1)&bit(i+1))
           for i in range(-1,21)):
        assert not (bits & (bits>>1))
        assert not (bits & (bits>>2))
        counts[bits.bit_count()]+=1
assert sum(counts.values())==2744
print("PASS",sum(counts.values()),"nonempty admissible patterns",sorted(counts.items()))
