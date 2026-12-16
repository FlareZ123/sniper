#!/usr/bin/env python3
"""Finite arithmetic certificate for a Leamer monoid with Delta={1,2,4}.
The unbounded-target proof is in delta-interval-counterexample-agent107.md.
No external dependency, numerical approximation, or guessed target cutoff.
"""
from math import inf
G=(25,27,35,37,47,57,67)
s,c,m=10,124,25
AP=(0,101,27,128,54,105,81,57,108,84,35,111,37,138,64,140,91,67,118,94,70,121,47,148,74)
# Compute literal generated membership through c+m-1; the consecutive block
# and closure under +m prove all larger membership.  The Apéry table also
# supplies a direct, independently checkable residue certificate.
g=[True]+[False]*(c+m-1)
for x in range(1,len(g)):
    g[x]=any(a<=x and g[x-a] for a in G)
assert not g[s] and not g[c-1] and all(g[c:])
assert tuple(next(x for x in range(r,c+m,m) if g[x]) for r in range(m))==AP
assert all(AP[r]%m==r for r in range(m))
assert all(AP[(r+t)%m]<=AP[r]+AP[t] for r in range(m) for t in range(m))
def member(x): return x>=0 and x>=AP[x%m]
def P(x): return x>0 and member(x) and member(x+s)
def H(x):
    if not P(x):return 0
    k=0
    while x+k*s<c:
        if not member(x+k*s):return k-1
        k+=1
    return inf
assert [(x,H(x)) for x in range(1,c) if 0<H(x)<inf]==[(25,1),(50,2),(60,1),(75,3),(85,2),(95,1)]
E=tuple(x for x in range(1,c+m) if P(x) and not any(P(a) and P(x-a) for a in range(1,x)))
assert E==(25,27,37,47,57,60,67,95,130,140)
# At x>=c+m the split m+(x-m) has infinite capacity. All starts and
# high atoms are therefore classified by this finite range.
R=[]
for x in range(1,c+m):
    h=H(x)
    if h<=1:continue
    d=max([1]+[H(a)+H(x-a) for a in range(1,x) if P(a) and P(x-a)])
    if d<h:
        assert h==inf, (x,h,d)
        R.append((x,d+1))
assert R==[(27,2),(37,2),(47,2),(57,2),(67,2),(100,5),(110,4),(120,3),(130,2),(140,2)]
good={p for p,q in R if q==2}
assert set(E)-good=={25,60,95}
# Every nonpure bad triple with a+b+c>=4 contains one of the six patterns;
# this follows directly from c>=2, or c=1 and b>=1 or a>=2, or c=0
# and b>=3 or b=2,a>=1 or b=1,a>=3.  No finite cutoff on counts is used.
repl=[((0,0,2),[47,27,27,27,25,37]),((0,1,1),[37,27,27,27,37]),
      ((2,0,1),[27,27,27,27,37]),((1,2,0),[27,27,27,27,37]),
      ((0,3,0),[37,27,27,27,25,37]),((3,1,0),[27,27,27,27,27])]
for (a,b,d),L in repl:
    assert 25*a+60*b+95*d==sum(L) and len(L)>=a+b+d-1
    assert set(L)<=set(E) and any(p in good for p in L)
assert 7*25==67+4*27
assert [(p,q) for p,q in R if q==2 and p<=50]==[(27,2),(37,2),(47,2)]
assert [p for p in range(25,49) if P(p)]==[25,27,37,47]
assert [[(p,q) for p,q in R if P(x-p)] for x in (100,125,150)]==[[],[(100,5)],[(100,5)]]
# Independent literal finite length computation at the explicit witnesses.
def atom(x,n):
    if n==1:return P(x)
    return any(x==p and n>=q for p,q in R)
X,N=175,7
A=[(p,q) for p in range(1,X+1) for q in range(1,N+1) if atom(p,q)]
L=[[set() for _ in range(N+1)] for _ in range(X+1)];L[0][0]={0}
for x in range(1,X+1):
    for n in range(1,N+1):
        for p,q in A:
            if p<=x and q<=n:L[x][n].update(t+1 for t in L[x-p][n-q])
assert L[81][3]=={2,3}
assert L[150][6]=={2,6}
assert L[175][7]=={2,3,4,5,7}
print('PASS: exact Apéry, conductor, start generators, full atom rays, six replacements, exceptional divisors, three witness length sets')
