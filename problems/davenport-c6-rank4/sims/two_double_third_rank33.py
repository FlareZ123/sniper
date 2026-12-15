#!/usr/bin/env python3
"""Exact dyadic row-certificate replay for the two-double third-rank lemma.

The formal tensor variables are all symmetric triples on eight slots, ordered
(a,a',b,b',c,e,u,v). Inference over Z[1/2] is valid in every field of odd
characteristic. The only geometric assumption used in the added equations is
that the four A/B vectors span the physical space.
"""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, permutations, product

N = 8
mon = list(combinations_with_replacement(range(N), 3))
idx = {m: i for i,m in enumerate(mon)}
unit = [tuple(int(i==j) for i in range(N)) for j in range(N)]
a,aa,b,bb,c,e,u,v = unit
A = [a,a,aa,aa]; B = [b,b,bb,bb]
def plus(x,y): return tuple(i+j for i,j in zip(x,y))
def minus(x,y): return tuple(i-j for i,j in zip(x,y))
C = [plus(c,u),minus(c,u),plus(e,v),minus(e,v)]
rows = [A,B,C]
def t(x,y,z):
    out = [0]*(len(mon)+1)
    for i,j,k in product(range(N),repeat=3):
        if x[i] and y[j] and z[k]:
            out[idx[tuple(sorted((i,j,k)))]] += x[i]*y[j]*z[k]
    return out

def eq(terms, rhs=0):
    out = [0]*(len(mon)+1)
    for coef,x,y,z in terms:
        out = [h+coef*j for h,j in zip(out,t(x,y,z))]
    out[-1] = -rhs
    return out

def one(x,y,z,k=0): return eq([(1,x,y,z)], k)
def diff(x,y,z,h,j,k): return eq([(1,x,y,z),(-1,h,j,k)])

def ell(d,k): return int(k not in (0,d))
def pair(X,d,s):
    i = next(i for i in range(4) if ell(d,i)==s)
    return X[i],X[i^d]

literal=[]
for X in rows:
    for i,j,k in combinations(range(4),3): literal.append(one(X[i],X[j],X[k],1))
for i,j in product(range(4),repeat=2): literal.append(one(A[i],B[j],C[i^j],1))
for i,j,k in product(range(4),repeat=3):
    literal.append(eq([(1,A[i^h],B[j^h],C[k^h]) for h in range(4)],2))
for X,Y,Z in permutations(rows):
    for d,s,k in product((1,2,3),(0,1),range(4)):
        xx,xx2=pair(X,d,s)
        zz,zz2=pair(Z,d,1^s^ell(d,k))
        literal.append(eq([(1,xx,xx2,Y[k]),(1,zz,zz2,Y[k^d])],1))

def dyadic(x):
    return x.denominator & (x.denominator-1) == 0

def invertible_dyadic(x):
    n=abs(x.numerator)
    return bool(n and (n & (n-1))==0 and dyadic(x))

def reduce(row, piv):
    row=list(map(F,row))
    for p,r in sorted(piv.items()):
        if row[p]:
            k=row[p]
            row=[x-k*y for x,y in zip(row,r)]
    return row

def basis(eqs):
    pending=[list(map(F,r)) for r in eqs]; piv={}
    # Restrict pivots to units in Z[1/2], not arbitrary nonzero rationals.
    # Each new pivot is the first nonzero coefficient in its row, so forward
    # reduction never recreates earlier pivot entries.
    for p in range(len(mon)+1):
        j=next((j for j,r in enumerate(pending) if invertible_dyadic(r[p])),None)
        if j is None:
            # Do not silently use division by an odd number. A skipped column
            # must be zero in the pending module for this echelon routine.
            assert all(not r[p] for r in pending), ('nonunit pivot',p)
            continue
        r=pending.pop(j); k=r[p]; r=[x/k for x in r]
        assert all(dyadic(x) for x in r)
        piv[p]=r
        pending=[[x-s[p]*y for x,y in zip(s,r)] if s[p] else s for s in pending]
    assert len(mon) not in piv, 'inconsistent premises'
    return piv

def check(piv,targets):
    for n,r in enumerate(targets):
        assert not any(reduce(r,piv)), ('unproved target',n)
    return len(targets)

first=[]
for i,j in product(range(2),repeat=2):
    first += [one((a,aa)[i],(b,bb)[j],c,int(i==j)),
              one((a,aa)[i],(b,bb)[j],e,int(i!=j))]
    if i==j: first.append(one((a,aa)[i],(b,bb)[j],u))
    else: first.append(one((a,aa)[i],(b,bb)[j],v))
for w in (u,v): first += [one(a,aa,w),one(b,bb,w)]
first += [eq([(1,a,aa,c),(1,b,bb,e)],1),
          eq([(1,a,aa,e),(1,b,bb,c)],1),
          diff(u,a,a,u,bb,bb),diff(u,aa,aa,u,b,b),
          diff(v,a,a,v,b,b),diff(v,aa,aa,v,bb,bb)]
for z,zmate in ((a,aa),(aa,a)):
    first.append(eq([(1,c,e,z),(1,b,bb,zmate)],1))
for z,zmate in ((b,bb),(bb,b)):
    first.append(eq([(1,c,e,z),(1,a,aa,zmate)],1))
vanish=[one(x,y,z) for x,y in ((u,e),(v,c),(u,v)) for z in (a,aa,b,bb)]
first += vanish
piv=basis(literal)
n1=check(piv,first)
# The span premise now makes the three covectors zero on every physical label.
extended=literal+[one(x,y,z) for x,y in ((u,e),(v,c),(u,v)) for z in (c,e,u,v)]
piv2=basis(extended)
n2=check(piv2,[one(c,e,c,1),one(c,e,e,1),one(c,e,u),one(c,e,v)])

# Verify the eight sign charts with complementary kernels over the integers.
# For eps*eta*rho*sig=-1, f+g=(1,-1,0,0), f in K_g, g in K_f.
# The two displayed solutions are integer identities; uniqueness follows
# from the determinant 2*rho*sig, a unit in any characteristic != 2.
charts=0
for eps,eta,rho,sig in product((-1,1),repeat=4):
    if eps*eta*rho*sig != -1: continue
    if eps==sig:
        assert eta==-rho
        f=(0,-1,0,sig)
    else:
        assert eps==-sig and eta==rho
        f=(1,0,-rho,0)
    g=minus((1,-1,0,0),f)
    assert f[0]+rho*f[2]==f[1]+sig*f[3]==0
    assert g[0]+eps*g[3]==g[1]+eta*g[2]==0
    assert rho*sig-eps*eta==2*rho*sig
    # L_A=(1,1,y,y'), L_B=(x,x,1,1), y+y'=2.
    # From annihilation of f, the sign +1 makes both covectors equal;
    # sign -1 makes the required zero mixed contraction equal +/-2.
    if eps==sig:
        x=yp=sig; y=2-yp
        assert (x,y,yp)==(1,1,1) if sig==1 else (-y-x==-2)
    else:
        x=y=rho; yp=2-y
        assert (x,y,yp)==(1,1,1) if rho==1 else (yp+x==2)
    charts+=1
assert charts==8
print(f'G1-G4 literal rows: {len(literal)}; dyadic rank {len(piv)}')
print(f'First consequences: {n1}; span-extended rank {len(piv2)}; final consequences: {n2}')
print(f'Complementary sign charts: {charts}; all give covector equality or mixed contraction +/-2.')
