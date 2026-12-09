from fractions import Fraction as F
from math import comb
import sympy as sp

def require(ok):
    if not ok: raise ArithmeticError('certificate failed')

def rat(x): return sp.Rational(x.numerator,x.denominator) if isinstance(x,F) else sp.Rational(x)

def bernstein(expr,z,y,zlo,zhi,ylo,yhi):
    p=sp.Poly(sp.cancel(expr),z,y,domain=sp.QQ)
    M,N=p.degree(z),p.degree(y)
    co={}
    for (i,j),v in p.terms():
        v=F(int(v.p),int(v.q))
        for a in range(i+1):
            c=v*comb(i,a)*zlo**(i-a)*(zhi-zlo)**a
            for b in range(j+1):
                co[a,b]=co.get((a,b),F(0))+c*comb(j,b)*ylo**(j-b)*(yhi-ylo)**b
    vals=[sum(co.get((i,j),F(0))*F(comb(a,i),comb(M,i))*F(comb(b,j),comb(N,j)) for i in range(a+1) for j in range(b+1)) for a in range(M+1) for b in range(N+1)]
    return min(vals),len(vals)

T=F(319,1000); t=rat(T); z,y,X=sp.symbols('z y X'); rho=1-z
# Exact fourth moment from Newton sums of q-integer root reciprocals.
a=sp.symbols('a'); es=[sp.S.One]+[sp.prod(a-i for i in range(j+1))/sp.factorial(j+1)/a for j in range(1,5)]
ps=[None]
for j in range(1,5): ps.append(sp.cancel(sum((-1)**(i-1)*es[i]*ps[j-i] for i in range(1,j))+(-1)**(j-1)*j*es[j]))
require(sp.expand(ps[1]-ps[2]-(a*a-1)/12)==0)
require(sp.expand(ps[2]-2*ps[3]+ps[4]-(a**4+10*a*a-11)/720)==0)
# Diagonal moment increment and sums.
n,j,m=sp.symbols('n j m',integer=True,positive=True)
D=2*(n-a)*(n+a+1)
require(sp.expand((n-a+1)**2+(n+a)**2-(2*a)**2-1-D)==0)
require(sp.expand((n-a+1)**4+(n+a)**4-(2*a)**4-1+10*D-D*(7*a*a-5*a+n*n+n+12))==0)
Vj=-j*(j*j+3*j-3*n*n-3*n+2)/18
Mj=-j*(21*j**4+60*j**3-30*j*j*n*n-30*j*j*n+85*j*j+150*j-15*n**4-30*n**3-165*n*n-150*n+104)/5400
require(sp.expand(Vj-Vj.subs(j,j-1)-D.subs(a,j)/12)==0)
require(sp.expand(Mj-Mj.subs(j,j-1)-(D*(7*a*a-5*a+n*n+n+12)).subs(a,j)/720)==0)
Vs=(n*(n+1)*m*(m+1))/12-m*(m+1)*(m+2)*(m+3)/72
Ms=-m*(m+1)*(7*m**4+38*m**3-15*m*m*n*n-15*m*m*n+82*m*m-15*m*n*n-15*m*n+143*m-15*n**4-30*n**3-165*n*n-150*n+150)/10800
require(sp.expand(Vs-Vs.subs(m,m-1)-Vj.subs(j,m))==0)
require(sp.expand(Ms-Ms.subs(m,m-1)-Mj.subs(j,m))==0)
G=(1-3/(2*t*n))*Vj-Mj/(t*t*n*n)
# Discrete increments are initially nonnegative and have at most one sign change.
Y=F(1,200)
require(1-3*Y/(2*T)-(7*(1+Y)**2/4+1+Y+12*Y**2)/(60*T*T)>0)
for q in [n/2,(n+1)/2]:
    diff=sp.cancel((G.subs(j,n)-G.subs(j,q)).subs(n,1/y)*y**3)
    lo,num=bernstein(diff,z,y,F(0),F(1),F(0),Y)
    require(lo>0)
# Cubic chain envelope bound by 1/5 at l=0.
alpha=F(453,1000)
require(alpha<=F(1,2) and alpha-F(3,2)*alpha**2+F(7,12)*alpha**3+F(3,4)*(1-3*alpha+F(7,4)*alpha**2)**2<F(1,5))
# Root radius bound at n>=200 and numerator lower coefficient.
require(F(3141,1000)*(1-F(22,7)**2/(24*200**2))>1/T)
require(1-3*Y/(2*T)-(1+11*Y*Y)/(60*T*T)>0)
# Each row is (n_min, max complementary fraction z, b, split x0), all exact.
rows=[(200,F(697,1000),F(585,1000),F(91873,100000)),(500,F(704,1000),F(580,1000),F(91088,100000)),(1000,F(707,1000),F(579,1000),F(90931,100000)),(2000,F(708,1000),F(578,1000),F(90774,100000)),(5000,F(709,1000),F(577,1000),F(90617,100000)),(10000,F(710,1000),F(577,1000),F(90617,100000))]
V=sp.cancel(Vs.subs({m:rho*n}).subs(n,1/y)*y**4)
M=sp.cancel(Ms.subs({m:rho*n}).subs(n,1/y)*y**6)
WA=(1-3*y/(2*t))*V-M/(t*t)
ai=1-3*y/(2*t)-(1+11*y*y)/(60*t*t)
A0=rho*(rho+y)/2+rho*(rho+y)*(rho-y)/6
C=t+3*y/2; d0=z*(2-z+3*y)/8
L0=3*C-sp.Rational(1,2)-3*d0/(4*rho)+3*y/4
R0=C-sp.Rational(1,2)-3*d0/(4*rho)+3*y/4
U0=-C-sp.Rational(1,2)+3*d0/(4*rho)-3*y/4
B0=A0-((3*C-sp.Rational(1,2)+3*y/4)*d0-3*d0*d0/(8*rho))
checks=0
for n0,zhi,b,x0 in rows:
    zlo=F(11,20); yhi=F(1,n0)
    require(zlo>=F(1,2) and b<x0 and zhi+3*yhi<x0<1)
    delta=F(1,5)-F(2,3)*(x0-b)**2*(x0+2*b)/x0**3
    require(delta>=0)
    B=rat(b); xx=rat(x0); de=rat(delta)
    E1=sp.Rational(2,3)*(X-B)**2*(X+2*B)
    ant=sp.integrate(E1+de*X**3,X)
    J=(xx**4-(z+3*y)**4)/20+ant.subs(X,1+3*y)-ant.subs(X,xx)
    L1=L0-ai*(2*d0-y*y)/(12*t)
    R1=R0-ai*(2*d0-y*y)/(12*t)
    U1=U0+B*B/(2*t)
    B1=B0-J/(4*t)+ai*d0*(d0-y*y)/(12*t)+WA/t
    exprs=[rho*v for v in [L0,-R0,-U0,B0,L1,-R1,-U1,B1]]
    lo=None;num=0
    # Subrectangles avoid any extrapolation from endpoint sampling.
    for s in range(8):
        a0=zlo+(zhi-zlo)*F(s,8); a1=zlo+(zhi-zlo)*F(s+1,8)
        for v in exprs:
            vv,nn=bernstein(v,z,y,a0,a1,F(0),yhi)
            if vv<=0: print('FAIL',n0,s,exprs.index(v),float(vv),flush=True)
            require(vv>0); num+=nn
            lo=vv if lo is None else min(lo,vv)
    checks+=num
    print('PASS',n0,'m/n >=',float(1-zhi),'coeffs',num,'min',float(lo),flush=True)
print('PASS total Bernstein coefficients',checks)
