from fractions import Fraction as Q
from itertools import product
N=[1,1,1]; W=[0,0,1]
for j in range(3,251):
    N.append(N[j-2]+N[j-3]); W.append(N[j]+W[j-2]+W[j-3])
a=[Q(w,n) for n,w in zip(N,W)]; b=a[:]; b[6]=Q(5,2)
l,u=Q(132471795,10**8),Q(132471796,10**8)
ell=lambda r:(r+1)/(2*r+3)
el,eu=ell(l),ell(u)
gl=2*el+l/(l+1)*el-1-(2*u/(2*u+3))*eu
gu=2*eu+u/(u+1)*eu-1-(2*l/(2*l+3))*el
eps=Q(1,100000); q=Q(2,3)
assert l**3-l-1<0<u**3-u-1
assert Q(41,100)<=el<=eu<=Q(103,250)
assert -Q(9,50)<=gl-eps<=gu+eps<=-Q(1,20)
assert 4*q**49*(7+2*49)/(1-4*q**49)<eps
for j in range(3,49):
    assert -Q(1,4)<=a[j]-j*eu<=a[j]-j*el<=-Q(1,20)
    if j>=7: assert -Q(9,50)<=a[j]-j*eu
for i,j in product(range(7),repeat=2):
    assert b[i+j+1]>=b[i]+b[j]
    assert b[i+j+2]>=b[i]+b[j]+Q(1,2)
assert a[6]==Q(9,4) and a[10]==4 and b[14]>=Q(11,2)
# Additional large exact stress tests, not a proof of the unbounded ranges.
for i,j in product(range(100),repeat=2):
    assert b[i+j+1]>=b[i]+b[j]
    assert b[i+j+2]>=b[i]+b[j]+Q(1,2)
    assert a[i+j+1]>=a[i]+a[j]
    if min(i,j)>=2:
        exc=Q(1,4) if sorted([i,j])==[2,6] else 0
        assert b[i]+b[j]<=1+a[i+j-2]+exc
        assert a[i]+a[j]<=1+a[i+j-2]
for L in range(6,250):
    assert 0<2*(a[L]-1-a[L-3])<1
print('all finite path estimates and 100x100 stress grid passed')
