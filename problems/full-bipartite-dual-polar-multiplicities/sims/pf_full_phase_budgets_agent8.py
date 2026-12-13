"""Exact rational scalar bounds for all-order local PF rank staircase."""
from fractions import Fraction as F

r, r0, Q, delta, A = F(287,1000), F(2,7), F(1,40), F(1,1000), F(2099,1000)
Eover = F(3101,1000)/A**2
sig, b, lam = F(117,200), F(5,2), F(6,5)
v, K = b/sig, (Q/A)**2
Lmin = F(47,80)-delta*(F(11,20)+F(3,4))-delta**2
Mmin = Lmin/F(1001,1000)
assert Mmin-2*K/Mmin > sig and 4*K/Mmin**2 < 1
assert F(507,500)**2 > 1+F(26,1000)
assert F(81,500)**2 > F(26,1000)
assert F(507,500)+F(81,500) < lam
al, k, e, eps = F(143,1000), F(9,20000), F(7,1250), F(11,200)
assert r*r/sig < al and K/sig**2 < k
assert (r0+2*delta)*(Eover*r**2+Q/A**2)/sig**2 < eps
assert (r0**2+delta*(1+2*r))*(Eover*r**3+Q/A**2)/sig**2 < e
C = F(17,2)
den = (1-r)*(1-K*v*v*r)
m1 = (v+v*v*(1/A**2+Eover*r)*Q)/den
m2 = v*v*Eover/den
assert C*C >= m1*C+m2
def majorB(z):
    return sum((C*z)**i*r**(i*(i-1)//2) for i in range(1,6))+(C*z)**6*r**15/(1-C*z*r**6)
assert majorB(r*r)<F(86,100) and majorB(r*Q)<F(7,100)
assert 1/(1-3*al-9*k-9*e*F(5,2)) <= F(5,2)
N=100
R=[F(1)]
for n in range(1,N+1):
    R.append(al*R[n-1]+(k*R[n-2]+e*sum(R[i]*R[n-2-i] for i in range(n-1)) if n>=2 else 0))
def rr(n):return R[n] if n>=0 else F(0)
def ff(n):return (k*(1+r)/sig if n==3 else k*k if n==4 else 0)+eps*(rr(n-2)+rr(n-3)/sig+k*rr(n-4))
def L(n):return sum((n-1-j)*lam**(n-2-j)*b**j for j in range(1,n-1))
s=sum(ff(n)*L(n) for n in range(3,N+1))
tail=eps*F(5,2)*(9+27/sig+81*k)/(1-lam/b)**2/b**2*(b/3)**(N+1)/(1-b/3)
assert s+tail<F(4,5)
assert (1-F(86,100))*(1-F(4,5))/(1+F(7,100))>F(1,40)
assert (1+F(86,100))*(1+F(4,5))/(1-F(7,100))<4
assert F(160)/(b-lam)**2*4 < 400
assert F(26,1000)*(F(160)/(b-lam)**2/b**21)**2<F(1,2)
print('PASS off-branch disk bounds; W majorant =',float(s+tail))
R0=22
c=400/b**R0
Y=[F(22),F(8,5),F(10)]
Y2={(0,1):55,(1,1):15,(0,2):155,(1,2):25,(2,2):65}
G=[F(5),F(3,2),F(3)]
G2={(0,1):35,(1,1):10,(0,2):35,(1,2):10,(2,2):20}
f=[G[i]+c*1000*Y[i] for i in range(3)]
h={(i,j):G2[i,j]+c*(2*10**6*Y[i]*Y[j]+1000*Y2[i,j]) for i,j in Y2}
n=R0-1; d=F(20,n**3); dd=F(60,n**4); den=1-d*f[2]
assert c<F(1,100) and F(10,n*n)<F(1,40) and den>0
tr,tq=d*f[0]/den,d*f[1]/den
qq=(dd*(f[1]+f[2]*tq)**2+d*(h[1,1]+2*h[1,2]*tq+h[2,2]*tq*tq))/den
rq=(dd*(f[0]+f[2]*tr)*(f[1]+f[2]*tq)+d*(h[0,1]+h[0,2]*tq+h[1,2]*tr+h[2,2]*tr*tq))/den
assert 20*tq+60*tq*tq+8*qq<F(1,2)
assert 150*tq+10*tr+60*tr*tq+8*rq<5
assert 8*tq<F(1,25)
assert F(40)/(b-lam)**2*(b**(-21)+b**(-22))<F(1,8)
print('PASS all-order derivative margins:',float(20*tq+60*tq*tq+8*qq),float(150*tq+10*tr+60*tr*tq+8*rq),float(8*tq))
