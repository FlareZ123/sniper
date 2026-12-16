#!/usr/bin/env python3
"""Check exact endpoint arithmetic; the C++ CRT replay certifies minimal deficits."""
from fractions import Fraction as F
from math import lcm, factorial, comb, ceil
from pathlib import Path
C = {68:F(5218813453749213798480)}
for line in Path(__file__).with_name("critical_crt_69_91_agent22.tsv").read_text().splitlines():
    n,L,R,checked,survivors=map(int,line.split())
    assert L==lcm(*range(1,n+1)) and 0<R<L and checked>=survivors>=1
    C[n+1]=F(L,R)
assert list(C)==list(range(68,92))
assert all(C[b]<=C[b+1] for b in range(68,91))
ends=[b for b in range(68,91) if C[b]<C[b+1]]
assert ends==[71,74,79,81,83,84,87,89]
pairs={79:(20,55991),81:(52,17507),83:(1833,2107280),84:(1,4218),89:(15,11644)}
assert [b for b in ends if C[b].denominator!=1]==list(pairs)
for b,(d1,d2) in pairs.items():
    f=b/C[b]; p,q=f.denominator,f.numerator
    assert p%d1==p%d2==0 and d1+d2==q
    u,v=p//d1,p//d2
    assert F(1,u)+F(1,v)==f
    # Representative exact apportionment checks (proof covers all t).
    for t in (2,3,7,q,q+1,2*q-1,2*q+17):
        t1=ceil(F((t-1)*d1,q))
        t2=t-t1
        assert t1>=1 and t2>=ceil(F((t-1)*d2,q))>=1
        X,Y=b*u*t1,b*v*t2
        assert min(X,Y)>=(t-1)*C[b]
        assert F(t1,X)+F(t2,Y)==1/C[b]
B=2456
weights=[F(1,16),F(1,4),F(1,8),F(1,4),F(1,16),F(1,4)]
assert sum(weights)==1
for i,w in zip(range(0,11,2),weights):
    assert (16*w).denominator==(2*i*w).denominator==1
    assert (B-36+2*i)*w>=comb(10,i)
A=C[91]/B
assert A==F(558461544543463998299316300,307)
assert F((B-36)**11,factorial(10)*2**10*B)>A
print("PASS",len(C)-1,"new exact table rows,",len(pairs),"new two-block endpoint certificates; A <",A)
