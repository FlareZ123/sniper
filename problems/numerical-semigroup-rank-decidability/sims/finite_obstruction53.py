"""Exact finite witness checks; standard library only."""
from itertools import combinations
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def members(a,L):
    s={0}
    for x in range(1,L+1):
        if any(x-y in s for y in a): s.add(x)
    return s
a=(5,6,8)
b=(121,122,132,133)
F=[(-1,1,1),(1,-1,1),(1,1,-1)]
vertices=[(0,0),(1,0),(0,1),(1,1)]
slack=[[v[i] for v in vertices] for i in range(2)]
slack += [[1-v[i] for v in vertices] for i in range(2)]
G=[]
for row in slack:
    for j in range(4):
        if row[j]:
            G.append(tuple(-2 if k==j else (1 if row[k] else 5) for k in range(4)))
assert all(dot(a,z) not in members(a,100) for z in F)
assert all(all(x+y>=0 for x,y in zip(z,w)) for z,w in combinations(F,2))
assert len(G)==8
assert all(dot(b,z) not in members(b,1500) for z in G)
# Every all-positive rectangle covers at most two slack entries.
assert sum(map(sum,slack))==8
assert all(sum(x*y for x,y in zip(r,s))<=1 for r,s in combinations(slack,2))
Y=[(dot(a,z),5*sum(b)) for z in F]+[(5*sum(a),dot(b,z)) for z in G]
T=max(sum(map(abs,y)) for y in Y)
assert T==2549 and 3*T+1==7648
# Independent literal digit checking at fixed grades without allocating the huge
# outer monoid: bound each possible block sum by the target / min(weight).
for N in (7648,7649,10000,100000):
    w1,w2=N*N+1,N*N+N
    sa=members(a,2*T); sb=members(b,2*T)
    for y in Y:
        h=w1*y[0]+w2*y[1]
        assert h>=0
        for x in sa:
            rem=h-w1*x
            assert rem<0 or rem%w2 or rem//w2 not in sb
print("3 rank-three witnesses, 8 square witnesses, 44 padded checks; T=",T)
