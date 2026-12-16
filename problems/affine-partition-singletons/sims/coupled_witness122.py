"""Exact witness for the c=10 negative-cycle obstruction, no search needed."""
from itertools import combinations
from math import prod
p=17
S=[44,68,75,76,130,175,214,233,241,245,247,252,267,275]
# Each pair is the crossing to send to infinity (None: unchanged), then heights
# over the exclusive finite directions in increasing order.
records=[
(0,[0,0,3,5,9,10,2,8]),
(None,[0,0,10,8,14,14,6,5,11]),
(None,[0,0,9,15,1,13,5,13,7,3]),
(None,[0,0,15,13,14,15,10,11,5,14]),
(1,[0,0,11,5,6,8,8,12,6,10,10]),
(1,[0,0,10,9,12,5,12,3,4,16,2,14]),
(0,[0,0,15,8,0,0,6,2]),
(0,[0,0,4,1,0,6,3,0,13]),
(None,[0,0,16,9,2,4,13,0,16]),
(None,[0,0,8,6,9,2,5,14]),
(None,[0,0,6,15,10,13,16,16,5,8]),
(None,[0,0,9,5,16,14,14,9,9,16,2]),
(0,[0,0,9,7,1,1,14,11,0,16]),
(0,[0,0,6,13,13,12,11,6,1,7])]
def inv(x): return pow(x%17,-1,17)
def direction(a,b):
    x,y=divmod(a,17); X,Y=divmod(b,17)
    u=(X-x)%17; v=(Y-y)%17
    return v*inv(u)%17 if u else 17
def profile(a):
    e=[0]*18
    for b in S:
        if b!=a: e[direction(a,b)]+=1
    return e
def chi(x):
    assert x%17
    return 1 if pow(x%17,8,17)==1 else -1
def tangent_product(e,t):
    return prod(1 if t==17 else -1 if r==17 else t-r
                for r in range(18) if not e[r])%17
assert len(set(S))==14
profiles=[profile(a) for a in S]
assert max(max(e) for e in profiles)==4
cs=[sum(x>0 for x in e) for e in profiles]
assert cs==[10,9,8,8,7,6,10,9,9,10,8,7,8,8]
for a,e,(r,z) in zip(S,profiles,records):
    if r is not None:
        assert e[r]
        ee=[0]*18
        for t in range(18):
            ee[0 if t==17 else 17 if t==r else inv(t-r)]=e[t]
        e=ee
    assert e[17]>0
    E=[t for t in range(17) if not e[t]]
    assert len(E)==len(z)
    W=[prod((t-r)**e[r] for r in range(17))%17 for t in E]
    assert all(W)
    for j in range(4):
        for k in range(4-j):
            assert sum(w*t**k*h**j for w,t,h in zip(W,E,z))%17==0
    for i,j in combinations(range(len(E)),2):
        slope=(z[j]-z[i])*inv(E[j]-E[i])%17
        assert sum((h-z[i]-slope*(t-E[i]))%17==0
                   for t,h in zip(E,z))<=6
signs=[]
for a,b in combinations([44,214,245],2):
    d=direction(a,b); e=profile(a); f=profile(b)
    assert e[d]==f[d]==1
    v,w=tangent_product(e,d),tangent_product(f,d)
    signs.append(chi(v*w))
    print(a,b,d,v,w,signs[-1])
assert signs==[-1,1,1]
print("PASS: all fourteen local cubic graphs, cap six; negative ordinary triangle")
