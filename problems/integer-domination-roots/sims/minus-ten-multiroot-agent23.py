"""Standalone exact verification of the 356-vertex multi-root -10 witness."""
from fractions import Fraction
from math import prod
from itertools import combinations
# multiplicity, ratio numerator/denominator, branch order, boundary mask, edge mask low/high
GADGETS=[
(21,10,9,1,1,0,0),
(2,330,329,4,3,51,0),
(3,47937,47872,7,6,887025,0),
(2,5343,5320,6,13,25713,0),
(1,1065,1064,6,19,18229,0),
(1,430287,430360,8,2,120896114,0),
(1,5727,5720,9,323,2392624993,0),
(1,47377,47215,7,66,1839191,0),
(1,53868,53795,8,64,156808719,0),
(1,1077360,1075817,8,114,181593167,0),
(2,24009,23936,7,19,1673795,0),
(1,25413,25345,8,56,152101585,0),
(2,47235,47242,7,65,644303,0),
(2,21417,21316,8,60,2786872,0),
(3,346020,345653,10,565,3933788606756,0),
(5,21021,21025,8,32,84910151,0),
(3,1653,1651,7,44,1199928,0),
(4,3264,3245,9,454,40072381195,0),
(4,381,380,8,82,18284945,0),
(2,26448,26425,9,405,613574465,0),
(1,4378395,4361669,10,587,2237858614352,0),
(1,5394,5395,8,128,111322395,0),
]
def connected(nb):
    seen={0};queue=[0]
    for i in queue:
        for j in nb[i]-seen:seen.add(j);queue.append(j)
    return len(seen)==len(nb)
def state(n,R,lo,hi,x):
    E=lo+(hi<<64);assert 0<=E<1<<(n*(n-1)//2)
    edges=[e for j,e in enumerate(combinations(range(n),2)) if E>>j&1]
    nb=[{i} for i in range(n)]
    for i,j in edges:nb[i].add(j);nb[j].add(i)
    assert connected(nb) and 0<R<1<<n
    boundary={j for j in range(n) if R>>j&1};V=set(range(n));required=V-boundary
    D=T=B=0
    for k in range(n+1):
        for ss in combinations(range(n),k):
            S=set(ss);covered=set().union(*(nb[j] for j in S));weight=x**k
            if required<=covered:T+=weight
            if covered==V:
                D+=weight
                if not S&boundary:B+=weight
    return D,T,B,edges,boundary
x=-10;ds=[];ts=[];bs=[];ratio=Fraction(1);E=[];offset=1
for k,a,b,n,R,lo,hi in GADGETS:
    D,T,B,edges,boundary=state(n,R,lo,hi,x)
    assert T and Fraction(D,T)==Fraction(a,b)
    ratio*=Fraction(D,T)**k
    ds.extend([D]*k);ts.extend([T]*k);bs.extend([B]*k)
    for _ in range(k):
        E.extend((offset+i,offset+j) for i,j in edges)
        E.extend((0,offset+i) for i in sorted(boundary));offset+=n
    print(k,n,R,lo,hi,D,T,B,Fraction(D,T))
nb=[{i} for i in range(offset)]
assert len(E)==len(set(E))
for i,j in E:
    assert 0<=i<j<offset;nb[i].add(j);nb[j].add(i)
assert connected(nb)
value=x*prod(ts)+prod(ds)-prod(bs)
print('order',offset,'edges',len(E),'branches',len(ds),'types',len(GADGETS),'ratio',ratio,'D(G,-10)',value)
assert ratio==10 and value==0 and offset==356 and len(E)==621 and len(ds)==64
