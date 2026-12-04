#!/usr/bin/env python3
"""Replay new residual constants, sparse grids, and rounding certificates.
Run: python3 verify_sparse_grid_agent54.py
Use --identities-only to skip exact minimal-deficit scans.
The scan implementation is Agent15's critical_prime_agent15.py.
"""
from fractions import Fraction as F
from math import gcd,lcm,factorial
import sys
from critical_prime_agent15 import search

C = {
 61:F(2298556016313385128300,241),
 **{b:F(19675590535594832038200,487) for b in range(62,65)},
 **{b:F(57349836725822084283840,491) for b in range(65,68)},
 68:F(5218813453749213798480),
}
if "--identities-only" not in sys.argv:
    for b,R in [(62,14631428),(63,14631428),(64,14631428),
                (65,10121965),(66,10121965),(67,10121965),(68,15178140)]:
        L=lcm(*range(1,b))
        assert search(b-1,R)==(R,L)
        assert F(L,R)==C[b]
        print("critical exact",b,C[b],flush=True)

W = [
 (61,67,9233350,649277715040074523961157600,39,{13:1,14:1,17:1,19:1,26:1,27:1,29:2,38:1,41:5,43:3,45:1,47:1,48:1,51:1,53:4,55:1,59:3,67:10}),
 (61,74,658950,9690712164777231700912800,38,{16:1,17:1,19:1,28:1,29:2,31:1,33:1,37:7,38:1,39:2,41:1,43:2,45:1,47:1,49:2,51:1,52:1,53:7,55:1,58:1,59:1,74:1}),
 (64,67,7589070,39605940617444545961630613600,42,{16:1,23:2,26:1,28:1,29:1,31:5,34:1,40:1,41:2,46:1,47:1,49:6,52:1,55:2,57:2,59:1,61:7,67:6}),
 (64,74,11252455,591133442051411133755680800,37,{9:1,23:2,27:1,29:3,31:3,32:1,34:1,37:1,39:1,41:5,47:3,49:2,52:1,53:2,55:2,57:2,59:2,61:2,62:1,74:1}),
 (67,71,135284275,83940948771300380993306673600,45,{17:2,27:1,31:1,32:1,33:1,34:1,37:2,39:1,41:1,43:3,47:8,53:1,56:1,59:14,60:1,64:1,65:1,71:4}),
 (67,82,5993340,1182266884102822267511361600,41,{16:1,17:3,33:1,35:2,36:1,37:4,39:1,47:3,49:6,52:1,53:4,57:2,58:1,59:7,61:1,62:1,65:1,82:1}),
]
for b,x,R,L,j,w in W:
    assert set(w)<=set(range(2,b))|{x} and x in w
    assert sum(w.values())==j
    assert 1-sum(F(c,z) for z,c in w.items())==F(R,L)
    assert F(L,R)>C[b]
    print("forced red",b,x,"PASS",flush=True)
cases=[(61,15652,61,0),(64,32148,64,0),(67,33670,67,0),
       (61,246,1,60),(64,495,1,18),(67,493,1,42)]
count=0
for b,v,d,G in cases:
    D,r=C[b].numerator,C[b].denominator
    assert C[b+1]>C[b] and b%d==0
    assert D%(v*(v-1))==0 and F(d*D,v)+G<=C[b]
    for s in range(d*r):
        t=2*d*r+s+1
        h=(v*t-1)//(d*r)
        c=v*t-d*r*h
        X,Y=d*D//v*h,d*D//(v-1)*h
        assert 1<=c<=d*r<t and X%d==Y%d==0
        assert F(t-c,X)+F(c,Y)==1/C[b]
        assert t*C[b]-F(d*D,v)<=X<=t*C[b] and Y>=X
        count+=1
    print("rounding",b,v,d,G,"PASS",flush=True)
for u,v,G in [(6,13,60),(3,10,18),(4,15,42)]:
    assert gcd(u,v)==1 and G==(u-1)*(v-1)
    for h in range(G,G+u):
        j=next(j for j in range(u) if (h-j*v)%u==0)
        assert h>=j*v
B=C[68]/1369
assert F(1322**11,factorial(10)*4**10*1370)>B>3800000000000000000
print("PASS: six witnesses,",count,"rounding residues, tail cutoff",B)
