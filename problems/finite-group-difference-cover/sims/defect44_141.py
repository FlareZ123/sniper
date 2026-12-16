#!/usr/bin/env python3
"""Exact scalar/coded-moment census for defect length 44; no dependencies."""
from itertools import product
T=((2,-2,0,0),(6,-6,0,0),(6,2,0,0),(1,-1,1,1),(4,-4,1,2),
   (9,-9,1,3),(3,1,1,1),(6,-2,1,2),(10,2,1,2))
def parts(total, weights):
    if not weights:
        if total == 0: yield ()
        return
    w,*tail=weights
    for n in range(total//w+1):
        for p in parts(total-n*w,tail): yield (n,)+p
def poly_filter(p):
    on=sum(p[:3]); lo=sum(t[0]*n for n,t in zip(p[3:],T[3:])); to=sum(t[1]*n for n,t in zip(p[3:],T[3:])); tt=sum(t[1]*n for n,t in zip(p,T))
    odd=p[3]+p[5]+p[6]; high=p[6]+p[7]+p[8]
    return (lo%8==to%8==0 and tt%16==12 and on>=4 and on%2==0
            and (odd==0 or (odd>=16 and odd%4==0))
            and (high==0 or (high>=4 and high%2==0))
            and (odd!=0 or p[4]==0 or (p[4]>=4 and p[4]%2==0)))
def moment_witness(p):
    for m in (8,4):
        for sl in (2,) if m==8 else (0,1,2):
            cs=[(k,w,t) for k,(w,t,off,g) in zip(p,T) if sl==2 or sl==off]
            for u,v in product(range(m),repeat=2):
                rs=[(k,((u*w+v*t+m//2)%m)-m//2) for k,w,t in cs]
                S=sum(k*r for k,r in rs); Q=sum(k*r*r for k,r in rs)
                amb=sum(k for k,r in rs if r==-m//2)
                for j in range(amb+1):
                    ss=S+j*m; a=(ss//(2*m))*m
                    val=(ss-2*a)*(ss-2*a-2*m)+Q
                    if val<0 or (val==0 and a not in (0,-m)):return (m,sl,u,v,j)
    return None
def difference_filter(p):
    g1=sum(k*t[3] for k,t in zip(p,T));g2=sum(k*t[3]**2 for k,t in zip(p,T));gmax=max([t[3] for k,t in zip(p,T) if k]+[0])
    return g1==0 or (g1>=16 and (g1>=32 or 16*gmax<=g2))
def census(L):
    allp=list(parts(L,tuple(t[0] for t in T)))
    ps=[p for p in allp if poly_filter(p)]
    rejected=[(p,c) for p in ps if (c:=moment_witness(p)) is not None]
    mid=[p for p in ps if moment_witness(p) is None]
    survivors=[p for p in mid if difference_filter(p)]
    return (len(allp),len(ps),len(mid),len(survivors)),survivors,rejected
EXPECTED=(
(3,0,1,0,8,0,0,0,0),(3,0,1,16,4,0,0,0,0),(3,0,1,20,3,0,0,0,0),
(3,0,1,24,2,0,0,0,0),(3,0,1,28,1,0,0,0,0),(7,0,1,24,0,0,0,0,0),
(7,0,5,0,0,0,0,0,0),(7,2,3,0,0,0,0,0,0),(7,4,1,0,0,0,0,0,0),
(8,1,1,16,0,0,0,0,0),(10,1,3,0,0,0,0,0,0),(10,3,1,0,0,0,0,0,0),
(11,0,1,16,0,0,0,0,0),(13,0,3,0,0,0,0,0,0),(13,2,1,0,0,0,0,0,0),
(16,1,1,0,0,0,0,0,0),(19,0,1,0,0,0,0,0,0))
if __name__=='__main__':
    counts,pats,rej=census(44)
    assert counts==(19388,83,42,17),counts
    assert tuple(pats)==EXPECTED
    print('L=44: exact census',counts)
    for p in pats: print(p)
