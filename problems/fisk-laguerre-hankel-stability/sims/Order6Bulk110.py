from fractions import Fraction as Q
from math import comb
import sympy as sp
s,c=sp.symbols('s c', real=True)
expr=sp.im(sp.expand((c+sp.I*s)**6*(2*c-sp.I*s**2)**5))
P=sp.rem(expr,c*c+s*s-1,c)
assert sp.expand(P/s)==32*s**15-320*s**14+1232*s**13-1920*s**12-622*s**11+6276*s**10-6321*s**9-4004*s**8+10920*s**7-2816*s**6-6760*s**5+4192*s**4+1600*s**3-1600*s**2-80*s+192
p=[int(sp.expand(P/s).coeff(s,j)) for j in range(16)]
bern=[]
for j in range(4):
 a=Q(j,4); h=Q(1,4)
 d=[sum(Q(p[t])*comb(t,i)*a**(t-i)*h**i for t in range(i,16)) for i in range(16)]
 b=[sum(d[i]*Q(comb(k,i),comb(15,i)) for i in range(k+1)) for k in range(16)]
 assert min(b)>0
 bern+=b
print('phase polynomial, all 64 Bernstein coefficients positive; min',min(bern))
# Rational scalar estimates for nested disks. D inverse bound and chain coefficient squared.
for r,D,A in [(Q(1,2),Q(3),Q(7,5)),(Q(9,20),Q(3),Q(13,10)),(Q(2,5),Q(5,2),Q(6,5)),(Q(1,3),Q(11,5),Q(1))]:
 assert (1+3*r)**2 < D**2*(1-r*r)
 assert (1+r)**2*((1+r)**2+4*r*r) < 4*A*A
assert Q(16,5)*Q(8,5)*(Q(22,7)/Q(4,5)+Q(6,5)/Q(2,5)**2)<59
assert 3*(Q(119,2)**2+Q(25,4)+Q(7,5)*590)<13200
assert 3*((1+Q(13200,1000))**2+Q(25,4)+3+Q(13,10)*Q(13200,1000)*20)<1670
assert Q(5,2)*((Q(5,6)+Q(1670,1000))**2+Q(25,4)+2+Q(6,5)*Q(1670,1000)*20)<137
assert Q(11,5)*((Q(3,4)+Q(137,1000))**2+Q(25,4)+Q(3,2)+Q(137,1000)*15)<24
assert 288*2403==692064
assert Q(692064,2000**2)+Q(72,2000)<Q(21,100)
assert Q(21,100)**2 < Q(13,60)**2*(1-Q(21,100)**2)
assert Q(13,20)+Q(84,1000000)<Q(314,400)
assert Q(7,6)+Q(84,864)<Q(127,100)
assert 1-Q(127,100)**2/2>Q(19,100)>Q(1,48*6**6)
print('all scalar inequalities PASS')

# Improved determinant majorant at T>=1000, C>=1000.
d=[Q(288,1000000)*a*a+Q(4,1000)*b*b for a,b in zip([1,7,43],[1,2,3])]
err=sum(d)+2*sum(d[i]*d[j] for i in range(3) for j in range(i))+6*d[0]*d[1]*d[2]
assert err==Q(4903597294631,7629394531250)<Q(13,20)
assert Q(7,10)-Q(84,250000)>Q(13,20)
print('improved order-six determinant majorant PASS')
