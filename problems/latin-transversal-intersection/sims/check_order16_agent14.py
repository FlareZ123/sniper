"""Agent14 exact order-16 certificate and two-bit filler arithmetic."""
from itertools import product
n = 16
D = [
 [4,1,3,4,4,1,4,4,1,4,2,4,2,4,2,4],
 [2,3,1,2,2,3,1,2,2,2,3,1,3,1,3,1],
 [0,-2,-1,0,-2,0,-2,0,-2,-1,-1,1,-2,-2,-1,-1],
 [-3,-1,1,-2,-2,0,0,-3,-1,-1,0,-2,0,-2,0,0],
 [-3,-1,-4,-4,-2,-4,-3,-3,0,-4,-4,-4,-3,-1,-4,-4],
] + [[0]*n for _ in range(n-5)]
T = [
 [3,1,0,2,8,4,7,10,12,6,9,5,14,11,13,15],
 [13,5,11,15,8,14,1,9,3,4,0,10,12,2,6,7],
 [6,5,11,2,13,14,12,0,3,4,7,10,8,15,1,9],
]
special = [(2,11),(3,2),(4,8)]
S = set(range(n))
L = [[(r+c+D[r][c])%n for c in range(n)] for r in range(n)]
for c in range(n):
    assert {r+D[r][c] for r in range(5)} == set(range(5))
for r in range(n):
    assert {(c+D[r][c])%n for c in range(n)} == S
assert all(set(row)==S for row in L)
assert all({L[r][c] for r in S}==S for c in S)
assert (sum(map(min,D)),sum(map(max,D)))==(-7,9)
assert [D[r][c]-max(D[r][j] for j in S-{c}) for r,c in special]==[1,1,1]
for j,t in enumerate(T):
    assert len(t)==n and set(t)==S
    assert {L[r][c] for r,c in enumerate(t)}==S
    assert sum(D[r][c] for r,c in enumerate(t))==8
    assert [(t[r]==c) for r,c in special]==[i!=j for i in range(3)]
assert not set.intersection(*(set(enumerate(t)) for t in T))
print("PASS: order 16, exact Latin square, extrema (-7,9), gaps 1,1,1, three witnesses, no common entry")
def syms(p):
    return {r+y+4*(y%2)+(2 if r==0 and y%2==0 else -2 if r==2 and y%2==0 else 0)
            for r,y in enumerate(p)}
for a,b in product(range(2),repeat=2):
    v=(2*a,1+2*b,3-2*b,2-2*a)
    w=(2*(1-a),1+2*(1-b),3-2*(1-b),2-2*(1-a))
    assert set(v)==set(w)==set(range(4))
    assert syms(v).isdisjoint(syms(w))
    assert syms(v)|syms(w)==set(range(2,10))
print("PASS: four paired filler choices, each covers exactly eight consecutive symbols")
