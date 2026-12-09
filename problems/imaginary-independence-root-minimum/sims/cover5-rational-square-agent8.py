#!/usr/bin/env python3
"""Exact all-orders exclusion of rational-square imaginary roots with cover <=5."""
from math import comb,isqrt
from itertools import combinations
from collections import Counter
L=1<<40
D=256
INF=D+1
T=(1989,4142,6682,10000,14966,24142,50273)

def ceil_sqrt(n,d):
    z=isqrt(n//d)
    return z+(z*z*d<n)

def tables(k,h):
    # Coordinates of x^s/(1+x)^a in basis (1,x), x^2=-1/h.
    directions=[(10000,0)]+[(10000,sgn*isqrt(t*t//h)) for t in T for sgn in (-1,1)]
    tab=[None]
    for s in range(1,k+1):
        q=s//2; den=h**q; a,b=((-1)**q,0) if s%2==0 else (0,(-1)**q)
        V=[]
        for j in range(D+1):
            V.append(tuple(L*(u*a+v*b)//den for u,v in directions))
            a,b,den=h*a+b,h*(b-a),den*(h+1)
        # For j>=INF, Cauchy-Schwarz in real/imaginary coordinates:
        # |u a+v b|^2 <= (u^2+h v^2)*h^(-s)*(h/(h+1))^j.
        V.append(tuple(-ceil_sqrt(L*L*(u*u+h*v*v)*h**INF,h**s*(h+1)**INF) for u,v in directions))
        levels=[V]
        while 2**len(levels)<=len(V):
            p=levels[-1];off=2**(len(levels)-1)
            levels.append([tuple(min(a,b) for a,b in zip(p[j],p[j+off])) for j in range(len(p)-off)])
        tab.append(levels)
    return directions,tab

def check(k,h):
    dirs,tab=tables(k,h);n=len(dirs)
    subsets=[s for j in range(1,k+1) for s in combinations(range(k),j)]
    stack=[((1,)*k,(INF,)*k)];nodes=0;survivors=[];leading=0;separated=0
    while stack:
        lo,hi=stack.pop();nodes+=1
        # Number of maximum independent sets: only tight independent S contribute.
        if 1+sum(comb(sum(d<=s for d in lo),s) for s in range(1,k+1))<h:
            leading+=1;continue
        w=[u*L for u,v in dirs]
        for S in subsets:
            s=len(S);a=max(s,lo[S[-1]]);b=min(INF,sum(hi[i] for i in S))
            if a>b:
                # No feasible union for this S; it cannot be independent.
                assert s>=2
                continue
            j=(b-a+1).bit_length()-1
            p=tab[s][j];l,r=p[a],p[b-(1<<j)+1]
            for i in range(n):w[i]+=min(l[i],r[i]) if s==1 else min(0,l[i],r[i])
        if max(w)>0:
            separated+=1;continue
        if lo==hi:
            survivors.append(lo);continue
        j=max(range(k),key=lambda j:hi[j]-lo[j]);mid=(lo[j]+hi[j])//2
        a=list(hi);a[j]=mid
        for i in range(j-1,-1,-1):a[i]=min(a[i],a[i+1])
        b=list(lo);b[j]=mid+1
        for i in range(j+1,k):b[i]=max(b[i],b[i-1])
        if all(x<=y for x,y in zip(lo,a)):stack.append((lo,tuple(a)))
        if all(x<=y for x,y in zip(b,hi)):stack.append((tuple(b),hi))
    print(k,h,nodes,leading,separated,len(survivors),flush=True)
    return survivors

def eval_poly(p,h):
    # h^floor(degree/2) times the two rational residue coordinates.
    m=(len(p)-1)//2
    return tuple(sum(p[j]*(-1)**(j//2)*h**(m-j//2) for j in range(e,len(p),2)) for e in (0,1))

def exceptional(d):
    assert len(d)==5
    if d==(5,)*5:
        # Only the full 5-set can be tight, and must be. Thus C independent,
        # all five N(c) equal; graph K5,5 after deleting isolates.
        p=[2*comb(5,j)-(j==0) for j in range(6)]
        assert eval_poly(p,2)!=(0,0)
        return 'K5,5'
    assert d[0]==1 and min(d[1:])>=6 and max(d)<INF
    if max(d)>=7:
        # Only empty set and singleton c are tight; no independent S has a=s+1.
        # Top two coefficients are 2 and 2r-1, violating even divisibility.
        return 'odd next coefficient'
    assert d==(1,6,6,6,6)
    # Only the full cover can have union size |S|+1. It must do so to
    # repair the odd coefficient, forcing independent C and identical
    # 6-neighborhoods for four vertices, containing the degree-one neighbor.
    # Count by independent sets of C: choose j of four high vertices and
    # optionally low vertex; when j>0 their union is all 6 A vertices.
    p=[0]*7
    for j in range(7):p[j]+=comb(6,j)
    for j in range(6):p[j+1]+=comb(5,j)
    for j in range(1,5):p[j]+=comb(4,j);p[j+1]+=comb(4,j)
    assert eval_poly(p,2)!=(0,0)
    return 'K4,6 plus leaf'

if __name__=='__main__':
    exc=Counter()
    for k in range(1,6):
        for h in range(2,2**k+1):
            S=check(k,h)
            if S:
                assert k==5 and h==2,(k,h,S)
                for d in S:exc[exceptional(d)]+=1
                print('residual degree tuples:',sorted(S))
    print('exception counts',dict(exc))
    print('PASS: no rational-square nonzero imaginary root with cover <=5, h>=2')
