#!/usr/bin/env python3
"""Independent exact F9 diagnostic for the Agent15 MSRD classification.
Elements i+3*j denote i+j*t, t^2=-1, i,j in F3.
Checks all coefficient triples and all monomial maps, and counts self-dual
representatives by actual Gram matrices, not by the analytical formulas.
"""
from itertools import product, permutations
from collections import Counter

def add(a,b):
    return (a%3+b%3)%3+3*((a//3+b//3)%3)
def mul(a,b):
    x,y=a%3,a//3; u,v=b%3,b//3
    return (x*u-y*v)%3+3*((x*v+y*u)%3)
def power(a,n):
    r=1
    while n:
        if n&1:r=mul(r,a)
        a=mul(a,a); n//=2
    return r
def neg(a):return mul(a,2)
def summ(xs):
    r=0
    for a in xs:r=add(r,a)
    return r
def norm(a):return power(a,4)
def det(vs):
    return summ(mul(2 if sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))%2 else 1,
                    mul(mul(vs[0][p[0]],vs[1][p[1]]),vs[2][p[2]])) for p in permutations(range(3)))
def make(a,b,c):
    return tuple(tuple(f(x) for x in range(9)) for f in (
        lambda x:(0,x,mul(a,power(x,3))),
        lambda x:(mul(b,power(x,3)),0,x),
        lambda x:(x,mul(c,power(x,3)),0)))
def point(v):
    r=power(next(x for x in v if x),7)
    return tuple(mul(r,x) for x in v)
def bases():return [(x,y) for x,y in product(range(1,9),repeat=2) if y not in (x,neg(x))]
B=bases(); assert len(B)==48
N=range(1,9)
# All 512 coefficient triples, literal cross-block point determinants.
valid=[]; checks=0
for abc in product(N,repeat=3):
    U=make(*abc)
    P=[set(point(v) for v in u[1:]) for u in U]
    assert all(len(p)==4 for p in P)
    ok=True
    for vs in product(*P):
        checks+=1
        if det(vs)==0:ok=False
    assert ok==(norm(mul(mul(*abc[:2]),abc[2]))==2)
    if ok:valid.append(abc)
assert len(valid)==256
# Symmetric representative.
a=4; assert norm(a)==2
U=make(a,a,a); ordered=tuple(frozenset(u) for u in U)
P=tuple(frozenset(point(v) for v in u[1:]) for u in U)
# All within-block pair and third-vector literal tests.
within_checks=0
for i in range(3):
    for x,y in B:
        for j in range(3):
            if i==j:continue
            for z in N:
                assert det((U[i][x],U[i][y],U[j][z]))
                within_checks+=1
# All invertible monomial linear and semilinear maps, exact subspace and point sets.
lin=Counter(); proj=Counter(); acts=[]
for frob in (1,3):
    for p in permutations(range(3)):
        for d in product(N,repeat=3):
            def apply(v):return tuple(mul(d[i],power(v[p[i]],frob)) for i in range(3))
            W=tuple(frozenset(apply(v) for v in u) for u in U)
            if set(W)==set(ordered):
                lin[(frob,'unordered')]+=1
                if W==ordered:lin[(frob,'ordered')]+=1
                if frob==1:
                    acts.append((p,d))
            # Projective scalar normalization eliminates duplicates.
            if d[0]!=1:continue
            Q=tuple(frozenset(point(apply(v)) for v in u[1:]) for u in U)
            if set(Q)==set(P):
                proj[(frob,'unordered')]+=1
                if Q==P:proj[(frob,'ordered')]+=1
assert lin=={(1,'unordered'):12,(1,'ordered'):2,(3,'unordered'):12,(3,'ordered'):2}
assert proj=={(1,'unordered'):96,(1,'ordered'):16,(3,'unordered'):96,(3,'ordered'):16}
# Diagonal orbit of the 256 admissible coefficient triples.
orb=set()
for d1,d2,d3 in product(N,repeat=3):
    orb.add((mul(mul(a,d3),power(d2,5)),mul(mul(a,d1),power(d3,5)),mul(mul(a,d2),power(d1,5))))
assert orb==set(valid)
# Exact Gram check for each of the 48^3 ordered block bases. Precompute block
# Gram matrices, then sum them. For two codes on this fixed tuple, the only
# duplicate generator bases are related by the ordered GL stabilizer {I,-I}.
G={}
for herm in (1,3):
    for i in range(3):
        G[herm,i]=[tuple(summ(mul(U[i][x][r],power(U[i][x][s],herm)) for x in (b,c))
                             for r in range(3) for s in range(3)) for b,c in B]
counts=Counter(); both=0
for ix in product(range(48),repeat=3):
    yes=[]
    for herm in (1,3):
        ok=all(summ(G[herm,i][ix[i]][j] for i in range(3))==0 for j in range(9))
        if ok:counts[herm]+=1
        yes.append(ok)
    both+=all(yes)
assert counts=={1:1024,3:1024} and both==0
print('F9 exact checks:',checks,'cross-block determinants;',within_checks,'within-block determinants')
print('admissible coefficient triples',len(valid),'one diagonal orbit',len(orb))
print('linear/semilinear vector stabilizers',dict(sorted(lin.items())))
print('projective/semilinear support stabilizers',dict(sorted(proj.items())))
print('basis tuples',48**3,'Euclidean/Hermitian Gram-zero',dict(counts),'both',both)
print('distinct Euclidean/Hermitian self-dual codes',counts[1]//2,counts[3]//2)
print('PASS')
