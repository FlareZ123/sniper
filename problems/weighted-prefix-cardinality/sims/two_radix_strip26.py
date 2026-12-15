#!/usr/bin/env python3
"""Finite diagnostics of the two-radix theorem; not a premise of the proof.
Only NEW cutoffs beyond the earlier second-strip theorem are tested.
Requires second_strip26.py and system libz3.
"""
from second_strip26 import tilings, check
import sys
import time

def main(max_m=9, timeout=15000):
    start = time.monotonic()
    count = 0
    for m in range(3, max_m+1):
        for A, B in tilings(m):
            d = B[1]
            q = 1
            while q*d in B:
                q += 1
            w = q*d
            for L in range(2*d, min(w,m)):
                status = check(m,A,B,L,L+2,timeout)
                if status != 'unsat':
                    raise RuntimeError((m,A,B,L,status))
                count += 1
        print('m',m,'new exact UNSAT cases',count,'seconds',round(time.monotonic()-start,2),flush=True)
    print('PASS',count,'new cases')

if __name__ == '__main__':
    main(int(sys.argv[1]) if len(sys.argv)>1 else 9,
         int(sys.argv[2]) if len(sys.argv)>2 else 15000)
