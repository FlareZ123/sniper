#!/usr/bin/env python3
"""Extend the relative-hole calculation; one-sided tilings are excluded by A52."""
from one_hole_charge26 import tilings,profile,symbolic
import sys,multiprocessing as mp

def run(job):
    s,t,A,B,timeout=job
    res=symbolic(profile(s,t),A,B,timeout)
    return s,t,A,B,res

if __name__=='__main__':
    start,stop=map(int,sys.argv[1:3])
    timeout=int(sys.argv[3]) if len(sys.argv)>3 else 60000
    jobs=[(s,t,A,B,timeout) for s in range(start,stop) for t in (0,1,2)
          for A,B in tilings(s) if B!=[0]]
    bad=[]
    with mp.Pool(4) as pool:
        for res in pool.imap_unordered(run,jobs):
            print(*res,flush=True)
            if res[-1]!='unsat':bad.append(res)
    print('SUMMARY',len(jobs)-len(bad),'UNSAT',len(bad),'unresolved',flush=True)
    if bad:raise SystemExit(1)
