#!/usr/bin/env python3
"""Exhaustive AGL(2,3) check for the Hesse p=3 affine Galois model."""
from itertools import product
F=range(3); I=((1,0),(0,1)); ZERO=(0,0)
def add(a,b): return tuple((x+y)%3 for x,y in zip(a,b))
def mm(A,B):
    return tuple(tuple(sum(A[i][k]*B[k][j] for k in range(2))%3 for j in range(2)) for i in range(2))
def mv(A,x): return tuple(sum(A[i][j]*x[j] for j in range(2))%3 for i in range(2))
M=[tuple(tuple(row) for row in rows) for rows in product(product(F,repeat=2),repeat=2)]
def mi(A):
    for B in M:
        if mm(A,B)==I and mm(B,A)==I: return B
    return None
M=[A for A in M if mi(A) is not None]
def det(A): return (A[0][0]*A[1][1]-A[0][1]*A[1][0])%3
G=[(A,b) for A in M for b in product(F,repeat=2)]
def comp(g,h):
    A,b=g; B,d=h
    return mm(A,B),add(mv(A,d),b)
def power(g,n):
    out=(I,ZERO)
    for _ in range(n): out=comp(out,g)
    return out
def inv(g):
    A,b=g; Ai=mi(A)
    return Ai,tuple((-x)%3 for x in mv(Ai,b))
def act(g,x):
    A,b=g
    return add(mv(A,x),b)
ID=(I,ZERO)
O3=[g for g in G if g!=ID and power(g,3)==ID]
O2=[g for g in G if g!=ID and power(g,2)==ID]
Ws=set()
for g in O3:
    for h in O3:
        if g==h or comp(g,h)!=comp(h,g): continue
        W=frozenset(comp(power(g,i),power(h,j)) for i in range(3) for j in range(3))
        if len(W)==9: Ws.add(W)
P=list(product(F,repeat=2))
def orbit_sizes(W):
    unseen=set(P); sizes=[]
    while unseen:
        x=min(unseen); orb={act(g,x) for g in W}
        sizes.append(len(orb)); unseen-=orb
    return sorted(sizes)
valid=[W for W in Ws if orbit_sizes(W)==[3,3,3]]
pairs=[]
for W in valid:
    for c in O2:
        if det(c[0])!=2: continue
        ci=inv(c)
        for eps in (1,2):
            if all(comp(comp(c,w),ci)==(w if eps==1 else inv(w)) for w in W):
                pairs.append((W,c,eps))
unseen=set(pairs); classes=[]
while unseen:
    W,c,eps=min(unseen,key=lambda x:(len(x[0]),x[2],repr(x[1])))
    orb=set()
    for g in G:
        gi=inv(g)
        Wg=frozenset(comp(comp(g,w),gi) for w in W)
        cg=comp(comp(g,c),gi)
        orb.add((Wg,cg,eps))
    classes.append((eps,len(orb))); unseen-=orb
print(f"|AGL(2,3)|={len(G)}")
print(f"order-3 elements={len(O3)}; order-2 elements={len(O2)}")
print(f"elementary abelian order-9 subgroups={len(Ws)}")
print(f"three-orbit subgroups={len(valid)}")
print(f"admissible (W,c) pairs={len(pairs)}")
print(f"conjugacy classes (epsilon,size)={sorted(classes)}")
assert (len(G),len(Ws),len(valid),len(pairs),sorted(classes))==(432,13,4,36,[(2,36)])
