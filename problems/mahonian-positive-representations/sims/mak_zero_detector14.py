#!/usr/bin/env python3
"""Agent14: exact coefficient bound and literal zero-detector test."""
from itertools import permutations
from fractions import Fraction as F
from math import isqrt
P = list(permutations(range(3)))
PI = {p:i for i,p in enumerate(P)}
def std(w): return tuple(sum(y<x for y in w) for x in w)
def t3(a,b,c): return PI[std((a,b,c))]
def raw(w):
    n=len(w); a,b=w[:2]; c,d=w[-2:]; v=[[0]*6 for _ in range(8)]
    v[0][t3(*w[:3])]=1; v[1][t3(*w[-3:])]=1
    for i in range(1,n-3): v[2][t3(*w[i:i+3])]+=1
    for j in range(1,n-1): v[3][t3(a,w[j],d)]+=1
    for j in range(2,n):
        v[4][t3(a,b,w[j])]+=1; v[5][t3(a,w[j-1],w[j])]+=1
    for j in range(n-2):
        v[6][t3(w[j],c,d)]+=1; v[7][t3(w[j],w[j+1],d)]+=1
    return sum(v,[])+[int(a<d),int(a>d)]
def qcore(w):
    return sum(sum(x<u for x in w[i+2:])+sum(x<v for x in w[:i])
               for i,(u,v) in enumerate(zip(w,w[1:])) if u>v)
def inv_count(w):
    return sum(x>y for i,x in enumerate(w) for y in w[i+1:])
def invert(a):
    n=len(a)
    m=[[F(v) for v in row]+[F(i==j) for j in range(n)]
       for i,row in enumerate(a)]
    for j in range(n):
        i=next(i for i in range(j,n) if m[i][j])
        m[i],m[j]=m[j],m[i]
        t=m[j][j]; m[j]=[v/t for v in m[j]]
        for i in range(n):
            if i!=j:
                t=m[i][j]
                if t: m[i]=[x-t*y for x,y in zip(m[i],m[j])]
    assert all(m[i][j]==(i==j) for i in range(n) for j in range(n))
    return [row[n:] for row in m]
def coefficient_bound():
    piv=[]; basis=[]; original=[]
    for n in (4,5):
        for w in permutations(range(n)):
            r=raw(w); x=r[:]
            for j,b in zip(piv,basis):
                x=[u-x[j]*v for u,v in zip(x,b)]
            if any(x):
                j=next(j for j,v in enumerate(x) if abs(v)==1)
                basis.append([v*x[j] for v in x]); piv.append(j);original.append(r)
    assert piv==[0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30]
    A=[[r[j] for j in piv] for r in original]
    Ai=invert(A)
    assert all(x.denominator==1 for r in Ai for x in r)
    G=[[F(0) for _ in piv] for _ in piv]; Bs=[]
    for n in range(4,8):
        ps=list(permutations(range(n)))
        q=sorted(map(qcore,ps)); invs=sorted(map(inv_count,ps),reverse=True)
        B=sum((x-y)**2 for x,y in zip(q,invs)); Bs.append(B)
        rows=[[raw(w)[j] for j in piv] for w in ps]
        for i in range(34):
            for j in range(i+1):
                x=F(sum(r[i]*r[j] for r in rows),B)
                G[i][j]+=x
                if i!=j:G[j][i]+=x
    assert Bs==[192,1940,20300,225412],Bs
    Gi=invert(G)
    # Represent T as open contiguous minus the prefix and suffix triples.
    L=[[int(j==i) for j in piv] for i in range(50)]
    for i in range(12):
        L[i]=[a-b for a,b in zip(L[i],L[12+i%6])]
    bounds=[]
    for l in L:
        v=4*sum(l[i]*Gi[i][j]*l[j] for i in range(34) for j in range(34))
        assert v>=0
        bounds.append(isqrt(v.numerator//v.denominator))
    assert bounds==[42,44,27,46,28,23,47,25,51,26,45,15,24,28,21,24,0,15,40,46,16,38,19,0,44,44,41,13,13,0,21,21,0,0,0,0,13,15,0,13,13,0,23,21,0,0,0,0,0,0],bounds
    assert sum(bounds)==985
    M=2*sum(bounds)+19
    C=180*(1+M); a=11+2*C; p=16
    assert (M,C,a,p*a+2,2*a+4)==(1989,358200,716411,11462578,1432826)
    print("coefficient bounds:",bounds,"sum",sum(bounds),"including short corrections",M)
    print("uniform selected length",p*a+2,"domination constant",2*a+4)
def pattern_test():
    # Pattern dictionary construction directly in standardized pattern orders.
    # first pattern positions: U, first-middle, V; pair: U, adjacent-middle-pair, V.
    count=0
    for P0 in range(2,5):
        sigmas=list(permutations(range(P0)))
        for l in range(1,P0):
            r=P0-l
            for sigma in sigmas:
                for gap in range(1,P0):
                    def good(x,b): return sum(t<x for t in b)==gap
                    first=set()
                    for w in permutations(range(P0+1)):
                        b=w[:l]+w[l+1:]
                        if std(b)!=sigma or not good(w[l],b):first.add(w)
                    pair=set()
                    for w in permutations(range(P0+2)):
                        b=w[:l]+w[l+2:]
                        x,y=w[l:l+2]
                        if std(b)==sigma and (x>y or (good(x,b) and not good(y,b))):
                            pair.add(w)
                    for n in range(P0+1, min(P0+3,7)+1):
                        # For P0=4, avoid a needlessly repeated 7! scan per sigma:
                        # deterministic subset of the rank-orders, still literal patterns.
                        for j,w in enumerate(permutations(range(n))):
                            if P0==4 and j%37:continue
                            b=w[:l]+w[-r:]; mid=w[l:-r]
                            val=int(std(w[:l+1]+w[-r:]) in first)
                            val+=sum(std(w[:l]+mid[i:i+2]+w[-r:]) in pair
                                     for i in range(len(mid)-1))
                            zero=(std(b)==sigma and all(good(x,b) for x in mid)
                                  and all(x<y for x,y in zip(mid,mid[1:])))
                            assert (val==0)==zero
                            assert val<=2*sum(x>y for x,y in zip(w,w[1:]))+2
                            count+=1
    print("literal anchored-pattern tests",count)
if __name__=="__main__":
    coefficient_bound()
    pattern_test()
    print("PASS")
