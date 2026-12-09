#!/usr/bin/env python3
"""Exact arithmetic diagnostics for uniform-subpower-localization-agent22.md."""
from fractions import Fraction as F
from math import comb, factorial, lcm
from pathlib import Path
C = {91:F(4467692356347711986394530400)}
for line in Path(__file__).with_name("critical_crt_92_104_agent22.tsv").read_text().splitlines():
    n,L,R,checked,survivors=map(int,line.split())
    assert L==lcm(*range(1,n+1)) and 0<R<L and checked>=survivors>=1
    C[n+1]=F(L,R)
assert list(C)==list(range(91,105))
assert all(C[b]<=C[b+1] for b in range(91,104))
ends=[b for b in range(91,104) if C[b]<C[b+1]]
assert ends==[93,97,101,103]
pairs={97:(61,73950),101:(58022393,105098364),103:(92026979,4656761550)}
assert [b for b in ends if C[b].denominator!=1]==list(pairs)
for b,(d1,d2) in pairs.items():
    f=b/C[b]; p,q=f.denominator,f.numerator
    assert p%d1==p%d2==0 and d1+d2==q
    assert F(1,p//d1)+F(1,p//d2)==f
B=3753
weights=[F(1,36),F(1,6),F(1,6),F(5,18),F(1,6),F(1,6),F(1,36)]
assert sum(weights)==1
for i,w in zip(range(0,13,2),weights):
    assert (36*w).denominator==(3*i*w).denominator==1
    assert (B-72+3*i)*w>=comb(12,i)
A=C[104]/B
assert A==F(173835522621645335983444012113773760,7303199)
assert F((B-72)**13,factorial(12)*3**12*B)>A
def c(s,v):return (s//2+1)*(s+1)*comb(v+s,s+1)
for m in range(2,18,2):
    b=2**(m+7)*(m+1);ell=b
    for s in range(2,m+1,2):
        h=s//2+1;v0=2**s;v1=b//(2*h)-s
        assert v1>=v0 and h*v1>=F(b,4)
        for v in (v0,v0+1,v1-1,v1):
            xs=[h*(v+i) for i in range(s+1)]
            cnt=[v+i-comb(s,i) if i%2==0 else comb(s,i) for i in range(s+1)]
            assert min(cnt)>=0 and sum(cnt)==h*(v+s//2)
            assert max(xs)<=b//2
            assert 1-sum(F(n,x) for n,x in zip(cnt,xs))==F(1,c(s,v))
        if s>2:
            h0=(s-2)//2+1;w=b//(2*h0)-(s-2)
            assert (ell-h0*(w+(s-2)//2))*c(s-2,w)>=(ell-h*(v0+s//2))*c(s,v0)
print("PASS: 13 residual table rows, 3 new two-block certificates, strict tail, integral ladder witnesses and overlaps")
print("A <",A)
