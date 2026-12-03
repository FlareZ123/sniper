#!/usr/bin/env python3
"""Independent fixed-diagonal cross-matrix regression of the new envelopes."""
from collections import defaultdict
from itertools import product
from subprocess import check_output
import sys

def fields(q,w):return [(s,d,c) for s in range(1,q) for d in range(1,min(w,s,q-s)+1) for c in range(d,s*(q-s)+1)]
def table(exe,r,q,N,C,w,b):
    F=fields(q,w); out={}
    for line in check_output([exe,*map(str,(r,q,N,C,w,b))],text=True).splitlines():
        a=list(map(int,line.split())); assert len(a)==2*(q+1)+3+len(F)
        g=tuple(a[:q+1]); assert g not in out and a[q+1]<=a[q+2]
        out[g]=(a[q+1],a[q+2],list(zip(F,a[q+4:q+4+len(F)])),a[-q-1:])
    return out

def match(L,R,M):
    if not L:return 0
    i=(L&-L).bit_length()-1;L^=1<<i
    return max([match(L,R,M)]+[1+match(L,R^(1<<j),M) for j in range(len(M)) if (M[i]&R)>>j&1])

def components(r,q,miss):
    # Full bipartite graph, with right vertex i at index r+i.
    a=[0]*(r+q)
    for i,m in enumerate(miss):
        for j in range(r):
            if m>>j&1:a[j]|=1<<(r+i);a[r+i]|=1<<j
    left=(1<<(r+q))-1;out=[]
    while left:
        stack=left&-left;seen=0
        while stack:
            v=stack&-stack;stack^=v;seen|=v;stack|=a[v.bit_length()-1]&~seen
        left&=~seen;n=seen.bit_count();b=(seen>>r).bit_count()
        E=sum(a[j].bit_count() for j in range(r) if seen>>j&1)
        out.append((n,E-n+1,b))
    return out

def main(exe,maxq=4):
    graphs=checks=0
    for q in range(1,maxq+1):
        r=q+1;full=(1<<q)-1
        keys=list(product(range(2,r+q+1),range(3),range(q//2+1),(0,2)))
        tabs={k:table(exe,r,q,*k) for k in keys};pairs=[(i,j)for i in range(q)for j in range(r)if i!=j]
        local=0
        for code in range(1<<len(pairs)):
            M=[1<<i for i in range(q)]
            for k,(i,j) in enumerate(pairs):
                if code>>k&1:M[i]|=1<<j
            comps=components(r,q,M);E=sum(m.bit_count()for m in M);hist=defaultdict(list);g=[0]*(q+1);maxd=0
            for S in range(1<<q):
                if any(M[i]&~S for i in range(q)if S>>i&1):continue
                s=S.bit_count();g[s]+=1;L=full^S
                d=match(L,S,M);c=sum((M[i]&S).bit_count()for i in range(q)if L>>i&1)
                maxd=max(maxd,d);hist[s].append((d,c))
            g=tuple(g);graphs+=1
            for (N,C,w,b),tab in tabs.items():
                if maxd>w or not any(n>=N and c>=C and v>=b for n,c,v in comps):continue
                assert g in tab,(q,M,N,C,w,b,g)
                lo,hi,D,T=tab[g];assert lo<=E<=hi,(q,M,N,C,w,b,g,lo,E,hi)
                assert all(sum(a>=d and z>=c for a,z in hist[s])>=v for (s,d,c),v in D)
                assert all(sum(a+z for a,z in hist[s])>=T[s]for s in range(q+1))
                checks+=1;local+=1
        print('EXACT CHECK q=',q,'graphs=',1<<len(pairs),'qualifying comparisons=',local,flush=True)
    print('PASS',graphs,checks)
if __name__=='__main__':main(sys.argv[1],int(sys.argv[2]) if len(sys.argv)>2 else 4)
