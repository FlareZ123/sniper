from math import comb
from fractions import Fraction
import sys
n=[]
for line in open(sys.argv[1]):
    m,*h=map(int,line.split())
    assert m==len(n) and len(h)==64 and sum(h)==comb(45,m)
    v=64*sum(Fraction(c,j) for j,c in enumerate(h,1))
    assert v.denominator==1
    n.append(v.numerator)
    print(m,v.numerator,comb(60,m),float(v/comb(60,m)))
assert len(n)==46 and n[12]==805717285720 and n[13]==2381437338960
assert 2*n[12]>comb(60,12) and 2*n[13]<comb(60,13)
