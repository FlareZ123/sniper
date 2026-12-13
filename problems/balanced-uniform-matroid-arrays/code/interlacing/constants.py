from fractions import Fraction as F
from math import isqrt, comb, factorial

def su(x):
    m=10**12
    return F(isqrt((x.numerator*m*m)//x.denominator)+1,m)
def sl(x):
    m=10**12
    return F(isqrt((x.numerator*m*m)//x.denominator),m)
def pow32(x): return x*su(x)
def expm(x): return 1/sum((x**k/factorial(k) for k in range(81)),F(0))
def G2(x):
    if x==0: return F(1)
    return expm(x)*(1/sl(x)+2*su(x)+F(4,3)*x*su(x))/sl(F(3))
T=F(40)
small=sum((F(15,8)*pow32(2/a)/(a*T)*G2(a*T*q) for a,q in [(F(37,40),F(0)),(F(3,4),F(1,4)),(F(5,12),F(1,2)),(F(1,4),F(1))]),F(0))+4*pow32(2*F(22,7)*T)*expm(T/2)
assert small<F(1,4)
n=F(533)
central=F(15,8)*pow32(F(2))/(n*F(37,450))+F(15,8)*pow32(F(8))/(n/25)*G2(n/100)+4*pow32(F(16))*expm(7*n/400)
assert central<F(3,10)
# coefficient comparisons for a >= 1/25 and H/a <= 8
B=[F(0),F(28,45),F(16,3),F(112,15),F(16)]
S=[F(1),F(17,3),F(16),F(34),F(36)]
N=[F(0),F(0),F(4),F(34,3),F(16)]
def mul(p,q):
    r=[F(0)]*(len(p)+len(q)-1)
    for i,a in enumerate(p):
        for j,b in enumerate(q):r[i+j]+=a*b
    return r
def shift(p):return [sum((p[j]*comb(j,i)*F(1,5)**(j-i) for j in range(i,len(p))),F(0)) for i in range(len(p))]
assert min(shift([75*a-10*b for a,b in zip(B,S)]))>0
assert min(shift([576*a-100*b for a,b in zip(mul(B,B),mul(N,S))]))>0
assert F(12)*F(7,5)-F(7,100)*34-F(7,100)*36*F(38,7)==F(74,100)
assert F(14,5)-F(7,100)*F(17,3)-F(28,25)**2/(4*F(74,100))>F(19,10)
v=F(7,38); eta=(5*v/12+v*v/6)/F(9,10);r=F(106,1000)
assert expm(F(9,4))<r
assert eta<F(3,32)
assert r+(1+r)*F(5,2)*eta<F(366,1000)
assert (1+r)*(1+eta)*F(6,5)*F(5,2)/533+r*4*v/3*(1+F(5,2)*eta)<F(4,100)
assert (1+v/2)**2+(v/2+v*v/6)**2<F(36,25)
vv=F(3,533);ee=(5*vv/12+vv*vv/6)/F(9,10)
assert ee<F(3,1000)
assert r+(1+r)*F(5,2)*ee<F(7,45)
assert F(7,5)/(1+vv/2)-vv*vv/8>1
assert 1/sl(F(2))+2*su(3*F(22,7)**2/8)/(3*sl(F(6)))<F(5,4)
# Join point t0=710/(16n-566), using a concave quadratic comparison.
assert F(710,16*533-566)<F(9,100)
for t in (F(0),F(9,100)):
    assert (710+566*t)*(F(17,6)+6*t)<16*F(1287,10)*(1+F(14,5)*t)
assert F(1287,10)<41*F(314159,100000)
print('PASS rational estimates; small',float(small),'central',float(central),'upper eta',float(eta))
