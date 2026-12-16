#!/usr/bin/env python3
"""Check switch-lattice bounds against every cross graph of small size."""
from math import comb
from subprocess import check_output
import sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def parse_table(r,q,text):
    out={};expected=q+3+q+4*sum(r-s for s in range(1,q+1))
    for line in text.splitlines():
        a=list(map(int,line.split()));assert len(a)==expected
        g=tuple(a[:q+1]);assert g not in out and g[0]==1 and all(0<=g[s]<=C(q,s) for s in range(q+1))
        maxedge,samples=a[q+1:q+3];near=a[q+3:2*q+3];b=iter(a[2*q+3:]);rows={}
        assert samples>0 and 0<=maxedge<=r*q-q
        for s in range(1,q+1):
            for k in range(1,r-s+1):
                loT,hiT,loF,hiF=(next(b) for _ in range(4));assert 0<=loT<=hiT<=C(q,s) and 0<=loF<=hiF<=C(q,s)*C(r-s,k)
                rows[s,k]=(loT,hiT,loF,hiF)
        out[g]=(maxedge,near,rows)
    return out

def check(exe,r,q):
    tab=parse_table(r,q,check_output([exe,str(r),str(q)],text=True));optional=[(i,j)for i in range(q)for j in range(r)if i!=j];total=0;seen=set()
    for code in range(1<<len(optional)):
        adj=[((1<<r)-1)^(1<<i) for i in range(q)]
        for k,(i,j) in enumerate(optional):
            if code>>k&1:adj[i]^=1<<j
        hist=[[0]*(r+1) for _ in range(q+1)];nb=[(1<<r)-1]*(1<<q)
        for S in range(1<<q):
            if S:
                x=S&-S;nb[S]=nb[S^x]&adj[x.bit_length()-1]
            hist[S.bit_count()][nb[S].bit_count()]+=1
        g=tuple(hist[s][r-s] for s in range(q+1));seen.add(g)
        maxedge,near,rows=tab[g];assert sum(a.bit_count()for a in adj)<=maxedge,(r,q,code,g)
        for s in range(q):assert hist[s][r-s-1]>=near[s],(r,q,code,g,s)
        for (s,k),(loT,hiT,loF,hiF) in rows.items():
            T=sum(hist[s][k:]);F=sum(n*C(j,k)for j,n in enumerate(hist[s]));assert loT<=T<=hiT and loF<=F<=hiF,(r,q,code,g,s,k,T,F,rows[s,k])
        total+=1
    assert seen==set(tab),(r,q,len(seen),len(tab))
    print('EXACT LATTICE PASS',r,q,total,len(tab),flush=True)
    return total
if __name__=='__main__':
    exe=sys.argv[1];m=int(sys.argv[2]) if len(sys.argv)>2 else 4
    total=sum(check(exe,q+1,q) for q in range(1,m+1));print('TOTAL',total)
