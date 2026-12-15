"""Exact finite corroboration for the odd-prime rank theorem; no solver."""
from itertools import product, combinations

def add(a,b,p,r):
    z=0; d=1
    for _ in range(r):
        z+=((a%p+b%p)%p)*d; a//=p;b//=p;d*=p
    return z

def neg(a,p,r):
    z=0;d=1
    for _ in range(r):
        z+=(-a%p)*d;a//=p;d*=p
    return z

def diffs(A,p,r):
    return {add(a,b,p,r) for a in A for b in [neg(x,p,r) for x in A]}

def independent(A,B,p,r):
    return diffs(A,p,r)&diffs(B,p,r)=={0}

def maximal(A,B,p,r):
    D=diffs(A,p,r)
    return D&diffs(B,p,r)=={0} and len({add(x,y,p,r) for x in D for y in B})==p**r

def enc(x,y,p): return x%p+p*(y%p)
def torus(p,q):
    return {enc(a+2*b,a-b,p) for a in range(-q,q+1) for b in range(-q,q+1) if abs(a+b)<=q}

def root_dirs(p): return {enc(x,y,p) for x,y in ((1,0),(-1,0),(0,1),(0,-1),(1,-1),(-1,1))}

for p in (5,11,17,23,29,41,47):
    q=(p-2)//3
    T=torus(p,q)
    alpha=3*q*q+3*q+1
    V=set(range(p*p));S=root_dirs(p)
    assert len(T)==alpha and V-diffs(T,p,2)==S
    A=T-{enc(q-i+2*i,q-i-i,p) for i in range(1,q+1)}
    assert len(A)==alpha-q
    v=enc(1,2,p)
    assert V-diffs(A,p,2)==S|{v,neg(v,p,2)}
    assert maximal(A,[0,v],p,2) and independent(A,[0,1,p],p,2)
    if p>=11:
        s=[z%2 for z in range(p-1)]+[p]
        I=set(range(2,p))
        delta=[{add(s[(z+d)%p],neg(s[z],p,2),p,2) for z in I if (z+d)%p in I} for d in range(p)]
        for d in range(p):
            shifts=delta[d]|delta[(d-1)%p]
            assert any(diffs(B,p,2)-{0}<=S for B in combinations(shifts,3))
        assert all(add(s[(z+1)%p],neg(s[z],p,2),p,2) in S for z in range(p))
        assert (p-2)*alpha<=q*p*p+1
    print("hexagon, deletion and rank-three shift coverage",p,alpha)

# Literal low-band padding seeds; endpoints tested by exact difference and coverage.
seeds=[
(7,[15,3,46,21,0,12,32,29],[0,3,9,12,15,18,21,24,29,32,37,40,43,46]),
(11,[67,79,94,39,109,97,0,70,51,22,57,103,34,60,30,20,42,12,106,112,15,3,82],[0,3,6,20,12,15,30,22,25,39,42,34,48,51,54,57,60,63,67,70,73,79,82,85,94,97,89,103,106,109,112,115,118])]
for p,A,M in seeds:
    assert set(A)<=set(M) and len(set(A))==len(A) and len(set(M))==len(M)
    assert maximal(A,[0,p],p,2)
    assert independent(M,[0,p],p,2) and independent(M,[0,1,2],p,2)
    print("literal planar seed",p,len(A),len(M))
A=[0,3,5,8,12,17,20,25,29,32,34,37,41,46,50,54,55,58,63,67,70,72,75,79,84,87,88,91,93,96,100,105,108,112,117,120]
for k in (34,35,36):
    B=A[36-k:]
    assert len(B)==k and maximal(B,[0,44],11,2) and independent(B,[0,1,11],11,2)
T=[0,2,8,11,14,17,24];s=[0,1,2,1,5]
M=[add(x,y,5,2)+25*z for z,y in enumerate(s) for x in T]
A=[11,24,26,34,37,54,63,61,95,113,119]
assert set(A)<=set(M) and len(set(M))==35
assert maximal(A,[0,25],5,3) and independent(M,[0,25],5,3) and independent(M,[0,1,5],5,3)
print("literal p=11 upper-band and p=5 rank-three seeds")

# Directly replay the previously kernel-checked Agent14 small-rank cases.
prior=[
(5,2,[0,5,6,13,14,22],[11,21,23],[1,15]),
(5,3,[0,16,25,36,72,87,119],[28,32,35,45,75,77,98,105,108,112],[0,6,13,18,44,48,52,78,85]),
(5,3,[0,8,12,57,61,64,66,118],[15,45,52,58,75,85,102],[19,20,28,39,62,63,79,102]),
(5,3,[0,21,29,55,62,75,85,89,99],[16,21,54,88,106],[3,30,65,70,113,118]),
(5,3,[0,33,40,64,69,94,107,111,112,124],[19,27,56,77,112],[33,36,62,65,68,78])]
for p,r,A,B,C in prior:
    assert len(B)!=len(C) and maximal(A,B,p,r) and maximal(A,C,p,r)
print("prior A14 witnesses replayed")
print("ODD-PRIME FINITE CORROBORATION PASS")
