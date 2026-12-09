from fractions import Fraction as Q
from math import prod, factorial
P=50
assert Q(9,16)**4 < Q(27,256)
assert Q(5,8)**6 < Q(3125,46656)
for d,c,z,L,T in [(2,Q(1,2),Q(3,16),Q(9,16),Q(7,20)),(3,Q(2,3),Q(5,36),Q(5,8),Q(1,2))]:
    common=c*c*(1+Q(d,P))/(1-Q(1,12*(P+d)))**2*(1+Q(2*d,P))**2
    large=common*L**(-2*d)*z*(z+Q(1,P)+Q(1,P*P))
    z=Q(2,P); L=Q(5,8)
    small=common*L**(-2*d)*z*(z+Q(1,P)+Q(1,P*P))*Q(22,7)**2
    assert large<T*T and small<T*T
    print(d, 'squared bound large', large, 'small', small, 'threshold', T*T)
def F(j,u):
    if j==0:return Q(1)
    return u*prod((j+1)*u-i for i in range(1,j))/factorial(j)
checks=0
for b in range(4,49):
    n=b+3; N=n+1
    for k in range(n):
        u=Q(2*k+1,2*N); v=1-u
        f=F(n,u)
        e=f-u*v/2*F(n-2,u)-Q(2,3)*u*v*(1-2*v)*F(n-3,u)
        assert e*f>0, (b,k,e,f)
        checks+=1
print('PASS', checks,'exact half-grid signs')
small={1:[0,11,43,74],2:[0,12,32,51,77],3:[0,12,26,43,57,80]}
coeff={1:[-6,77,-222,175],2:[24,-360,1640,-2880,1696],3:[-120,2168,-13380,36710,-45900,21242]}
for b,ks in small.items():
    a=coeff[b]; n=b+3
    for k in range(1,n+1):
        u=Q(k,n+1);v=1-u
        e=F(n,u)-u*v/2*F(n-2,u)-Q(2,3)*u*v*(1-2*v)*F(n-3,u)
        assert factorial(n)*e/u==sum(c*u**i for i,c in enumerate(a))
    values=[sum(c*Q(k,100)**i for i,c in enumerate(a)) for k in ks]
    assert len(ks)==n and all(x*y<0 for x,y in zip(values,values[1:]))
print('PASS small triples: 12 alternating residual signs (15 samples)')
