"""Reproduce the six exact rational rank-six infeasibility certificates.

Run: OPENBLAS_NUM_THREADS=1 python certify.py
SciPy proposes multipliers only; every claimed positive margin is a
Fraction lower bound for the unrelaxed zero objective over exact boxes.
"""
from strength import *
import sys
intervals=[(125,250),(251,400),(401,600),(601,800),(801,1000),(1001,1201)]
if len(sys.argv)==3:
 intervals=[tuple(map(int,sys.argv[1:3]))]
else:
 assert intervals[0][0]==125 and intervals[-1][1]==1201
 assert all(b+1==c for (a,b),(c,d) in zip(intervals,intervals[1:]))
for lo,hi in intervals:
 print('interval',lo,hi,flush=True)
 L,S,H,R,RS=build(lo,hi)
 res,val=L.solve(True)
 assert res.success and val is not None and val>0, (lo,hi,val)
 print('PASS',lo,hi,'rational margin >=',Q(int(val*10**10),10**10),flush=True)
