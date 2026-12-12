#!/usr/bin/env python3
"""Exact all-length two-row residue response, credit >=4.
A group is normalized by an arbitrary feasible residue. All groups with
>=3 stubs have nontrivial masks. Truncating each count at 3 preserves the
mask; if both counts >=3 that group already gives the full even subgroup.
Thus no nonfull state loses cross credit by this truncation.
"""
from itertools import product

def add(a,b): return ((a[0]+b[0])%4,(a[1]+b[1])%4)
def sub(a,b): return ((a[0]-b[0])%4,(a[1]-b[1])%4)
def sm(A,B): return frozenset(add(a,b) for a in A for b in B)
Z=frozenset({(0,0)})
E=frozenset((a,b) for a,b in product(range(4),repeat=2) if (a+b)%2==0)
Kp=frozenset((a,a) for a in range(4))
Km=frozenset((a,-a%4) for a in range(4))
G=[]
for a,b in product(range(4),repeat=2):
    if a+b==0: continue
    for p in (0,1):
        A=frozenset((i,j) for i in range(a+1) for j in range(b+1) if (i+j)%2==p)
        t=(0,0) if not p else ((1,0) if a else (0,1))
        assert t in A
        A=frozenset(sub(x,t) for x in A)
        assert A<=E and (0,0) in A
        if a+b>=3: assert len(A)>1
        G.append(((a,b,p),A,min(a,b)))
# Full states can be retained or discarded; retain for a simple fixed point.
Q=[(Z,0,False)]
seen=set(Q)
for M,c,rich in Q:
    for (a,b,p),A,k in G:
        t=(sm(M,A),min(5,c+k),rich or a+b>=3)
        if t not in seen: seen.add(t); Q.append(t)
assert all(M in (E,Kp,Km) or len(M)==7 for M,c,r in Q if c>=4)
assert all(M==E for M,c,r in Q if c>=5 and r)
# A nonneutral mask contained in a signed cyclic subgroup must be one
# cross pair of the matching sign. Neutral masks have zero cross credit.
for g,A,k in G:
    if A==Z: assert k==0
    elif A<=Kp: assert g==(1,1,0)
    elif A<=Km: assert g==(1,1,1)
# Size seven implies a trivial translation stabilizer, so every nonneutral
# addition must strictly increase the response (earlier periods persist).
# Sorted sequences suffice, and have length <=6. Enumerate them all.
H=[(g,A,k) for g,A,k in G if A!=Z]
out=set()
def visit(M,c,seq,j):
    if len(M)==7:
        if c>=4: out.add(tuple(seq))
        return
    for i in range(j,len(H)):
        g,A,k=H[i]
        T=sm(M,A)
        if len(M)<len(T)<8: visit(T,c+k,seq+[g],i)
visit(Z,0,[],0)
assert out=={
    ((1,1,0),(1,1,0),(1,1,1),(1,1,1)),
    ((1,1,0),(1,1,1),(2,2,1)),
    ((2,2,1),(2,2,1)),
}
print('all-length states',len(Q),'credit-four nonfull sizes',sorted({len(M) for M,c,r in Q if c>=4 and M!=E}))
print('size-seven nonneutral multisets:',sorted(out))

# Three-active path cut. Use parity-preserving truncation 0..4 and
# cap 2 on cross credit. Track whether a >=3 or >=4 group occurs.
def shore_masks(forbid_three,rich_threshold):
    groups=[]
    for a,b in product(range(5),repeat=2):
        if a+b<2 or (forbid_three and a+b==3): continue
        for p in (0,1):
            X=frozenset((i,j) for i in range(min(3,a)+1) for j in range(min(3,b)+1) if (i+j)%2==p)
            t=min(X)
            X=frozenset(sub(x,t) for x in X)
            groups.append((X,min(2,a,b),(a%2,b%2),a+b>=rich_threshold))
    Q=[(Z,0,(0,0),False)];seen=set(Q)
    for M,c,p,r in Q:
        for X,k,q,s in groups:
            y=(sm(M,X),min(2,c+k),(p[0]^q[0],p[1]^q[1]),r or s)
            if y not in seen:seen.add(y);Q.append(y)
    # Row 0 has two active cut edges; row 1 has one. Full degree odd.
    return {M for M,c,p,r in Q if c==2 and p==(1,0) and r}
A=shore_masks(True,4)
B=shore_masks(False,3)
assert (len(A),len(B))==(4,11)
E4=frozenset(x for x in product(range(4),repeat=4) if sum(x)%2==0)
# Crossing graph path A1--B0--A0--B1. Common high phase.
S=frozenset(((x+y+2*h)%4,(z+2*h)%4,(x+z+2*h)%4,(y+2*h)%4) for x,y,z,h in product(range(2),repeat=4))
for M,N in product(A,B):
    T=frozenset(tuple((i+j)%4 for i,j in zip(a+b,s)) for a,b,s in product(M,N,S))
    assert T==E4
print('three-active path:',len(A)*len(B),'complete shore-mask pairs')
