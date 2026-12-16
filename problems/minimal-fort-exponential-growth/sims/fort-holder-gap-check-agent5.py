"""Exact rational certificate for the residual-row Holder bound."""
from fractions import Fraction as F
from math import comb
A=F(97,50); lam=F(2661,2500); q=1+1/lam; R=5
def z1(d):
    return q**d-1+d*(lam**4-1/lam)
def z2(d,a):
    return q**d-a/lam+comb(a,2)*(lam**8-lam**-2)+a*(d-a)*(lam**3-lam**-2)
assert q<A and lam**8<2 and lam**4<2
assert 1+1/lam<A
for d in range(1,20):
    assert z1(d)**6*(A-1)**5 <= A**(6*d)
    assert z2(d,d)**6*(A-1)**10 <= A**(6*d)
    assert z1(d)/A**d<F(1026,1000)
    assert z2(d,d)/A**d<F(1108,1000)
    for a in range(d+1):
        assert z2(d,a)<=max(q**d,z2(d,d))
assert F(400)/A**20<F(1,100)
assert F(21,20)**2<A
assert F(101,100)**6*(A-1)**5<1
assert A**3<F(1981,1000)**3*(A-1)
# Independent direct partition function: use heavy weights 2 and 3;
# the proof explains why every heavier integer gives the same weights.
def brute(weights,fixed):
    total=F(0);d=len(weights)
    for mask in range(1<<d):
        chosen=[weights[i] for i in range(d) if mask>>i&1]
        s=fixed+sum(chosen)
        if s==1:continue
        w=sum(s-x==1 for x in chosen)
        total+=lam**(R*w-len(chosen))
    return total
for d in range(1,11):
    for a in range(d+1):
        weights=[1]*a+[2+(i%2) for i in range(d-a)]
        assert brute(weights,0)==z2(d,a)
        assert brute(weights,1)==z1(d)
print('All exact finite row inequalities, infinite-tail conditions, and direct partition checks PASS')
print('Universal base =', float(A)*float(A-1)**(-1/3))
