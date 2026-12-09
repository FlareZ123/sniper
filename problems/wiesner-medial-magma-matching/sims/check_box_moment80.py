from fractions import Fraction as Q
from itertools import product

l,s0,h,a0,H=Q(9,20),Q(54,25),Q(19,100),Q(57,100),Q(9)
p=lambda a:3*a-3*a*a+2*a**3
dp=3-6*a0+6*a0*a0
b=p(a0)-dp*a0
C=Q(1,4)+4*h**3-2*(Q(1,2)-h)**3
assert (dp,b,C)==(Q(7647,5000),Q(29241,125000),Q(108927,500000))
W=lambda D,t:l*(2*s0+2*D*t)+(1-l)*(3*D*t*t+12*t)
B=lambda D:D*D+l*s0*s0-2*(1-l)*D*b+(1-l)*C*D**3
K=lambda D:2*(1-l)*D*dp

def trap(D,x,y):
    f=lambda i:1/W(D,x+(y-x)*Q(i,16))
    return (y-x)/16*(Q(1,2)*(f(0)+f(16))+sum(f(i) for i in range(1,16)))

margins=[]
for i in range(30):
    D,E=Q(2537+i,1000),Q(2538+i,1000)
    margin=2*H-B(E)-(H-K(D)/2)**2*trap(D,Q(0),h)-H*H*trap(D,h,Q(1,2))
    assert margin>0
    margins.append(margin)
assert Q(1369,1000)**3<Q(2567,1000)
assert H>K(Q(2567,1000))/2
assert 4*a0+4*h>=3
# Exact algebra diagnostics, not premises.
for n in range(100):
    assert all(n*(n-1)>=2*k*n-k*(k+1) for k in (0,1,2))
for i in range(39,101):
    x=Q(i,100)
    assert p(x)-b-dp*x==(x-a0)**2*(2*x+4*a0-3)>=0
    z=[x,1-x]
    k=lambda i,j,k:2 if i==j==k==0 else 0 if i==j==k==1 else 1
    assert sum(k(i,j,q)*z[i]*z[j]*z[q] for i,j,q in product(range(2),repeat=3))==p(x)
print('30 exact rational cell margins positive; smallest =',float(min(margins)))
print('exact lower cutoff 2567/1000; cube-root approx',float(Q(2567,1000))**(1/3))
