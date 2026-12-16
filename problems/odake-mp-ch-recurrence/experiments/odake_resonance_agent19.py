import sympy as s
n,t=s.symbols('n t'); a=s.Rational(5,3); b=s.Rational(5,6); b1=2*(a+b); av=1-a
fall=lambda x,k:s.prod(x-j for j in range(k))/s.factorial(k)
E=lambda x:x*(x+b1-1)
def h(x,j):
 return 2*(fall(x,2*j+2)+(a+b)*fall(x,2*j+1)+a*b*fall(x,2*j))
A=lambda x:s.factor(h(x,1)/(E(x)-E(x-2)))
B=lambda x:s.factor((h(x,2)+A(x)*h(x-2,1))/(E(x)-E(x-4)))
xi0=s.factor(2*av*b/(2*(2+2*(av+b)-1)))
mult=s.Poly((a+t-s.Rational(1,2))*((t-s.Rational(1,2))**2+xi0),t)
def Fcoeff(x,j):
 return s.factor(2*sum(mult.nth(d)*fall(x,d-2+2*j)*s.Rational(1,2)**(d-2+2*j) for d in range(4) if d-2+2*j>=0))
gamma=lambda x:Fcoeff(x,0)
u=lambda x:s.factor((Fcoeff(x,1)+A(x)*gamma(x-2))/gamma(x))
v=lambda x:s.factor((Fcoeff(x,2)+A(x)*Fcoeff(x-2,1)+B(x)*gamma(x-4))/gamma(x))
BX=(4*xi0-1)/2
r2=lambda x:s.factor(u(x)+BX-u(x+4))
r0=lambda x:s.factor(v(x)+BX*u(x)-v(x+4)-r2(x)*u(x+2))
R=lambda z:(81*z**3+666*z**2+1401*z+268)/(3456*(z+3))
assert s.factor(r0(n)-R(E(n)))==0
print('a,b,b1,xi0,BX',a,b,b1,xi0,BX)
for name,fn in [('A',A),('B',B),('gamma',gamma),('u',u),('v',v),('r2',r2),('r0',r0)]:
 val=fn(n);print(name,val,'at0',s.limit(val,n,0))
H=lambda p:s.expand((t+a)*(t+b)*(p.subs(t,t+1)-p)+(a-t)*(b-t)*(p.subs(t,t-1)-p))
Q=[]
for m in range(13):
 p=t**m
 for j in range(m-1,-1,-1):
  c=s.expand(H(p)-E(m)*p).coeff(t,j)
  if c:p+=c*t**j/(E(m)-E(j))
 p=s.expand(p);assert H(p)==s.expand(E(m)*p)
 q=s.expand((a+t-s.Rational(1,2))*((t-s.Rational(1,2))**2+xi0)*p.subs(t,t+s.Rational(1,2))+(a-t-s.Rational(1,2))*((t+s.Rational(1,2))**2+xi0)*p.subs(t,t-s.Rational(1,2)))
 q=s.expand(q/s.Poly(q,t).LC());Q.append(q)
for m in range(9):
 rem=s.expand((t**4+BX*t**2)*Q[m]);cs={}
 for j in range(m+4,max(-1,m-5),-1):
  c=rem.coeff(t,j+2);cs[j-m]=c;rem=s.expand(rem-c*Q[j])
 assert rem==0,(m,rem)
 diff=s.factor(cs[0]-r0(n).subs(n,m))
 assert diff==(s.Rational(77,864) if m==0 else 0)
 print(m,'r0',cs[0],'rational',r0(n).subs(n,m),'diff',diff)
