"""Small exact diagnostic for the analytic two-pin interpolation lemma.
The unbounded proof is independent of this finite diagnostic.
"""
from itertools import product

def add(a,b):
    return frozenset(((i+k)%4,(j+l)%4) for i,j in a for k,l in b)

def group(a,b,k):
    return frozenset((i%4,j%4) for i in range(a+1) for j in range(b+1) if (i+j)%2==k)

P=frozenset({(0,0),(1,1)})
N=frozenset({(0,1),(1,0)})
G=group(2,2,1)
U=[frozenset((i,j) for i,j in product(range(4),repeat=2) if (i+j)%2==k) for k in (0,1)]
assert add(P,N)==G
assert add(G,P)==U[1]-{(0,3),(3,0)}
assert add(G,N)==U[0]-{(0,0),(3,3)}
assert add(G,G)==U[0]-{(0,0)}
# Complete finite closure in the capped-degree monoid. This is a separate
# diagnostic, not used as a proof of the unbounded graph result.
gens=[(1,1,P,0),(1,1,N,0)]
for a,b in product(range(5),repeat=2):
    if a+b>=4 and (a+b)%2==0:
        gens += [(a,b,group(a,b,k),1) for k in (0,1)]
# Degree cap preserves parity and distinguishes 0,1,2,3,>=4 even/odd.
def cap(n):
    return n if n<4 else 4+n%2
# Use 5 too, because all residues of each parity above degree 3 persist.
for a,b in product(range(6),repeat=2):
    if max(a,b)==5 and a+b>=4 and (a+b)%2==0:
        gens += [(a,b,group(a,b,k),1) for k in (0,1)]
start=(0,0,frozenset({(0,0)}),False)
seen={start}; todo=[start]; edges=0
while todo:
    a,b,R,free=todo.pop()
    for c,d,S,f in gens:
        t=(cap(a+c),cap(b+d),add(R,S),bool(free or f))
        edges+=1
        if t not in seen:
            seen.add(t);todo.append(t)
exceptional=set()
for a,b,R,free in seen:
    if min(a,b)<3 or not free: continue
    parity=next(iter(R)); full=U[(sum(parity))%2]
    attainable={i%2 for i,j in R}
    full=frozenset((i,j) for i,j in full if i%2 in attainable)
    if R!=full:
        exceptional.add((a,b,tuple(sorted(full-R))))
        for p in attainable:
            sector={(i,j) for i,j in R if i%2==p}
            assert len(sector)>=3
assert exceptional=={(3,3,((0,3),(3,0))), (3,3,((0,0),(3,3))), (4,4,((0,0),))},exceptional
print(f'PASS: {len(seen)} capped states, {edges} transitions, {len(exceptional)} exact nonfull words')
