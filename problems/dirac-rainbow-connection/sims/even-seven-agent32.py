"""Exact rational constants for improved even-order generator-rainbow thresholds."""
from fractions import Fraction as F
from math import gcd
B=F(1781,2500)
assert 10**19*B**(14*19)*2**64<=1
assert 10**7*B**(28*7)*2**64<=1
assert B>F(1,2)
assert F(361*13,6400)>F(7,10)
assert F(361*7,3200)>F(7,10)
structured=F(171,256)+F(24*7*23*4,2**22-4)+F(1,4096)+F(64,625)
assert structured<1
def H(e,L):
    E0=e//2;c=e+2
    def V(k):
        E=E0+k;v=F(1,2**(E-E//L))
        return v*F(3,2) if (E+1)%L==0 else v
    def a(k):return V(k-1)-2*V(k)+V(k+1)
    z=F(1,2**(L-1));s0,s1,s2=1/(1-z),z/(1-z)**2,z*(1+z)/(1-z)**3
    assert all(a(k)>=0 and a(k+L)==z*a(k) for k in range(1,L+1))
    return F(c+160,2)*V(0)+sum(a(k)*((16*k*k-152*k)*s0+(32*k-152)*L*s1+16*L*L*s2) for k in range(10,10+L))/2
for e in (14,16):
    L=9;E=e//2
    low=F(1,2**((e+3)//4))+sum(F(sum(gcd(j,l)==1 for j in range(1,l+1))//2,2**(E-E//l)) for l in range(3,L))
    total=H(e,L)+low
    print('cyclic',e,H(e,L),low,total)
    assert total<1
for e in (16,18):
    E=e//2;L=5
    base=H(e,L)+F(1,2**((e+3)//4))+F(1,2**(E-E//4))
    assert base+F(63,512)<1
    print('all',e,'base',base,'large bound',base+F(63,512))
    for n in range(e+2,108,2):
        b=(n-e-2)//2;m=b//2;p3=1;k=n
        while k%3==0:p3*=3;k//=3
        cnt3=min(m,(p3-1)//2)
        R=max(e+2,(n+3*e+5)//6);E3=(R-1)//2;rank3=E3-E3//3
        low=F(cnt3,2**rank3)
        direct=F(1,2**((e+3)//4))+max(F(m,2**(E-E//4)),F(cnt3,2**rank3)+F(m-cnt3,2**(E-E//4)))
        assert min(direct,base+low)<1,(n,e,direct,base+low)
print('all constants verified; structured bound',structured)
