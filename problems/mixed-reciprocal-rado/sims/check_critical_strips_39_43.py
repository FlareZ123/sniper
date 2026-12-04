#!/usr/bin/env python3
"""Exact certificates for critical strips 39--43 and ratio 230e12.
--full replays Agent15's exact prime-group minimum algorithm at b=44,...,58.
"""
from fractions import Fraction as F
from math import gcd
import sys
D1,r1=58075341924600,131
D2,r2=381637961218800,227
D3,r3=8762407589583648,335
C1,C2,C3=F(D1,r1),F(D2,r2),F(D3,r3)
W41=[12,13,14,17,17,21,23,26,27,29,29,29,29,29,31,31,32,33,34,37,37,37,38,41,41]
W43a=[10,11,13,17,18,19,19,21,21,23,29,37,37,37,37,37,37,37,37,37,38,43,43,43]
W46=[7,8,19,20,22,23,23,25,25,27,27,29,29,29,29,29,31,31,33,37,37,46]
W43b=[7,17,17,23,23,23,23,24,25,26,31,31,31,31,33,33,34,37,37,37,39,41,41,41,43,43]
W45=[17,19,19,19,19,22,29,29,29,31,31,31,31,31,32,37,37,37,37,37,37,37,37,38,39,39,41,41,41,45]
W86=[z for x in W43b for z in ([86,86] if x==43 else [x])]
W58=[17,18,19,19,21,23,23,25,25,25,29,31,32,33,34,37,37,41,41,41,41,41,41,41,41,47,48,49,51,52,57]
C58=F(24023600808108501600,83)

def reciprocal(w):
    z=1-sum((F(1,x) for x in w),F(0));assert z>0;return 1/z

for b,x,w,value,C in [(39,41,W41,C3,C1),(39,46,W46,F(6044040109800),C1),
 (40,41,W41,C3,C2),(41,43,W43a,F(30879845786790),C2),
 (41,46,W46,F(6044040109800),C2),(42,43,W43b,F(474873369570600),C3),
 (43,45,W45,F(90708153101280),C3),(43,86,W86,F(474873369570600),C3)]:
    assert all(2<=n<b or n==x for n in w) and x in w
    assert reciprocal(w)==value>C
    print('forced red',b,x,'residual reciprocal',value)

for b,D,r,h1,h2,g in [(39,D1,r1,1,130,6),(40,D2,r2,27,200,0),
 (41,D2,r2,27,200,4),(42,D3,r3,2,333,0),(43,D3,r3,2,333,42)]:
    C=F(D,r);assert gcd(D,r)==1 and h1+h2==r and D%h1==D%h2==0
    assert gcd(h1,r)==gcd(h2,r)==1 and F(D,r*max(h1,h2))>g
    for s in range(r):
        u=3;t=r*u+s;e1=0 if s==0 else (h1*(s-1)+r-1)//r;e2=s-e1
        m1,m2=h1*u+e1,h2*u+e2;X1,X2=D*m1//h1,D*m2//h2;M=t*C
        assert m1+m2==t and F(m1,X1)+F(m2,X2)==1/C and max(X1,X2)<=M+D
        if s==0:assert X1==X2==M
        elif s==1:assert min(X1,X2)==M-C
        else:assert min(X1,X2)>=M-C+F(D,r*max(h1,h2))
    print('all residue classes passed',b,r)
assert D1%39==0 and D1//130>6

for D,r,d,n,p,q,g in [(D2,r2,266395338,1432600,594,1432233,4),
 (D3,r3,687799728,12739766,3069,12737032,42)]:
    assert d*n==D and d%p==d%q==0 and p+q==n+r and 0<p<=n and 0<q<=n and d>g
    for u in [1,3,227**5]:
        t=r*u+1;X=D*u+d;Y=n*X//p;Z=n*X//q
        assert n*X%p==n*X%q==0 and min(Y,Z)>=X
        assert F(t-2,X)+F(1,Y)+F(1,Z)==F(r,D)
    print('three-denominator repair passed',r,d,n,p,q)
assert max(W58)==57 and reciprocal(W58)==C58
A=230_000_000_000_000
assert C58/1249>A and F(1205**9,15750000000*1250)>A
print('PASS: all forced-red witnesses, 1255 residue cases, special repairs, slope exclusion')
if '--full' in sys.argv:
    from critical_prime_agent15 import search
    expected={**dict.fromkeys(range(44,48),474873369570600),48:582343264579230,
        **dict.fromkeys(range(49,52),4137189453917520),
        **dict.fromkeys(range(52,58),54026088773857200),58:C58}
    for b,C in expected.items():
        result=search(b-1)
        assert result is not None
        r,L=result
        assert F(L,r)==C
        print('exact minimum replay',b,C)
