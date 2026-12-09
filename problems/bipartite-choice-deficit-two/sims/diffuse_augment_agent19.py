"""Exact rational checker for the augmented orientation / exact pruned-query theorem."""
from fractions import Fraction as F
from math import factorial

def poly(x, degree):
    return sum((x**j/factorial(j) for j in range(degree+1)),F(0))

def integral_poly(s, degree, offset):
    return sum(((-s)**j/F(factorial(j)*(j+offset if offset else 1))
                for j in range(degree+1)),F(0))

# q=exp(-s), F(s)=int_0^1 exp(-su)du, G(s)=2 int_0^1 u exp(-su)du.
# q,F,G decrease on [0,1]. Odd/even Taylor sums are lower/upper bounds.
ehi=poly(F(1),12)+F(14,13*factorial(13))
assert ehi<F(2719,1000)
A,B,C,D,E,H=F(15,4),F(11,10),F(77),F(24),F(98),F(33)
M=A+B
N=2000
mins=[F(100),F(100),F(100)]
for j in range(N):
    a,b=F(j,N),F(j+1,N)
    qlo=integral_poly(b,9,0);qhi=integral_poly(a,10,0)
    fhi=integral_poly(a,10,1);ghi=2*integral_poly(a,10,2)
    beta=min(F(1),F(2719,1000)*b)
    L=A*beta+B*b
    gaps=[A+B*qlo-(1+fhi*L),
          C+D*qlo-(1+2*fhi*L+ghi*L*L+fhi*(C*beta+D*b)),
          E+H*qlo-(beta+beta*beta+2*(beta*fhi+qhi)*L+ghi*L*L+fhi*(E*beta+H*b))]
    for i,gap in enumerate(gaps):
        assert gap>0,(j,i,gap)
        mins[i]=min(mins[i],gap)
assert 1+M==F(117,20)
assert 1+2*M+C+D+M*M<136
assert 1+2*(1+M)+(1+2*M+E+H)+(1+M)**2<189
assert F(16033,100)**2>136*189
assert F(10,19)*136+F(16033,100)+F(117,20)+F(54400,30000)<240

# Elementary constants and final quantitative bound.
omega=F(56715,100000);log2=F(693148,1000000);log5000=F(43,5)
assert poly(omega,6)>1/omega
assert poly(log2,7)>2
assert poly(log5000,30)>5000
assert poly(-F(22933,50000),9)>1-1/ehi
# lambda=1/5000, so log(1+2lambda)/3 <= 1/7500.
for denom,exponent in [(37000,F(1141,5000)),(30000,F(11463,50000))]:
    eps=F(1,denom)
    bound=log2*(omega**2+240*eps)+F(1,7500)+log5000**2*eps/4
    assert bound<exponent
    print('epsilon',eps,'bound',bound,'=',float(bound),'target',exponent)
# p<exp(-22933/50000), giving -log(p)/2>22933/100000.
# For n>=3277: .22926*n<=.22933*(n-1). Smaller odd n use merge bound.
assert F(11463,50000)*3277<=F(22933,100000)*3276
assert F(3276,60000)<F(22933,100000)
print('PASS: 6000 interval moment inequalities and all exact constants')
print('moment margins (diagnostic)',list(map(float,mins)))
