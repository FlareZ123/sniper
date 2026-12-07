#!/usr/bin/env python3
"""Independent rank-two far-window certificate, Agent103.
Usage: python3 rank2_far103.py [path-to-compiled-literal-checker]
The analytic near-window argument is separate. This generates only S>=2e.
"""
from itertools import product
from math import comb
from collections import Counter
import subprocess, sys
from pathlib import Path

WINDOWS = [(1,2),(1,3),(1,4),(2,4),(2,5),(3,6),(4,8)]

def stocks(e,S):
    # First positive h_e, all previous nonnegative; negative h_S=-d.
    # Strict Kraft + at least one rank-one word gives d+stock<=S+1.
    def go(j,budget,seq):
        if j==S:
            for d in range(1,budget+1):
                yield (0,)*e+seq+(-d,)
            return
        w=1<<(S-j-1)
        for h in range(int(j==e),(budget-1)//w+1):
            yield from go(j+1,budget-w*h,seq+(h,))
    yield from go(e,S+1,())

def profiles(r,m,e,S):
    # m=0 is absent, also covers markers beyond S by literal truncation.
    # A single rational Bernoulli test at z=2/5 suffices.
    probs=[(2,5)]
    total=[b**(S+2) for a,b in probs]
    weights=[[[a**s*(b-a)**i*b**(S+2-s-i) for a,b in probs]
              for i in range(3)] for s in range(S+1)]
    x0=int(r==1); y0=int(r==2)
    rem0=[T-int(bool(m))*weights[m][0][i]-x0*weights[0][1][i]-y0*weights[0][2][i]
          for i,T in enumerate(total)]
    if min(rem0)<0: return
    for hs in stocks(e,S):
        loss=-hs[-1]+sum((1<<(S-j-1))*hs[j] for j in range(S))
        qcap=(m-1-loss) if m else S+2-loss
        if qcap<max(1,x0): continue
        def rec(s,q,rem,p):
            if s>S:
                if q>=1: yield p
                return
            occ=int(bool(m) and s%m==0)
            xc=s+r-1-occ
            ac=comb(s+1,2)+(r-1)*s-occ
            for x in range(min(xc,qcap-q)+1):
                Q=q+x
                u=min(m,s+1)-Q if m else s+1-Q
                y=3*hs[s-1]+u-hs[s]
                if not 0<=y<=comb(s+2,2) or x+y>ac: continue
                rx=[a-x*b-y*c for a,b,c in zip(rem,weights[s][1],weights[s][2])]
                if min(rx)<0: continue
                yield from rec(s+1,Q,rx,p+((x,y),))
        yield from rec(1,x0,rem0,())

def main():
    c=Counter()
    for r in (1,2):
        for e,S in WINDOWS:
            for m in (0,):
                ps=list(profiles(r,m,e,S))
                c[(r,e,S)] += len(ps)
                if not ps: continue
                print("r,m,e,S",r,m,e,S,"profiles",len(ps),flush=True)
                if len(sys.argv)>1:
                    inp=f"{r} {m} {S} {len(ps)}\n"+"\n".join(" ".join(str(a) for p in row for a in p) for row in ps)+"\n"
                    p=subprocess.run([sys.argv[1]],input=inp,text=True,check=True,capture_output=True)
                    print(p.stdout.strip(),flush=True)
    assert sum(c.values())==130
    print("TOTAL",sum(c.values()),sorted(c.items()),flush=True)
if __name__=="__main__":main()
