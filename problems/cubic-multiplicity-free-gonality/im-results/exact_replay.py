"""Exact replay of cubic gonality gap. Python 3 standard library only.
All effective degree-d states are enumerated, all legal nontrivial subset
fires are tested, and connected components give equivalence classes.
No Dhar reduction, graph library, solver, or randomness is used.
"""
from collections import Counter
from itertools import combinations_with_replacement
N = 12
EDGES = [(0,3),(0,4),(0,8),(1,6),(1,7),(1,9),(2,5),(2,10),(2,11),
         (3,7),(3,8),(4,5),(4,6),(5,10),(6,8),(7,9),(9,11),(10,11)]
V=range(N)
assert len(set(EDGES))==18 and all(0<=u<v<N for u,v in EDGES)
assert all(sum(v in e for e in EDGES)==3 for v in V)
assert all(any(((s>>u)&1)!=((s>>v)&1) for u,v in EDGES)
           for s in range(1,(1<<N)-1))
def chips(seq):return tuple(seq.count(v) for v in V)
def moves(d):
    out=[]
    for s in range(1,(1<<N)-1):
        a=[0]*N; b=[0]*N
        for u,v in EDGES:
            if ((s>>u)&1)==((s>>v)&1):continue
            if (s>>v)&1:u,v=v,u
            a[u]+=1;b[v]+=1
        if sum(a)<=d:out.append((tuple(a),tuple(b)))
    return out

def classes(d):
    states={chips(list(seq)) for seq in combinations_with_replacement(V,d)}
    orig=len(states); counts=Counter(); winners=[]; fs=moves(d)
    while states:
        start=states.pop(); todo=[start]; comp=[start]; cov=set()
        while todo:
            D=todo.pop();cov.update(v for v in V if D[v])
            for a,b in fs:
                if any(D[v]<a[v] for v in V):continue
                E=tuple(D[v]-a[v]+b[v] for v in V)
                if E in states:states.remove(E);todo.append(E);comp.append(E)
        counts[len(comp)]+=1
        if len(cov)==N:winners.append(sorted(comp))
    assert sum(k*c for k,c in counts.items())==orig
    print('degree',d,'states',orig,'oriented cuts',len(fs),'component sizes',sorted(counts.items()),'rank-one classes',len(winners))
    return winners
assert classes(3)==[]
w=classes(4)
assert len(w)==1 and len(w[0])==6 and all(max(D)>=2 for D in w[0])
assert chips([6,8,8,8]) in w[0]
print('Unique positive-rank class:',w[0])
# explicit rank-one certificate for a multiplicity-free degree-five divisor
start=chips([0,1,2,7,10]); paths=[[],[3718],[3718,4079],[3718,3839],[1535]]
covered=set()
for path in paths:
    D=start;covered.update(v for v in V if D[v])
    for s in path:
        a=[0]*N;b=[0]*N
        for u,v in EDGES:
            if ((s>>u)&1)==((s>>v)&1):continue
            if (s>>v)&1:u,v=v,u
            a[u]+=1;b[v]+=1
        assert all(D[v]>=a[v] for v in V)
        D=tuple(D[v]-a[v]+b[v] for v in V)
        covered.update(v for v in V if D[v])
assert len(covered)==N
print('gon=4, mfgon=5')
