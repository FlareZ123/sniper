#!/usr/bin/env python3
"""Exact rational rectangle proof of the large-independence join theorem."""
from fractions import Fraction as F
C=F(425,6498)
a=F(143,250)
k=(a-F(1,2))**2/(a*(1-a))
assert F(1,16)<C
stack=[(F(4176,10000),F(4617,10000),F(711,2000),F(4477,10000),0)]
counts=[0,0]; maxdepth=0
while stack:
    pl,pu,rl,ru,d=stack.pop(); maxdepth=max(maxdepth,d)
    # g decreases in p, increases in rho over this box.
    assert F(1,2)-(2-ru)*pl<0
    g=pl*(F(1,2)-pl)+ru*pl**2/2
    if g<=C:counts[0]+=1;continue
    # Lower bound on cross mass forced by variance, if the independent cut fails.
    A=rl+1/pu-2
    assert A>0 and ru<F(1,2)
    m=(rl**2+k*A**2)**2/(ru*(1-ru))
    f=pu*(1-pu)/4+pu**2*max(F(0),ru/8-m/4)
    if f<=C:counts[1]+=1;continue
    assert d<60,(pl,pu,rl,ru)
    if pu-pl>=ru-rl:
        q=(pl+pu)/2;stack.extend([(pl,q,rl,ru,d+1),(q,pu,rl,ru,d+1)])
    else:
        q=(rl+ru)/2;stack.extend([(pl,pu,rl,q,d+1),(pl,pu,q,ru,d+1)])
print('PASS',sum(counts),'exact rational terminal rectangles;',counts,'max depth',maxdepth)
