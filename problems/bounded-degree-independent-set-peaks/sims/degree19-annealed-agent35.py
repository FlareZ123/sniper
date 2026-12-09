from fractions import Fraction as Q
from math import factorial

# Exact rational log intervals; no floating-point comparison is used.
def require(c,m):
    if not c: raise RuntimeError(m)
def log_unit(x):
    require(1<=x<=2,'log unit range')
    z=(x-1)/(x+1)
    s=sum((2*z**(2*j+1)/(2*j+1) for j in range(32)),Q(0))
    e=2*z**65/(65*(1-z*z))
    return s,s+e
L2=log_unit(Q(2))
def log_interval(x):
    n=0
    while x<1: x*=2; n-=1
    while x>2: x/=2; n+=1
    a,b=log_unit(x)
    return (a+n*(L2[0] if n>=0 else L2[1]), b+n*(L2[1] if n>=0 else L2[0]))
def lo(x): return log_interval(x)[0]
def hi(x): return log_interval(x)[1]
def ep_lower(q): return sum((q**i/factorial(i) for i in range(33)),Q(0))

R=Q(1991,1000); a=Q(993,1000); theta=Q(5,4); alpha=Q(11,10)
r=16; d=r*(r+1); delta=Q(1,4000)
Rtrue=Q(2249,1129); lamtrue=Rtrue-1
require(Rtrue>R and lamtrue<a,'ordinary ratios')
require(1+Q(3,5)*lamtrue>R/theta,'marked ratio')
require(Q(1120,2249)>Q(49,100),'majority occupancy')
require((1-delta)**(d+1)>1/alpha,'telescope')
v0=alpha*a/R**14; v1=alpha*a/R**11; C0=4*d*v0; C1=4*d*v1
require(C0<1 and C1<1,'convergence')
small=theta*v0/(1-C0)+theta*v1*C1**20/(1-C1)
require(small<delta/2 and small<Q(1,5000),'small sum')
print('small sum',float(small))
x=Q(1,25000); z=11
B=z-(z-1)*lo(Q(z-1))+Q(r+z-1,2)*hi(z/(1-2*x))+Q(r-z-1,2)*hi(x)
require(B<-1,'small expansion endpoint')
require(-hi(Q(z-1))-hi(x)/2>0,'z derivative')
require(Q(3,2)*hi(Q(2))+8*hi(Q(7,8))<0,'rectangle exponent')

# Annealed bound G(x)/x on all five rational intervals.
rows=[(40,3181,188,47),(3181,60990,125,20),(60990,162103,105,4),
      (162103,234461,100,0),(234461,250000,101,1)]
M=10**6; prev=40
for aa,bb,uu,yy in rows:
    require(aa==prev and aa<bb,'coverage'); prev=bb
    l,h,u,y=Q(aa,M),Q(bb,M),Q(uu,100),Q(yy,100)
    bm=2*(u-1)-2*u*y+(u-1)**2*l
    bp=2*(u-1)-2*u*y+(u-1)**2*h
    Pmin=1+min(l*bm,l*bp,h*bm,h*bp)
    Pmax=1+max(l*bm,l*bp,h*bm,h*bp)
    require(Pmin>0,'positive tangent P')
    q=r*u*h/Pmin
    f=hi((1+(R-1)/ep_lower(q))/R)
    require(f<0,'negative f difference')
    U=-lo(l)-(1-l)/l*lo(1-l)+hi(a*alpha/R)+Q(r,2)/l*hi(1+l*bp)-r*lo(u)+r*u*y/Pmin+(1-h)*r*u/Pmax*f/q
    require(U<-Q(1,30),'annealed interval')
    print('interval',aa,bb,uu,yy,'upper',float(U))
require(prev==M//4,'coverage end')
require(lo(alpha)/100-Q(1,5000)>Q(1,1500),'minority tail')
require(2**5*Q(4,5)**16<1,'majority tail')
print('PASS degree 19 constants')
