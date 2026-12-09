"""Exact rational replay of the finite algebra in cubic-walsh-lift-agent8.md."""
from fractions import Fraction as Q
from itertools import product, permutations
from collections import defaultdict
from math import prod

def comps(n,k):
    if k==1:
        yield (n,)
    else:
        for i in range(n+1):
            for r in comps(n-i,k-1):
                yield (i,)+r

def orbit(e):
    return tuple(sorted((tuple(sorted(e[:3])),tuple(sorted(e[3:6])))))+(e[6],)

U=[(1,)+s+(prod((1,)+s[:2]),) for s in product((-1,1),repeat=5) if prod(s)==1]
assert len(U)==16
O=defaultdict(list)
for e in comps(6,7):
    if all(prod(a**b for a,b in zip(u,e))==1 for u in U):
        O[orbit(e)].append(e)
keys=[
 ((0,0,0),(0,0,0),6),((0,0,0),(0,0,2),4),
 ((0,0,0),(0,0,4),2),((0,0,0),(0,0,6),0),
 ((0,0,0),(0,2,2),2),((0,0,0),(0,2,4),0),
 ((0,0,0),(1,1,1),3),((0,0,0),(1,1,3),1),
 ((0,0,0),(2,2,2),0),((0,0,2),(0,0,2),2),
 ((0,0,2),(0,0,4),0),((0,0,2),(0,2,2),0),
 ((0,0,2),(1,1,1),1),((1,1,1),(1,1,1),0)]
assert set(keys)==set(O)
mons=[O[k] for k in keys]
# Coefficient matrix in A,B,C,D,E,F,G, multiplied by eight.
B8=[
 [-24,2,-6,-4,-8,-2,0],[16,-2,6,4,4,2,0],
 [4,1,-3,-2,4,1,0],[-8,0,0,0,0,0,0],
 [-24,-2,-10,-4,-8,-2,0],[8,0,0,0,0,0,0],
 [0,8,0,0,0,0,0],[0,0,8,0,0,0,0],[0,0,0,8,0,0,0],
 [0,0,0,0,0,-4,0],[0,0,0,0,-4,0,0],
 [0,0,0,0,8,0,0],[0,0,0,0,0,8,0],[0,0,0,0,0,0,8]]
B=[[Q(i,8) for i in r] for r in B8]
def diff(e,js):
    e=list(e); a=1
    for j in js:
        a*=e[j]; e[j]-=1
        if not a: return 0,None
    return a,e
def row(v,js=()):
    out=[]
    for m in mons:
        s=0
        for e in m:
            a,d=diff(e,js)
            if a:s+=a*prod(x**k for x,k in zip(v,d))
        out.append(s)
    return out
def mul(r,M):
    return tuple(sum(a*b for a,b in zip(r,c)) for c in zip(*M))
def rank(A):
    A=[list(map(Q,r)) for r in A]; k=0
    for j in range(len(A[0])):
        i=next((i for i in range(k,len(A)) if A[i][j]),None)
        if i is None:continue
        A[i],A[k]=A[k],A[i]
        v=A[k][j]; A[k]=[x/v for x in A[k]]
        for i in range(k+1,len(A)):
            v=A[i][j]; A[i]=[x-v*y for x,y in zip(A[i],A[k])]
        k+=1
        if k==len(A):break
    return k
Z=[(1,1,0,0,0,0,0),(1,1,0,1,1,0,0),(1,0,0,1,0,0,1),(1,1,1,1,0,0,1)]
signed=set(U)|{tuple(-x for x in u) for u in U}
for z in Z:
    assert tuple(2*a-1 for a in z) in signed and z!=(1,)*7 and any(z)
R=[row(Z[i],(j,)) for i,j in [(0,0),(1,0),(2,0),(2,6),(3,0),(3,3),(3,6)]]
assert rank(R)==7 and rank(B)==7
assert all(mul(r,B)==(0,)*7 for r in R)
assert mul(row((1,)*7),B)==(0,0,0,0,8,2,1)
# Polynomial in a formal parameter s: coordinate entries are either constants or s.
def polyrow(v,js=()):
    # None denotes s.
    out=[[0]*7 for _ in mons]
    for i,m in enumerate(mons):
        for e in m:
            a,d=diff(e,js)
            if not a:continue
            k=sum(b for x,b in zip(v,d) if x is None)
            a*=prod(x**b for x,b in zip(v,d) if x is not None)
            out[i][k]+=a
    return [list(r) for r in zip(*out)]
def pcoef(v,js=(),M=B):
    return [mul(r,M) for r in polyrow(v,js)]
for w,sgn in [((1,0,0),-1),((1,1,1),3)]:
    # y=s*w, so replace 1's by None
    v=(1,1,0)+tuple(None if a else 0 for a in w)+(0,)
    r=pcoef(v)
    assert all(r[k]==(0,)*7 for k in range(4))
    assert r[4]==(0,0,0,0,sgn,0,0)
assert mul(row(Z[0],(2,2)),B)==(4,0,0,2,0,0,0)
assert mul(row(Z[0],(2,6)),B)==(0,0,2,0,0,0,0)
assert mul(row(Z[0],(6,6)),B)==(-4,0,-4,-2,0,0,0)
# E=0, D=-2A-C. Third derivative on the x1 line at z4.
M1=[
 [1,0,0,0,0],[0,1,0,0,0],[0,0,1,0,0],
 [-2,0,-1,0,0],[0,0,0,0,0],[0,0,0,1,0],[0,0,0,0,1]]
B1=[mul(r,M1) for r in B]
assert mul(row(Z[3],(0,0,0)),B1)==(-48,3,3,3,0)
# Further B=16A-C-F. Remaining parameters A,C,F,G.
M2=[[1,0,0,0],[16,-1,-1,0],[0,1,0,0],[0,0,1,0],[0,0,0,1]]
B2=[mul(r,M2) for r in B1]
v=(None,None,1,1,0,0,1)
assert all(r==(0,)*4 for r in pcoef(v,M=B2))
d=pcoef(v,(4,4),B2); o=pcoef(v,(4,5),B2); e=pcoef(v,(5,5),B2)
assert d==e and d[0]==(-16,0,0,0) and all(r==(0,)*4 for r in d[1:])
assert o[0]==(16,0,0,0) and o[2]==(0,0,2,1)
assert all(o[k]==(0,)*4 for k in (1,3,4,5,6))
assert mul(row((1,)*7),B2)==(0,0,2,1)
print("PASS: 16 lines, 14 invariant monomial orbits, seven independent gradient rows, exact coefficient identities, zero continuum and Hessian obstruction")
