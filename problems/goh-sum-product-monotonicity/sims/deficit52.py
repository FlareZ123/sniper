"""Exact, dependency-free reproduction for Agent 52's sum-product deficit."""
from itertools import combinations

A = {1, 3, 4}
B = {-13, -11, -10, -9, -8, -7, -6, -5, -4}
def add(X,Y):
    return {x+y for x in X for y in Y}
def mul(X,Y):
    return {x*y for x in X for y in Y}

D=add(A,B)
assert D == {-12,-10,-9,-8,-7,-6,-5,-4,-3,-2,-1,0}
assert mul(A,B) == {-52,-44,-40,-39,-36,-33,-32,-30,-28,-27,-24,-21,-20,-18,-16,-15,-13,-12,-11,-10,-9,-8,-7,-6,-5,-4}
assert mul(A,D) == {-48,-40,-36,-32,-30,-28,-27,-24,-21,-20,-18,-16,-15,-12,-10,-9,-8,-7,-6,-5,-4,-3,-2,-1,0}
for E, p, q in [({1},9,12),({3},9,12),({4},9,12),({1,3},18,19),({1,4},18,20),({3,4},17,20),(A,26,25)]:
    assert (len(mul(E,B)), len(mul(E,D))) == (p,q)

checked=0
for n in range(1,9):
    for W in combinations(range(-18,1),n):
        assert len(mul(A,W)) <= len(mul(A,add(A,W)))
        checked += 1
assert checked == sum(__import__('math').comb(19,n) for n in range(1,9))

for L in range(16):
    C={3**i*4**j for i in range(L+1) for j in range(L+1)}
    BL=add({100*c for c in C},B)
    assert min(BL)>0 and len(BL)==9*(L+1)**2
    P=mul(A,BL);Q=mul(A,add(A,BL))
    assert len(P)==26*L**2+54*L+27
    assert len(Q)==25*L**2+63*L+36
    fibers={}
    for k in mul(A,C):
        E=frozenset(a for a in A if k%a==0 and k//a in C)
        fibers[E]=fibers.get(E,0)+1
    assert fibers.get(frozenset(A),0)==L*L
    assert fibers.get(frozenset({1,3}),0)==L
    assert fibers.get(frozenset({1,4}),0)==L
    assert sum(v for e,v in fibers.items() if len(e)==1)==2*L+3
    assert sum(fibers.values())==L*L+4*L+3
    assert sum(v*len(mul(e,B)) for e,v in fibers.items())==len(P)
    assert sum(v*len(mul(e,D)) for e,v in fibers.items())==len(Q)
    if L>=10: assert len(P)>len(Q)
print(f"PASS: {checked} bounded B-subsets; literal witness; 16 exact amplification levels")
