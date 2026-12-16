#!/usr/bin/env python3
"""Exact local colored-shadow bound for alpha=6, no optimizer or float tests.
Uses FFK/Frohmader and the checked 19-vertex classification of Agent 4.
See golden-alpha6-local-shadow-agent105.md for the mathematical argument.
"""
from bisect import bisect_left
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations
from math import comb,isqrt
from pathlib import Path
from subprocess import check_call,check_output
from tempfile import TemporaryDirectory

MAX=969

def cap(r,k,M):
    C=[0]; j=k-1
    while len(C)<=M:
        for x in sorted(combinations(range(j),k-1),key=lambda a:sum(1<<i for i in a)):
            x=x+(j,); s={i%r for i in x}
            if len(s)!=k: continue
            C.append(C[-1]+sum(i%r not in s for i in range(x[0])))
            if len(C)>M: return C
        j+=1

C={r:cap(r,r-1,3000) for r in (4,5,6)}
assert all(c[-1]>=MAX for c in C.values())
L={r:[bisect_left(c,b) for b in range(MAX+1)] for r,c in C.items()}
# B[r][b] lower-bounds (r-1)-cliques if the r-clique support has >=3r+1 vertices.
B={r:[min((L[r-1][d]+L[r][b-d] for d in range(1,r*b//(3*r+1)+1)),default=10**9)
      for b in range(MAX+1)] for r in (5,6)}
assert (B[5][243],B[6][729])==(409,1463)
# On <=3r vertices, the balanced graph has 3^r r-cliques; all other graphs
# have at most 3^r-3^(r-2), by the reverse-symmetrization gap lemma.
for r,gap,top in ((5,216,243),(6,648,729)):
    for b in range(gap+1,top): L[r][b]=max(L[r][b],B[r][b])
P={1}
for _ in range(5): P={d*x for d in P for x in (1,2,3)}
P.add(0)

A={3:F(5196152,10**6),4:F(-14911689,10**6),5:F(32387016,10**6),6:F(-59859945,10**6)}
def hull(e,c,upper=False):
    S=10**14; z=isqrt(e*S*S); lo=F(z,S); hi=F(z+(z*z<e*S*S),S)
    return sum(a*c[k]/(e**(k//2)*((lo if ((a>=0)==upper) else hi) if k%2 else 1))
               for k,a in A.items())
def lower_hull(b,n): return hull(b+3,{3:3*n,4:3*b+1,5:n,6:b})
for r in range(2,7): assert hull(comb(r,2),{k:comb(r,k) for k in range(3,7)},True)<=1
assert C[6][1729]==867 and C[6][1730]==869 and C[6][1862]==969
for b in range(1,868): assert lower_hull(b,bisect_left(C[6],b))>1
for b in range(1,869): assert lower_hull(b,1730)>1

def allowed(b,n):
    """Necessary local degree d=c6(v), p=c5(v); flag rigid balanced 15-link."""
    out={}
    for d in range(1,b+1):
        for p in range(L[5][d],n-L[6][b-d]+1):
            # Residual balanced core if b-d=729 and its 5-shadow is <1463.
            if b-d==729 and n-p<B[6][729] and not any(k<=d<=k+n-p-1458 for k in P): continue
            regular=d==243 and p<B[5][243]
            out.setdefault((d,regular),p)
    return out

def lower(points):
    h=[]
    for x,y in sorted(points.items()):
        while len(h)>=2 and (h[-1][0]-h[-2][0])*(y-h[-1][1]) <= (h[-1][1]-h[-2][1])*(x-h[-1][0]): h.pop()
        h.append((x,y))
    return h

def mincost(h,k,s):
    if k==0: return F(0) if s==0 else None
    if not h or s<k*h[0][0] or s>k*h[-1][0]: return None
    for (a,b),(c,d) in zip(h,h[1:]):
        if s<=k*c: return F(k*b*(c-a)+(s-k*a)*(d-b),c-a)
    return F(k*h[-1][1])

with TemporaryDirectory() as tmp:
    exe=Path(tmp)/'core-extension'
    src=Path(__file__).with_name('golden_alpha6_core_extension_agent105.cpp')
    check_call(['g++','-O3','-std=c++17',str(src),'-o',str(exe)])
    raw=check_output([str(exe),'1','240','410'],text=True)
EXT={}
for line in raw.splitlines():
    t,m,q=[int(x.split('=')[1]) for x in line.split()]
    assert (m,t) not in EXT
    EXT[m,t]=q
assert set(EXT)=={(m,t) for m in (1,2,3) for t in range(1,241)}

def exclude(b,n):
    a=allowed(b,n)
    if not a: return 'no local'
    # Zykov <=18 vertices; Agent4 exact 19-vertex classification for b>=869.
    mmin=19 if b<869 or b==891 else 20
    mmax=6*b//min(d for d,r in a)
    if mmax<mmin: return 'support'
    if mmax>21: return None
    reg=a.get((243,True)); h=lower({d:p for (d,r),p in a.items() if not r})
    for m in range(mmin,mmax+1):
        for k in range(m+1):
            R=m-k
            if R and reg is None: continue
            cost=mincost(h,k,6*b-243*R)
            if cost is None or cost+(R*reg if R else 0)>5*n: continue
            # With <=11 nonrigid vertices, a rigid v has >=4 rigid high neighbors,
            # so two lie in different link parts. Three rigid vertices force Q18.
            if k>=12: return None
            if EXT[m-18,b-729]<=n-1458: return None
    return 'regular-core'

old=L[6][:]; stats=defaultdict(int)
for b in range(730,970):
    n=L[6][b]
    while n<=1862 and n<=old[b]+35:
        why=exclude(b,n)
        if why is None: break
        stats[why]+=1; n+=1
    L[6][b]=n
print('excluded shadow rows',dict(stats))
assert [L[6][b] for b in range(869,874)]==[1734,1734,1736,1737,1738]
assert all(L[6][b]>=1863 for b in range(965,970))
for n in range(1730,1734):
    assert not [b for b in range(869,C[6][n]+1) if L[6][b]<=n and lower_hull(b,n)<=1]
assert [b for b in range(869,C[6][1734]+1) if L[6][b]<=1734 and lower_hull(b,1734)<=1]==[870]
print('PASS: alpha-six n >= 1734; if n <= 1862 then 869 <= c6 <= 964')
print('first open arithmetic row: (n,c6)=(1734,870)')
