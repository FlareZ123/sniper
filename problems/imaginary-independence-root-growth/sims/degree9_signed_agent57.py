from fractions import Fraction as F
from math import comb

L = F(1389,4)
h = F(2914753,100000)
R = F(1221,10)
lam = {3:F(334,1000),4:-F(728,10000),5:F(883,100000),6:F(0)}
a = {3:F(122990,10**7),4:-F(83978,10**7),5:F(38797,10**7),6:-F(14028,10**7)}

def count(q,k,t):
    return comb(q,k)*t**k if k<=q else F(0)

def H(q,t):
    return count(q,2,t)-sum(lam[k]*count(q,k,t) for k in lam)

def interval_sum(q,coefs,lo,hi):
    return (sum(c*count(q,k,lo if c>=0 else hi) for k,c in coefs.items()),
            sum(c*count(q,k,hi if c>=0 else lo) for k,c in coefs.items()))

for q,n in enumerate([1104988687,637965516,451109742,349428104,285306852],2):
    lo,hi=F(n,10**8),F(n+1,10**8)
    assert comb(q,2)*lo**2<R<comb(q,2)*hi**2
    assert R+interval_sum(q,{k:-c for k,c in lam.items()},lo,hi)[0]>h
    print('barrier',q,'PASS')
for q,n in enumerate([433220622,400591376,345709186,282859546],3):
    lo,hi=F(n,10**8),F(n+1,10**8)
    assert H(q,lo)<h<H(q,hi)
    assert comb(q,2)*hi**2<R
    assert interval_sum(q,a,lo,hi)[1]<1
    print('balanced support',q,'PASS')
T0=lambda s:90-36/s
h0=lambda s:s/6+(1/s-lam[3])*T0(s)-15*lam[4]-6*lam[5]
z=F(453,100)
assert 3*z*z-F(2,3)*z-z**3/346-F(24,346)/z**2>L/6
assert z**3<93
assert h0(L)<h
assert h+lam[3]*93+lam[5]*6<R
assert a[3]+a[4]/6>0
assert a[3]*T0(F(346))+15*a[4]+6*a[5]+a[6]>1
assert F(6)/L**5<F(1091,10**9)**2
print('degree-nine contradiction and rounded upper bound PASS')
