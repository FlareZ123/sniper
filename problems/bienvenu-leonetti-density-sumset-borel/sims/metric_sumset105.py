#!/usr/bin/env python3
"""Exact local capacity counts and rational logarithm bounds. Stdlib only."""
from collections import Counter
from fractions import Fraction as Q
from math import comb

def log2_upper(x):
    assert x >= 1
    m = 0
    while x >= 2:
        x /= 2
        m += 1
    def series(t):
        return 2*sum((t**(2*j+1)/Q(2*j+1) for j in range(16)), Q(0))
    t = (x-1)/(x+1)
    tail = 2*t**33/(33*(1-t*t))
    return m + (series(t)+tail)/series(Q(1,3))

def entropy_upper(p):
    if p == 0 or p == 1: return Q(0)
    return p*log2_upper(1/p)+(1-p)*log2_upper(1/(1-p))

def exponent(r,k,L,delta,beta=Q(1)):
    p=Q(sum(comb(r,i) for i in range(k)),2**r)
    tail=Q(sum(comb(r,i)*L**(r-i) for i in range(k,r+1)),(L+1)**r)
    return entropy_upper(p)+delta*log2_upper(Q(L))+(1+beta)*log2_upper(Q(L+1,L))+log2_upper(1+(2**r-1)*tail)/r

def triple(F):
    copies=[frozenset(y-x for y in F) for x in F]
    D=set().union(*copies); near=sorted(D-{0})
    pts=sorted({x+y for x in D for y in D}-{0})
    idx={x:i for i,x in enumerate(pts)}
    cm=[sum(1<<idx[x] for x in C if x) for C in copies]
    masks={x:[sum(1<<idx[x+y] for y in C) for C in copies if -x not in C] for x in near}
    dist=Counter()
    for bits in range(1<<len(pts)):
        val=0
        for x in near:
            if not bits>>idx[x]&1: continue
            if any(bits&m==m for m in masks[x]): continue
            val+=max(2 if (bits&m).bit_count()==2 else 1 for m in cm if m>>idx[x]&1)
        dist[val]+=1
    tail=sum(max(0,k-5)*v for k,v in dist.items())
    bound=(Q(27,128)-Q(tail,2**(len(pts)+2)))/Q(5,2)
    return len(pts),tail,bound

if __name__=='__main__':
    assert 65**1000>64**1001
    assert 17**1000>16**1001
    assert Q(19,120)*6+Q(3,64)<1
    assert Q(1,5)*4+Q(3,16)<1
    assert Q(192,65)**3<32
    assert Q(sum(comb(28,i) for i in range(10)),2**28)<Q(1,22)
    assert Q(3,5)+Q(3,64)+Q(13,44)+Q(1,28)<1
    table=[(4,1,181),(5,1,256),(6,1,512),(7,2,90),(8,2,112),
           (9,2,128),(10,2,256),(11,3,64),(12,3,128),(13,3,128),(14,4,64),
           (15,4,128),(16,4,128),(17,5,64),(18,5,64),(19,5,128),(20,6,64),
           (21,6,64),(22,6,64),(23,7,64),(24,7,64),(25,7,64),(26,8,64),(27,8,64)]
    for r,k,L in table:
        delta=Q(7,100) if r<8 else Q(1,10)
        beta=Q(3,5) if r==8 else Q(1)
        x=exponent(r,k,L,delta,beta)
        assert x<1,(r,float(x))
        print(r,k,L,'upper <',(x*1000000).__ceil__(),'/ 1000000')
    results=[triple(F) for F in [(0,1,3),(0,1,4),(0,1,5)]]
    assert results==[(12,545,Q(2911,40960)),(16,9660,Q(11409,163840)),(18,36214,Q(18497,262144))]
    print('Triple capacities',results)
