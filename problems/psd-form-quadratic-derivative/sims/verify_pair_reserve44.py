#!/usr/bin/env python3
"""Exact certificates for uniform pair-direction reserve improvements (A44).
No numerical optimization or third-party dependency is used in this replay.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb, prod

POINTS = {
    6: [(-819,-500,-500,-39,-39,-39), (-1,-1,0,0,1,1),
        (-3025,-1089,-1089,-1089,256,256),
        (-4202,-1528,-1528,-1528,343,343),
        (-7180,-7180,-7180,-729,-729,-718),
        (-1,-1,-1,1,1,1), (-152482,-34385,-34385,-31548,78870,78870)],
    7: [(-7700,-1375,-1375,-1246,-1246,3575,3575),
        (-1,-1,0,0,0,1,1), (-1,-1,-1,-1,0,0,0),
        (-3038,-1160,-1160,-1160,145,145,152),
        (-30102,-5190,-5190,-5190,-5190,13369,13369),
        (-1377,-1377,-406,-406,1134,1134,1134),
        (-378,-378,-378,-28,-28,-27,-27)],
    8: [(-1651,-381,-381,-366,-366,635,635,635),
        (-4890,-1956,-1905,-1905,163,163,163,163),
        (-1,-1,0,0,0,0,1,1), (-221149,-93132,-93132,-93132,5174,5174,5174,6507),
        (-1,-1,-1,-1,0,0,0,0), (-15471,-3637,-3637,-3438,-3438,6303,6303,6303),
        (-46764,-46764,-46764,-2755,-2755,-2598,-2598,-2598)]}
LOWER = {6:Q(1,30),7:Q(7,500),8:Q(1,1400)}

def partitions(n,lo=1):
    if n==0:
        yield ()
    else:
        for j in range(lo,n+1):
            for tail in partitions(n-j,j):
                yield (j,)+tail
PARTS=list(partitions(6))
assert len(PARTS)==11

def ev(v):
    p=[0]+[sum(a**j for a in v) for j in range(1,7)]
    return [prod(p[j] for j in pp) for pp in PARTS]

def second(v,w):
    # Coefficient of t^2 in each power-sum monomial P(v+t*w).
    p={j:(sum(a**j for a in v), j*sum(a**(j-1)*b for a,b in zip(v,w)),
          comb(j,2)*sum(a**(j-2)*b*b for a,b in zip(v,w)) if j>=2 else 0)
       for j in range(1,7)}
    out=[]
    for pp in PARTS:
        u=(1,0,0)
        for j in pp:
            a,b,c=p[j]
            u=(u[0]*a,u[1]*a+u[0]*b,u[2]*a+u[1]*b+u[0]*c)
        out.append(u[2])
    return out

def cubic(v):
    s=sum(v)
    return s**3-6*s*sum(x*x for x in v)+8*sum(x**3 for x in v)

def solve(cols,target):
    m=len(cols); A=[[Q(c[i]) for c in cols]+[Q(b)] for i,b in enumerate(target)]
    for j in range(m):
        k=next(i for i in range(j,len(A)) if A[i][j])
        A[j],A[k]=A[k],A[j]
        v=A[j][j]; A[j]=[x/v for x in A[j]]
        for i in range(len(A)):
            if i!=j:
                v=A[i][j]; A[i]=[x-v*y for x,y in zip(A[i],A[j])]
    assert all(not x for row in A[m:] for x in row)
    coeff=[A[i][-1] for i in range(m)]
    assert all(x>0 for x in coeff)
    assert [sum(a*c[i] for a,c in zip(coeff,cols)) for i in range(len(target))]==target
    return coeff

def verify(n):
    v=(1,1)+tuple(0 for _ in range(n-2))
    vs=[tuple(int(k in ij) for k in range(n)) for ij in combinations(range(n),2)]
    N=len(vs)
    target=[sum(Q(s[i],N) for s in [second(v,w) for w in vs]) for i in range(11)]
    pts=POINTS[n]
    assert len(pts)==7 and all(len(p)==n and any(p) and cubic(p)==0 for p in pts)
    cols=[ev(p) for p in pts]+[[15*a for a in ev(v)]]
    coeff=solve(cols,target)
    alpha=coeff[-1]
    assert alpha>=LOWER[n]
    # 15 qA = sum_{j=1}^7 c_j orbit(p_j)^6 + 15 alpha S.
    print(n, '11 exact identities; alpha >=', LOWER[n], 'cost <=', 16/(1+15*LOWER[n]))
    return alpha

def verify5():
    # Balanced sign orbit on H_6. The four degree-six invariants are
    # p2^3, p2*p4, p6, p3^2.
    def E(v):
        p2,p3,p4,p6=(sum(x**k for x in v) for k in (2,3,4,6))
        return [p2**3,p2*p4,p6,p3**2]
    v=(1,1,1,-1,-1,-1)
    b=(-1,-1,0,0,1,1); c=(-4,-4,1,1,1,5)
    assert all(sum(x)==sum(a**3 for a in x)==0 for x in (v,b,c))
    target=[Q(1944,25),Q(516,25),Q(6),Q(0)]
    coeff=[Q(27,50),Q(1,6750),Q(7,135)]
    assert [sum(w*e[i] for w,e in zip(coeff,map(E,(b,c,v)))) for i in range(4)]==target
    G=lambda x: 7*x[0]-43*x[1]+60*x[2]
    assert G(E(b))==G(E(c))==0 and G(E(v))==324
    assert G(target)/G(E(v))==Q(7,135)
    assert G(E((1,-1,0,0,0,0)))==4
    print('5: four exact identities; sharp alpha=7/135; cost=9')

if __name__=='__main__':
    verify5()
    for n in (6,7,8): verify(n)
