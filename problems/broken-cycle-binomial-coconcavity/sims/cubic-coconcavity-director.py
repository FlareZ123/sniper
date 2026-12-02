from itertools import product
from fractions import Fraction
from math import comb

EDGES = [(0,3),(1,2),(1,3),(2,3),(0,4),(1,4),(0,5),(2,5)]
A = [1,9,35,75,92,60,16]
L = [0,0,0,1,7,18,16]
R = [-3278041487,-16430365732,-25905054522,-11496554212,1642377169]

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c

def ev(a,x): return sum(c*x**i for i,c in enumerate(a))

def fixed(q,equal):
    return sum(all(v[i]!=v[j] for i,j in EDGES) for u in product(range(q),repeat=4) for v in [u+(0,0 if equal else 1)])

for q in range(2,9):
    d,e=fixed(q,True),fixed(q,False)
    chi=q*(d+(q-1)*e)
    assert chi==q*(q-1)*(q-2)**2*(q*q-3*q+4)
    assert e-d==-(q-2)*(q*q-5*q+8)
    assert ev(A,Fraction(-1,q))*q**6==(q-1)*chi//q
    assert ev(L,Fraction(-1,q))*q**6==e-d
assert sum(A)==288 and sum(i*a for i,a in enumerate(A))==1068
assert all(a>=l for a,l in zip(A,L)) and A!=L
assert [144**6*a-288*comb(6,i)*55**(6-i)*89**i for i,a in enumerate(A)]==[-288*c for c in mul([1,-2,1],R)]
assert ev(R,8)==-951703329071 and ev(R,9)==145187835904
for m in range(3,12):
    n=6*m
    edges=[(6*k+i,6*k+j) for k in range(m) for i,j in EDGES]+[(6*k+5,6*((k+1)%m)+4) for k in range(m)]
    assert len(set(tuple(sorted(e)) for e in edges))==3*n//2
    adj=[set() for _ in range(n)]
    for i,j in edges: adj[i].add(j);adj[j].add(i)
    assert all(len(s)==3 for s in adj)
    for deleted in range(n):
        seen={int(deleted==0)};stack=list(seen)
        while stack:
            for v in adj[stack.pop()]-seen-{deleted}: seen.add(v);stack.append(v)
        assert len(seen)==n-1
print('PASS: fixed-port coloring counts q=2..8, crossing identity/signs, cubic and vertex-deletion checks m=3..11')
