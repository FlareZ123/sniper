#!/usr/bin/env python3
"""Exact certificate: a pentagon with five pairwise noncongruent optima.
Fixed-precision rational interval arithmetic, with directed rounding at every operation.
"""
from fractions import Fraction as Q
from math import isqrt
S=10**45
class I:
    def __init__(self,a,b=None):
        if isinstance(a,I):
            assert b is None
            self.a,self.b=a.a,a.b
        else:
            a,b=Q(a),Q(a if b is None else b)
            self.a=Q(a.numerator*S//a.denominator,S)
            self.b=Q(-((-b.numerator*S)//b.denominator),S)
        assert self.a<=self.b
    def __add__(self,o):
        o=I(o);return I(self.a+o.a,self.b+o.b)
    __radd__=__add__
    def __neg__(self):return I(-self.b,-self.a)
    def __sub__(self,o):return self+-I(o)
    def __rsub__(self,o):return I(o)+-self
    def __mul__(self,o):
        o=I(o);t=[self.a*o.a,self.a*o.b,self.b*o.a,self.b*o.b];return I(min(t),max(t))
    __rmul__=__mul__
    def __truediv__(self,o):
        o=I(o);assert o.a*o.b>0;return self*I(1/o.b,1/o.a)
    def __rtruediv__(self,o):return I(o)/self
    def __pow__(self,n):
        assert isinstance(n,int) and n>=0
        r=I(1)
        for _ in range(n):r=r*self
        return r
    def sqrt(self):
        assert self.a>=0
        fl=lambda x:isqrt(x.numerator*S*S//x.denominator)
        return I(Q(fl(self.a),S),Q(fl(self.b)+1,S))
def pos(name,x):
    x=I(x);assert x.a>0,(name,x.a,x.b)
    print(name,'>',float(x.a))
def poly(x):return 194481*x**4+741762*x**3-1760555*x**2-2154560*x+160000
def polyder(x):return 777924*x**3+2225286*x**2-3521110*x-2154560
def sub(x,y):return (x[0]-y[0],x[1]-y[1])
def dot(x,y):return x[0]*y[0]+x[1]*y[1]
def det(x,y):return x[0]*y[1]-x[1]*y[0]
def f(pt,x):return -2*pt[0]+pt[1]*(1/x-x)
def g(pt,x):return 2*pt[0]+pt[1]*(1/x-x)

def box(l,r): return I(Q(l),Q(r))
def root_sign(name, fun, lo, hi, direction):
    z=box(lo,hi)
    pos(name+' left',-direction*fun(I(z.a)))
    pos(name+' right',direction*fun(I(z.b)))
    return z

def scale(a,P):return (a*P[0],a*P[1])
def add(P,Q):return (P[0]+Q[0],P[1]+Q[1])
def sqrtlen(P):return dot(P,P).sqrt()
def frame(A,P,sgn):
    d=sub(P,A);ell=sqrtlen(d);e=scale(1/ell,d);n=(-sgn*e[1],sgn*e[0])
    return ell, lambda Q:(dot(sub(Q,A),e),dot(sub(Q,A),n))

# Refine the same algebraic root, then take a specified asymmetric perturbation.
V=root_sign('V',poly,'0.07034018183697528225223011359','0.07034018183697528225223011360',-1)
pos('V derivative',-polyder(V)); v=V.sqrt();u=(1-V)/(2*v);z=v*Q(10001,10000);t=(1-u*z)/(u+z)
co=(1-u*u)/(1+u*u);si=2*u/(1+u*u)
def E(k,V):return k*k*(1+V)*(2*k+1-k*k*V)/(1+k*k*V)**2
def params(name,s,lo,hi):
    k=root_sign(name+' k',lambda k:E(k,s*s)-u*u,lo,hi,1)
    w=k*s;r=(1+k*k*s*s)/(k*k*(1+s*s));a=r*u;p=w*a*a/(1+a*a);q=u*s*s/(1+s*s)
    for tag,val in [('k-1',k-1),('a-1',a-1),('u-a',u-a),('w-s',w-s),('1-w',1-w),('1-a*w',1-a*w),('a-q',a-q),('D0 gap',4-(1+a*a)*(1+w*w)),('third below one',1-(1-a*w)/(a+w)),('E_k sign',-(s*s*k**3+3*s*s*k*k-3*k-1))]:pos(name+' '+tag,val)
    return w,a,p,q
wz,az,pz,qz=params('a',z,'1.05000926132299841726','1.05000926132299841728')
wt,at,pt,qt=params('b',t,'1.04999074019767302557','1.04999074019767302559')
O=(I(0),I(0)); Astar=((1-u*z)/2,I(0)); Bstar=scale((1-u*t)/2,(co,si)); P=scale(1/(z+t),add(scale(t,Astar),scale(z,Bstar)))
A=(pt/si,I(0));B=scale(pz/si,(co,si));
for name,val in [('A inside',Astar[0]-A[0]),('B inside',sqrtlen(Bstar)-sqrtlen(B)),('u>1',u-1),('az<at',at-az)]:pos(name,val)

# Choose independent truncation ratios by the exact value and stationarity equations
# on the two formerly unused bases AP and BP. Root variable is right half-angle.
def trunc(name,A,B,sgn,lo,hi):
    ell,xy=frame(A,P,sgn);X,H=xy(O);Y,J=xy(B)
    def data(y):
        x=J*(1+1/y**2);p=y*x*x/(1+x*x);r=1-p/H
        F=p/H*(-2*X+H*(1/x-x))+2*Y-1+2*J/y
        return F,x,p,r
    fun=lambda y:data(y)[0]
    # root signs may be increasing or decreasing; choose explicit orientation.
    left,right=I(Q(lo)),I(Q(hi));print(name,'root endpoint displays',float(fun(left).a),float(fun(right).b))
    direction=1 if fun(left).b<0 else -1
    y=root_sign(name+' y',fun,lo,hi,direction)
    _,x,p,r=data(y); c=H/((X*X+H*H).sqrt()+X)
    for tag,val in [('H',H),('J',J),('r',r),('1-r',1-r),('x-J',x-J),('c-x',c-x),('1-xy',1-x*y),('1-x',1-x),('1-y',1-y),('small-x', (1-r)*(-2*X+H*(1/J-J))+2*ell-1),('G(J)',(1-r)*(-2*X+H*(1/J-J))+2*Y-1),('G(c)',2*Y-1+2*(J*(c-J)).sqrt()),('Gsecond(x)',2*p/x**3-J.sqrt()/(2*(x-J)*(x-J).sqrt()))]:pos(name+' '+tag,val)
    return r,x,y,(1-x*y)/(x+y),xy
ra,xa,ya,apexa,xyap=trunc('AP',A,B,1,'0.37635149890829','0.37635149890831')
rb,xb,yb,apexb,xypb=trunc('BP',B,A,-1,'0.37644709902072','0.37644709902074')
A0=scale(ra,A);B0=scale(rb,B);pts=[A0,A,P,B,B0]
for j in range(5):pos('pentagon cross '+str(j),det(sub(pts[(j+1)%5],pts[j]),sub(pts[(j+2)%5],pts[(j+1)%5])))
for name,val in [('apexb>1',apexb-1),('apexa>apexb',apexa-apexb),('az>apexa',az-apexa),('at>az',at-az),('u>at',u-at)]:pos(name,val)
# Check the strict active supports on the new AP and BP minima.
for name,xy,x,y,F,G in [('AP',xyap,xa,ya,0,3),('BP',xypb,xb,yb,4,1)]:
    Qs=list(map(xy,pts))
    for j in range(5):
        if j!=F:pos(name+' f margin '+str(j),f(Qs[F],x)-f(Qs[j],x))
        if j!=G:pos(name+' g margin '+str(j),g(Qs[G],y)-g(Qs[j],y))
# Original two shared bases. The origins of these frames are O, not polygon vertices.
# For x<=u use the old G from the far endpoint B; for x>=u use the near
# endpoint B0 and then the constant from A0. The near endpoint support is
# concave after u (u>2q), and its final value is strictly positive.
for name,base,other,sgn,s,w,a,p,q,rs,ro,ia,ib,ib0,ia0 in [
    ('OA',A,B,1,z,wz,az,pz,qz,ra,rb,1,3,4,0),
    ('OB',B,A,-1,t,wt,at,pt,qt,rb,ra,3,1,0,4)]:
    _,xy=frame(O,base,sgn);Qs=list(map(xy,pts));Aq=Qs[ia];Bq=Qs[ib];Pq=Qs[2]
    for j in range(5):
        if j!=ib:pos(name+' single f margin '+str(j),f(Bq,a)-f(Qs[j],a))
        if j!=2:
            pos(name+' single g margin '+str(j),g(Pq,w)-g(Qs[j],w));pos(name+' middle g margin '+str(j),g(Pq,s)-g(Qs[j],s))
    for j in [ia,ia0,2]:pos(name+' middle f margin '+str(j),-f(Qs[j],u))
    pos(name+' small-x',f(Bq,q)+2*Aq[0]-1)
    pos(name+' G(q)',f(Bq,q)+2*Pq[0]-1)
    # f_B0(c)=-2 A0_x, so c solves c-1/c=(2 A0_x-2 B0_x)/p0.
    p0=ro*p;h0=(2*Qs[ia0][0]-2*Qs[ib0][0])/p0;c=(h0+(h0*h0+4).sqrt())/2
    for tag,val in [('c-u',c-u),('u-2q',u-2*q),('minus G0second(u)',q.sqrt()/(2*(u-q)*(u-q).sqrt())-2*p0/u**3),('G0(c)',-2*Qs[ia0][0]+2*Pq[0]-1+2*(q*(c-q)).sqrt())]:pos(name+' '+tag,val)
# Last base B0->A0. Use equal-height points on B0--B and A0--A.
# A rational fixed common height below both top endpoints avoids min interval ambiguity.
_,xy=frame(B0,A0,1); Xb,Hb=xy(B);Xa,Ha=xy(A);X0a,H0a=xy(A0)
h=Q(23,1000)
pos('cut Hb-h',Hb-h);pos('cut Ha-h',Ha-h)
left=Xb*h/Hb;right=X0a+(Xa-X0a)*h/Ha;D=2*(right-left)
pos('cut D',D);pos('cut D<1',1-D);pos('cut strict AMGM bound',27*D*h*h-(1-D)**3)
print('PASS: exact asymmetric pentagon, all five largest half-angle tangents distinct')
