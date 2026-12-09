#!/usr/bin/env python3
"""New exact endpoint noncollision certificate, using the existing zero disk
and outward-rounded interval arithmetic of reciprocal_band_certificate5.py.
The existing import also checks the previous dyadic-band certificate.
"""
from reciprocal_band_certificate5 import F, I, C, s, w, hz, power, emcoef, emerror, hurwitz_tail

# Bernoulli B_2 coefficient and B_4+remainder bounds.
beta = (s*hz(2*s+1)).scale(F(1,12))
assert beta.abs2().less(F(1,3)**2)
assert w.abs2().greater(F(3,20)**2)
for j, bound in enumerate([F(36,5),F(37,5),F(15,2),F(8)]):
    assert (s+j).abs2().less(bound**2)
# zeta(7/2) < 1+2/5; |B4|/4! = 1/720; supremum of |B4(t)|=1/30.
prod=F(36,5)*F(37,5)*F(15,2)
assert F(7,5)*prod*(F(1,720)+F(8,720)/F(13,4))<3
# For k>=8: modulus increment of principal term > k^(-1/4)/10;
# summed remainders < (2/3+3/32) k^(-5/4), which is smaller.
assert F(3,20)*F(3,4)*F(8,9)==F(1,10)
assert F(2,3)+F(3,32)<F(8,10)

# Finite head F_k, 1<=k<=8. Direct p<=16 and EM on p>16.
P=16; J=4; M=128
pneg={n:power(n,-s) for n in range(1,M+1)}
tails={M:hurwitz_tail(s,M)}
for m in range(M-1,0,-1):
    tails[m]=tails[m+1]+pneg[m]
h0=hz(2*s-1,P+1)
h1=-sum((pneg[p].sq() for p in range(1,P+1)),C(0))
higher={j:emcoef(s,j)*hz(2*s+2*j-1,P+1) for j in range(1,J+1)}
errconst=emerror(s,1,J)
psum=power(P,C(2-2*s.re-2*J)).re/(2*s.re+2*J-2)
boxes={}
for k in range(1,9):
    a=sum((pneg[p]*tails[k*p] for p in range(1,P+1)),C(0))
    a=a+power(k,1-s)/(s-1)*h0+power(k,-s).scale(F(1,2))*h1
    for j in range(1,J+1):
        a=a+power(k,1-s-2*j)*higher[j]
    err=errconst*psum*power(k,C(1-s.re-2*J)).re
    boxes[k]=a.widen(err).abs2()
    print(k,'squared modulus x 1e6',boxes[k].decimal(6))
# |F_2|<...<|F_5|<|F_1|<|F_6|<...<|F_8|.
order=[2,3,4,5,1,6,7,8]
for i,j in zip(order,order[1:]):
    assert boxes[i].hi<boxes[j].lo,(i,j,boxes[i].decimal(),boxes[j].decimal())
print('PASS: all integer endpoints have pairwise distinct modulus at certified half-zero.')
