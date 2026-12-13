"""Integer-cleared limit certificate for any partition of three small elements."""
from math import factorial as fac
from fractions import Fraction
M=fac(101)*fac(130)
x=292

def term(j,r,k):
    if j<r or j<k:return 0
    den=fac(j-r)*fac(j+27+r)
    q,rem=divmod(M,den)
    assert rem==0
    return q*fac(27)*(fac(j)//fac(j-k))*x**(j-k)

def t(j,k):return sum(term(j,r,k) for r in range(3))
S=[sum((-1)**j*t(j,k) for j in range(101)) for k in range(3)]
E=[2*t(101,k) for k in range(3)]
assert 4*x<99*128 # j>=100,k<=2: ratio <=2*x/(99*128)<1/2
assert S[0]-E[0]>0 and S[2]-E[2]>0
assert (abs(S[1])+E[1])**2<(S[0]-E[0])*(S[2]-E[2])
for k in range(3):print('D^%d F(292)'%k,float(Fraction(S[k],M)), 'error <=', float(Fraction(E[k],M)))
print('strict negative Laguerre sign verified with exact tail bound')
