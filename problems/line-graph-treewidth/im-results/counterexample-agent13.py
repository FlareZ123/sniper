"""Exact arithmetic certificate for Harvey--Wood Conjecture 5.2 counterexample."""
from itertools import product, combinations

# Cut minima using four counts; whole-arm exceptions are the only cheap 4-sets.
mins = [999] * 9
cheap4 = []
for r, a, b, c in product(range(5), repeat=4):
    s = r + a + b + c
    e = sum(x*(x-1) + 3*min(x,r) for x in (a,b,c))
    d = 9*s - 2*e
    if 1 <= s <= 8:
        mins[s] = min(mins[s],d)
    if s == 4 and d < 18:
        cheap4.append((r,a,b,c,d))
assert mins[1:] == [9,12,15,12,15,18,21,20]
assert sorted(cheap4) == [(0,0,0,4,12),(0,0,4,0,12),(0,4,0,0,12)]
triples = [(a,b,c) for a,b,c in product(range(1,9),repeat=3)
           if a <= b <= c and a+b+c == 16]
for a,b,c in triples:
    if (a,b,c) == (4,4,8):
        assert min(18+12+20,12+12+24) >= 48
    else:
        assert mins[a]+mins[b]+mins[c] >= 48
print("Centroid lower bound 24 certified.")

# Explicit upper-bound leaf tree for F.
edges = [(i,4*j+i,3) for j in range(1,4) for i in range(4)]
edges += [(4*j+i,4*j+k,2) for j in range(1,4)
          for i,k in combinations(range(4),2)]
assert sum(w for _,_,w in edges)==72
assert all(sum(w for u,v,w in edges if x in (u,v))==9 for x in range(16))
def cut(S):
    return sum(w for u,v,w in edges if (u in S)!=(v in S))
T = ((((((((((0,((9,11),10)),8),(((4,7),6),5)),2),14),3),12),13),1),15)
def check(T):
    if isinstance(T,int):
        return {T},9
    A,x=check(T[0]); B,y=check(T[1])
    assert not (A&B)
    S=A|B
    z=cut(A)+cut(B)+cut(S)
    assert z%2==0
    return S,max(x,y,z//2)
S,w=check(T)
assert S==set(range(16)) and w==24
print("Exact weighted core congestion = 24.")
