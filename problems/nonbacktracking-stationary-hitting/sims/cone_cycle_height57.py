"""Exact rational constants for finite height cutoff (analytic proof separate)."""
from fractions import Fraction as F
X=45000
t=F(1,4)+F(60,X*X)
tr=F(51,61)+F(60*61,10*X*X)
assert t==F(8437501,33750000)<F(250001,1000000)
assert tr==F(17212503721,20587500000)<F(837,1000)
assert 2*F(250001,1000000)<F(708,1000)**2
assert 212**2<X and 300**2==2*X
assert F(19,7)<F(163,60)
assert F(19,7)**10*F(11,10)>22500
L=F(250001,2000000)+F(837,300000)
assert L+F(708,1000)*F(111,2120)==F(17475193,106000000)<F(33,200)
assert L+F(708,1000)*F(25,12*212)==F(14283293,106000000)<F(4,27)
print('finite height cutoff: all exact comparisons passed')
