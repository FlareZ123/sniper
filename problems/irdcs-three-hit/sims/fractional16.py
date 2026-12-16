#!/usr/bin/env python3
"""Independent exact half-plane/slice reconstruction of A37/A40's certificate.
Only the public support and fixed free coefficients are input data. No LP solver,
polygon clipping, floating-point, or author verification code is used.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import lcm
M=84
SUPPORT=[0,1,2,3,4,5,13,16,17,18,19,25,36,37,38,39,53,54,56,57,58,71,72,76,77,78,87,88,91,93,109,110,115,117,118,119,120,121,126,127,128,139,140,142,148,149,162,165,170,171,173,181,182,191,192,193,197,199,201,202,209,210,211,213,234,235,236,245,246,248,252,253,254,260,266,268,270,275,278,279,283,291,293,295,299,301,303,304,305,306,307,312,329,330,332,333,334,335,347,348,349,355,356,364,369,376,395,396,397,398,403,405,421,422,423,424,425,428,429,430,431,447,448,452,454,470,471,475,477,491,492,493,494,495,507,509,513,523,524,525,570,571]
FREE={423:17575162,424:18457670,425:1074769,429:17531186,430:9971982,431:4772844,447:29613615,448:9246494,452:61836422,454:10124664,470:4027145,471:6751396,475:14558552,477:8131064,491:34582721,493:12733645,494:10560071,495:29897554,507:6649485,509:35632517,513:21693228,523:4895421,524:367190,525:24909843,571:1508385}

def vertices(hs):
    out=set()
    for (a,b,c),(e,f,g) in combinations(hs,2):
        det=a*f-b*e
        if det:
            t=(c*f-b*g)/det; u=(a*g-c*e)/det
            if all(A*t+B*u<=C for A,B,C in hs): out.add((t,u))
    if len(out)<3:return ()
    p,q,*others=sorted(out)
    if not any((q[0]-p[0])*(r[1]-p[1])!=(q[1]-p[1])*(r[0]-p[0]) for r in others):return ()
    return tuple(sorted(out))

def all_polygons():
    out=[]
    for m in range(12,43):
        for a in range(m+1):
            for k in range(3,7):
                hs=[(-1,0,-Q(m,M)),(1,0,Q(m+1,M)),(0,-1,-Q(a,M)),(0,1,Q(a+1,M)),(-1,1,Q(0)),(k-1,1,Q(1)),(-k,-1,-Q(1))]
                v=vertices(hs)
                if v:
                    assert all(Q(1,7)<=t<=Q(1,2) and 0<=u<=t and u+(k-1)*t<=1<=u+k*t for t,u in v)
                    out.append((k,hs,v))
    return out

def slice_len(hs,x,j=None):
    # j=None fixes modulus t=x; otherwise fixes phase projection u+j*t=x.
    lows=[]; highs=[]
    for a,b,c in hs:
        v, rhs=(b,c-a*x) if j is None else (a-b*j,c-b*x)
        if v>0: highs.append(rhs/v)
        elif v<0:lows.append(rhs/v)
        elif rhs<=0:return Q(0) # open polygon
    assert lows and highs
    return max(Q(0),min(highs)-max(lows))

def solve(rows):
    # Fixed independent variables are eliminated first, then descending-column
    # Gaussian elimination; no reliance on author's choice of pivot columns.
    w={i:Q(v,10**6) for i,v in FREE.items()}
    piv={}
    for r in reversed(rows):
        b=1-sum(v*w[i] for i,v in r.items() if i in w)
        a={i:v for i,v in r.items() if i not in w and v}
        while a:
            i=max(a); t=a[i]
            if i not in piv:
                piv[i]=({j:v/t for j,v in a.items()},b/t);break
            p,q=piv[i];b-=t*q
            for j,v in p.items():
                z=a.get(j,Q(0))-t*v
                if z:a[j]=z
                else:a.pop(j,None)
        else: assert b==0
    assert set(piv)==set(SUPPORT)-set(FREE)
    for i,(r,b) in sorted(piv.items()):w[i]=b-sum(v*w[j] for j,v in r.items() if j!=i)
    assert len(w)==142 and min(w.values())>0
    assert all(sum(w[i]*a for i,a in r.items())==1 for r in rows)
    return w

def main():
    P=all_polygons();assert len(P)==584
    assert len(SUPPORT)==len(set(SUPPORT))==142
    X=sorted({Q(0),Q(1)}|{u+j*t for k,_,v in P for j in range(k) for t,u in v});assert len(X)==219
    T=sorted({t for _,_,v in P for t,u in v});assert len(T)==93
    def row(x):
        a={}
        for i in SUPPORT:
            k,hs,_=P[i]; c=sum(slice_len(hs,x,j) for j in range(k))
            if c:a[i]=c
        return a
    # Two distinct interior samples determine each affine section sum.
    points=[(3*a+b)/4 for a,b in zip(X,X[1:])]+[(a+3*b)/4 for a,b in zip(X,X[1:])]
    w=solve([row(x) for x in points]);assert min(w.values())==Q(7987,25000)
    def load(t):return sum(w[i]*slice_len(P[i][1],t) for i in w)
    maximum=Q(0)
    for a,b in zip(T,T[1:]):
        f,g=load((3*a+b)/4),load((a+3*b)/4)
        maximum=max(maximum,(3*f-g)/2,(3*g-f)/2)
    assert maximum<Q(99,100) and all(load(t)<=maximum for t in T)
    assert all(sum(w[i]*v for i,v in row(x).items())<=1 for x in X)
    I=[]
    for i in w:
        k,_,v=P[i]
        for j in range(k):
            c=[u+j*t for t,u in v];I.append((min(c),max(c),i,j))
    assert len(I)==553
    I.sort();C=[]
    for a,b,_,_ in I:
        assert a<b
        if C and a<C[-1][1]:C[-1]=(C[-1][0],max(C[-1][1],b))
        else:C.append((a,b))
    assert C==[(Q(j,84),Q(j+1,84)) for j in range(18)]+[(Q(18,84),Q(1))]
    label={(i,j):next(h for h,(c,d) in enumerate(C) if c<=a<b<=d) for a,b,i,j in I}
    witnesses=[452,429,430,431,260,234,570,571,295,355,356,523,524,507,330,509,332,491,423]
    for h,i in enumerate(witnesses):
        assert w[i]>0 and [label[i,j] for j in range(P[i][0])]==[h]+[18]*(P[i][0]-1)
    assert lcm(*(x.denominator for x in X))==5040
    print('PASS: 584 polygons, 142 positive weights, 436 degree equations, 184 endpoint loads, 553 projections, 19 witnesses, grid 5040')
    print('min coefficient',min(w.values()),'max load',maximum)
if __name__=='__main__':main()
