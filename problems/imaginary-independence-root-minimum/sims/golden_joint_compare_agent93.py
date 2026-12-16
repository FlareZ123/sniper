#!/usr/bin/env python3
"""Check that new lattice envelopes dominate the old ones, by literal key.
Usage: python3 golden_joint_compare_agent93.py r old.tsv joint.tsv
The mathematical proof of necessity is independent of this diagnostic.
"""
from itertools import combinations
from collections import Counter
import sys

def parse(path,r):
    q=7;t=15-r;out={}
    for line in open(path):
        x=list(map(int,line.split())); code,a,b=x[:3];g=tuple(x[3:11]);lo,hi,n=x[11:14];assert n>0 and lo<=hi
        edges={p for i,p in enumerate(combinations(range(t),2)) if code>>i&1}
        w=min(3,max(len(S) for k in range(t+1) for S in combinations(range(t),k) if all(p in edges for p in combinations(S,2))))
        nd=sum(s*(q-s)-d+1 for s in range(1,q) for d in range(1,min(w,s,q-s)+1))
        z=14+nd+q+1
        assert len(x)==z+4*sum(r-s for s in range(1,q+1))
        key=(code,g,a,b);assert key not in out
        out[key]=(lo,hi,x[14:z],x[z:])
    return out

def compare(r,old,new):
    assert new.keys()<=old.keys()
    removed=Counter(k[0] for k in old.keys()-new.keys());tight=Counter();profiles=Counter();oldN=Counter(k[0] for k in old);newN=Counter(k[0] for k in new)
    oldG={c:len({k[1] for k in old if k[0]==c}) for c in oldN};newG={c:len({k[1] for k in new if k[0]==c}) for c in oldN}
    for k,(lo,hi,d,p) in new.items():
        L,H,D,P=old[k];assert L<=lo<=hi<=H and all(x>=y for x,y in zip(d,D));assert all(x>=y if i%2==0 else x<=y for i,(x,y) in enumerate(zip(p,P)))
        tight[k[0]]+=hi<H;profiles[k[0]]+=p!=P
    print('r code oldShapes newShapes removed oldSignatures newSignatures tighterUpper changedProfiles')
    for c in sorted(oldN):print(r,c,oldN[c],newN[c],removed[c],oldG[c],newG[c],tight[c],profiles[c])
    print('TOTAL',r,len(old),len(new),sum(removed.values()),sum(tight.values()),sum(profiles.values()))
if __name__=='__main__':
    r=int(sys.argv[1]);compare(r,parse(sys.argv[2],r),parse(sys.argv[3],r))
