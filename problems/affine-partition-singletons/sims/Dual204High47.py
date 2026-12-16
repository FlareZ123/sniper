#!/usr/bin/env python3
"""Exact verifier: mass 204, J<=12, e in 19..21 dual obstruction.
No solver needed. The 3 small integer vectors are Farkas certificates.
"""
from itertools import product
from math import comb

def histograms(i, left, budget, acc=()):
    if i == 11:
        if left == 0: yield acc
        return
    cost = i*(11-i)
    for k in range(min(left,budget//cost)+1):
        if budget-cost*k >= 10*(left-k):
            yield from histograms(i+1,left-k,budget-cost*k,acc+(k,))

for e in (19,20,21):
    W=216+17*e; E=2232-102*e
    I=E//10; F=W//11
    assert F<54 and I+3<34
    for b in range(max(0,I-18)+1):
        for h in histograms(1,18,E-10*b):
            s=sum((i+1)*n for i,n in enumerate(h))
            if s%17!=12:continue
            full=(W-s-b)//11
            assert any(n and (17-b)*(14*(12-(i+1))%17)>full for i,n in enumerate(h)), (e,b,h)
    print('e',e,'intermediate line impossible')

res=[]
for I in range(27,30):
    for h in histograms(1,I,294):
        s=sum((i+1)*n for i,n in enumerate(h))
        if h[9]>I-27 or (539-s)%11:continue
        m={i+1:n for i,n in enumerate(h) if n}
        m[11]=(539-s)//11
        m[0]=307-sum(m.values())
        res.append(m)
expected=[{0:235,1:24,2:1,9:2,11:45}, {0:234,1:26,7:1,11:46}, {0:234,1:26,8:1,10:1,11:45}]
assert {tuple(sorted(m.items())) for m in res}=={tuple(sorted(m.items())) for m in expected}
certs=[
    [26,20,20,20,20,20,-2,4,20,0,-13,-3,-20,-20,20,-20,-20,20,20,9,20],
    [45,20,20,20,20,-3,11,20,-15,-17,-20,20,-20,20,20],
    [90,50,50,50,50,50,-6,12,50,-46,-32,-26,-50,37,50,-50,50,50,-50,-35,50],
]
for m,y in zip(expected,certs):
    keys=sorted(m); counts=[m[k] for k in keys]; d=len(keys)
    def dot(u,v):return sum(a*b for a,b in zip(u,v))
    def pairs(x):return [comb(x[i],2) if i==j else x[i]*x[j] for i in range(d) for j in range(i,d)]
    def col(x):return [1,*x,*pairs(x)]
    rhs=[307,*[18*c for c in counts],*pairs(counts)]
    assert len(y)==len(rhs)
    ncols=0;mn=10**9
    for a in product(*(range(min(18,c)+1) for c in counts[1:])):
        if sum(a)>18 or dot(keys[1:],a)%17!=12:continue
        x=(18-sum(a),)+a
        if x[0]>counts[0]:continue
        v=dot(y,col(x));assert v>=0,(m,x,v)
        ncols+=1;mn=min(mn,v)
    assert dot(y,rhs)<0
    print('histogram',m,'line patterns',ncols,'certificate minimum',mn,'global dot',dot(y,rhs))
