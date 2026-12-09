"""Literal necessary strip checks for the sixth connected-domination tail."""
from itertools import permutations
from math import comb
import sys

def distance(p, pos):
    n=len(p); seen={0,pos[1]}; target={n-1,pos[n]}; d=0
    while not seen & target:
        nxt=seen|{j for i in seen for j in range(n) if (i-j)*(p[i]-p[j])<0}
        if nxt==seen:return None
        seen=nxt;d+=1
    return d

def test(n):
    count=0
    for p in permutations(range(1,n+1)):
        pos={v:i for i,v in enumerate(p)}
        d=distance(p,pos)
        if d is None or d<5:continue
        count+=1;a,b=p[0],p[-1]
        assert 1<a<b<n
        u=max(pos[v] for v in range(1,a));v=min(pos[k] for k in range(b+1,n+1))
        assert u<v
        P={k for k in range(a+1,b) if pos[k]<u};Q={k for k in range(a+1,b) if pos[k]>v}
        Z=set(range(a+1,b))-P-Q
        E={k for k in P if pos[k]<pos[1]};T={k for k in Q if pos[k]>pos[n]}
        assert P and Q
        assert not E or max(E)<min(Q)
        assert not T or max(P)<min(T)
        if a==2:assert Z and min(Z)<max(P)
        if b==n-1:assert Z and max(Z)>min(Q)
    print('PASS',n,count,flush=True)
if __name__=='__main__':
    for n in range(2,int(sys.argv[1] if len(sys.argv)>1 else 8)+1):test(n)
