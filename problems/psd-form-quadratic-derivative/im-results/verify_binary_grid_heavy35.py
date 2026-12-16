"""Exact cleared polynomial margins for the heavy-column extensions."""
from fractions import Fraction as Q
from math import comb
from verify_binary_grid_transition35 import P
r=P({(1,0):1});v=1+7*r;n=8*r
aN=8*v+n*(1+r);WN=8*v+n*r*r
ccN=56*v*v+5*n*v-5*n*n*r*Q(1,8)
crN=8*v*(1+r)**2+(32*v+5*n)*r
margin=105*WN*aN*(1+r)*v*v-2*ccN**2*(1+r)-Q(7,8)*n*crN**2*v
p=2744*r**8+14454*r**7-23353*r**6+3502*r**5+6547*r**4+4458*r**3+1308*r*r+161*r+7
assert margin==64*p
shift=[sum(v*comb(i,k) for (i,j),v in margin.a.items() if i>=k) for k in range(9)]
assert shift==[628992,2743104,7619520,16522240,23790848,20517248,9898048,2329984,175616]
assert all(c>0 for c in shift)
q=44*r+6*r*r;Vnum=38+8*r
margin2=15*(8+2*r*r)*(10+2*r)*7*(3*r+1)-2*(28+Vnum)**2*(3*r+1)-112*(1+r)**3*(3*r+1)-7*q*q
p2=4*(168*r**4+380*r**3-3555*r*r-510*r-106)
assert margin2==p2
shift2=[sum(v*comb(i,k)*4**(i-k) for (i,j),v in margin2.a.items() if i>=k) for k in range(5)]
assert shift2==[33208,129192,68532,12272,672]
assert all(c>0 for c in shift2)
assert 6**2>16*2
print('Heavy-column exact polynomial identities and positive shifted coefficients passed.')
