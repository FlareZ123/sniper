"""Exact small-patch and charge checks for normalized M=7,t=2."""
from collections import Counter, defaultdict
from itertools import combinations_with_replacement, permutations
from fractions import Fraction

S = tuple(range(-3,4))
m = lambda a: (2-a+3)%7-3
w = dict(zip(S,(5,29,9,23,17,11,25)))
Q = sorted({(0,0,0)} | {p for r in range(1,4) for p in permutations((r,-r,-r))})
R = sorted({(3,3,3)} | set(permutations((1,-2,-2))))
assert all((w[a]+w[m(a)])%34 == 0 for a in S)
assert all(sum(map(w.get,q))%34 == 1 for q in Q)
assert all(sum(map(w.get,r))%34 == 7 for r in R)

# Exact enumeration: branch on each vertex triple; test every closed edge.
def sig(V,E,P,D):
    V=list(V); inc={v:[] for v in V}; pmap={}
    for a,b in E:
        i,j=len(inc[a]),len(inc[b]);inc[a].append((b,j));inc[b].append((a,i))
    for v in P:
        pmap[v]=len(inc[v]);inc[v].append(None)
    assert all(len(inc[v])==3 for v in V)
    C=Counter(); a={}
    def go():
        if len(a)==len(V):
            C[tuple(a[v][pmap[v]] for v in P)]+=1;return
        v=max((v for v in V if v not in a),key=lambda v:sum(e is not None and e[0] in a for e in inc[v]))
        for q in D[v]:
            if all(e is None or e[0] not in a or m(q[i])==a[e[0]][e[1]] for i,e in enumerate(inc[v])):
                a[v]=q;go();del a[v]
    go();return C
E=[(i,(i+1)%4) for i in range(4)]+[(i+4,(i+1)%4+4) for i in range(4)]+[(i,i+4) for i in range(4)]
V=list(range(1,8));E=[e for e in E if 0 not in e]
assert sig(V,E,[1,4,3],{v:Q for v in V})==Counter({r:1 for r in R})
V=list(range(6));E=[(i,(i+1)%6) for i in V]
C=sig(V,E,V,{v:R if v%2==0 else Q for v in V})
expected={(1,3)*3,(3,1)*3,(-2,-1,3,-1,-2,3),(-2,3,-2,-1,3,-1),(3,-1,-2,3,-2,-1)}
assert C==Counter({q:1 for q in expected})
assert {q for q in C if all(q[i] in (1,3) for i in (0,2,4))}=={(1,3)*3,(3,1)*3}
print('Cube signature and six-port variable signature: exact, unit multiplicities')
for q in sorted(C):print(q,C[q])

# All same-side triple boundary labels, integral type-count recurrence.
f=[3,2,1,1,2,2,1,0]
loc={-3:(2,-1),-2:(6,-1),-1:(4,1),0:(0,1),1:(4,-1),2:(6,1),3:(2,1)}
classes=defaultdict(list)
for q in combinations_with_replacement(S,3):
    plus=[0]*8;minus=[0]*8
    for a in q:
        i,s=loc[a];(plus if s==1 else minus)[i]+=1
    feasible=[]
    for x in (100,101):
        n=[Fraction(x)]
        for i in range(7):n.append((f[i]*n[-1]-plus[i]+minus[i+1])/(3-f[i+1]))
        if all(z.denominator==1 and z>=0 for z in n):feasible.append(sum(n)%34)
    parity=(q.count(-3)%2==0 and q.count(-2)%2==0)
    assert bool(feasible)==parity
    if feasible:
        assert len(feasible)==1 and feasible[0]==sum(map(w.get,q))%34
        classes[int(feasible[0])].append(q)
print('Arithmetic classes of same-side triples (necessary for realizability):')
for a in sorted(classes):print(a,classes[a])
print('PASS')
