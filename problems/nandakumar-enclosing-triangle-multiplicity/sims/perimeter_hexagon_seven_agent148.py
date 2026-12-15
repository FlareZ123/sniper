#!/usr/bin/env python3
"""Exact rational-interval certificate for seven noncongruent global minima.

No numerical optimizer, float decision, external dependency, or sampled
geometric search is used. See the accompanying manuscript for the root and
one-variable perimeter identities. All interval endpoints are dyadic integers.
"""
from dataclasses import dataclass
from fractions import Fraction
from math import isqrt

S=1<<192

def ceil(a,b):
    assert b>0
    return -((-a)//b)

@dataclass(frozen=True,slots=True)
class I:
    l:int
    h:int
    def __post_init__(self):assert self.l<=self.h
    def __add__(a,b):
        b=iv(b);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-iv(b)
    def __rsub__(a,b):return iv(b)+-a
    def __mul__(a,b):
        b=iv(b);p=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(p)//S,ceil(max(p),S))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=iv(b)
        if b.h<0:return (-a)/(-b)
        assert b.l>0,(a,b)
        p=((a.l*S,b.l),(a.l*S,b.h),(a.h*S,b.l),(a.h*S,b.h))
        return I(min(x//y for x,y in p),max(ceil(x,y) for x,y in p))
    def __rtruediv__(a,b):return iv(b)/a
    def sq(a):
        l=min(a.l*a.l,a.h*a.h) if a.l*a.h>0 else 0
        return I(l//S,ceil(max(a.l*a.l,a.h*a.h),S))
    def sqrt(a):
        assert a.l>=0,a
        l=isqrt(a.l*S);h=isqrt(a.h*S)
        return I(l,h+(h*h<a.h*S))
    def cube(a):return a.sq()*a
    def approx(a):return f'[{a.l/S:.14g},{a.h/S:.14g}]' # display only

def iv(x):
    if isinstance(x,I):return x
    x=Fraction(x)
    return I(x.numerator*S//x.denominator,ceil(x.numerator*S,x.denominator))

def box(a,b):return I(iv(a).l,iv(b).h)
def point(x):return I(x,x)
N=0

def pos(x,msg):
    global N
    assert iv(x).l>0,(msg,iv(x).approx())
    N+=1

def neg(x,msg):pos(-x,msg)
def eq_enclosed(x,msg):
    # Diagnostic only: exact equalities used in the proof are algebraic.
    x=iv(x);assert x.l<=0<=x.h,(msg,x.approx())

def root_sign(f,X,tag):
    """IVT, either endpoint sign orientation, all parameters in their boxes."""
    L=f(point(X.l));R=f(point(X.h))
    if L.h<0:neg(L,tag+' low');pos(R,tag+' high')
    else:pos(L,tag+' low');neg(R,tag+' high')
    return X

def increasing_root(f,X,tag,refine=True):
    """Bracket a unique monotone root; derivative positivity proved by caller.
    Endpoint signs are uniform; keep lower and upper tests independent.
    """
    neg(f(point(X.l)),tag+' bracket lower');pos(f(point(X.h)),tag+' bracket upper')
    if not refine:return X
    l,h=X.l,X.h
    for _ in range(160):
        if h-l<=1:break
        m=(l+h)//2
        if f(point(m)).h<0:l=m
        else:h=m
    lo=l
    l,h=X.l,X.h
    for _ in range(160):
        if h-l<=1:break
        m=(l+h)//2
        if f(point(m)).l>0:h=m
        else:l=m
    return I(lo,h)

# Exact algebraic construction. u,v rational, w determined by angle sum.
u=iv('1.75245');v=iv('0.349249');w=(1-u*v)/(u+v)
pos(w,'w positive');pos(u-1,'obtuse peak');pos(1-v,'v acute');pos(1-w,'w acute')
sigma=2*u/(1+u.sq());Q=(u.sq()-1)/(1+u.sq())

def E(k,s):return k.sq()*(1+s.sq())*(2*k+1-k.sq()*s.sq())/(1+k.sq()*s.sq()).sq()
def leg(s,K,tag):
    pos(K-1,tag+' k>1')
    pos(3*K+1-s.sq()*K.sq()*(K+3),tag+' stable derivative')
    k=increasing_root(lambda k:E(k,s)-u.sq(),K,tag)
    x=u*(1+k.sq()*s.sq())/(k.sq()*(1+s.sq()));y=k*s
    return k,x,y
kv,xv,yv=leg(v,box('1.08743528229741251516368191916090753963','1.08743528229741251516368191916090753965'),'v leg')
kw,xw,yw=leg(w,box('1.02750658755245327479759142119355194246','1.02750658755245327479759142119355194249'),'w leg')
a=2*yw*xw.sq()/((1+xw.sq())*sigma)
b=2*yv*xv.sq()/((1+xv.sq())*sigma)
c=w.sq()*(1+u.sq())/(1+w.sq());d=v.sq()*(1+u.sq())/(1+v.sq())
O=(iv(0),iv(0));e1=(iv(1),iv(0));e2=(-Q,sigma)

def add(A,B):return tuple(x+y for x,y in zip(A,B))
def sub(A,B):return tuple(x-y for x,y in zip(A,B))
def mul(t,A):return tuple(t*x for x in A)
def dot(A,B):return sum(x*y for x,y in zip(A,B))
def norm(A):return (A[0].sq()+A[1].sq()).sqrt()
def rot(A):return (-A[1],A[0])
def cross(A,B):return A[0]*B[1]-A[1]*B[0]
def unit(t):return ((1-t.sq())/(1+t.sq()),2*t/(1+t.sq()))
A=mul(a,e1);B=mul(b,e2);W=add(mul(c,e1),mul(d,e2))

eD=mul(1/norm(sub(W,A)),sub(W,A));nD=rot(eD)
X=dot(sub(O,A),eD);H=dot(sub(O,A),nD)
Y=dot(sub(B,A),eD);J=dot(sub(B,A),nD)
C0=X/H;delta=1-Y

def Ddata(z):
    x=J*(1+z.sq())/2;p=2*x.sq()/(z*(1+x.sq()))
    qx=-delta+J*z+p*(1/x-x)/2
    return x,p,qx-C0*p
zD=root_sign(lambda z:Ddata(z)[2],box('4.16290336269879987770694715371668','4.16290336269879987770694715371669'),'D root')
xD,pD,_=Ddata(zD);yD=1/zD
a0=a*(1-pD/H);A0=mul(a0,e1)

# Three independent orientation IVTs. At fixed t, the stable cubic has
# a unique simple root in a uniform B-box. Refine separately at each end
# of the t-bracket to prove opposite product-residual signs.
def data(t,Z,L,R):
    e=unit(t);n=rot(e)
    p=dot(sub(L,Z),n);q=dot(sub(R,Z),n);Delta=dot(sub(R,L),e)
    V=sub(R,L);L2=V[0].sq()+V[1].sq()
    return p,q,Delta,L2

def cubic(bb,D,L2):return bb.cube()-(L2+2*D)*bb+2*L2

def product(bb,p,q,D):return p*q*bb.sq()-(1-bb)*((bb-D).sq()+(q-p).sq())

def orientation(T,BB,Z,L,R,tag):
    p,q,D,L2=data(T,Z,L,R)
    pos(3*BB.sq()-L2-2*D,tag+' cubic derivative')
    Bwide=increasing_root(lambda bb:cubic(bb,D,L2),BB,tag+' uniform cubic')
    def resid(t):
        p,q,D,L2=data(t,Z,L,R)
        bb=increasing_root(lambda bb:cubic(bb,D,L2),BB,tag+' endpoint cubic')
        return product(bb,p,q,D)
    root_sign(resid,T,tag+' product root')
    pos(p,tag+' p');pos(q,tag+' q');pos(1-Bwide,tag+' m');pos(Bwide,tag+' B');pos(Bwide-D,tag+' k')
    pos(Bwide.cube()-L2,tag+' stable root')
    return T,Bwide

tL,BL=orientation(box('-.3909492505840592877227070630','-.3909492505840592877227070629'),box('.9297','.9299'),A0,B,A,'L')
eL=unit(tL);nL=rot(eL);b0=dot(A0,nL)/dot(e2,nL);B0=mul(b0,e2)
tC,BC=orientation(box('3.10972712125248529081436','3.10972712125248529081438'),box('.9106','.9108'),W,A,B0,'C')
tE,BE=orientation(box('3.53752917052215246544910','3.53752917052215246544912'),box('.8826','.8828'),B,A,B0,'E')
eC=unit(tC);eE=unit(tE);lam=cross(sub(B,W),eE)/cross(eC,eE);YY=add(W,mul(lam,eC))
P=[A0,A,W,YY,B,B0]

# Convexity, peak containment and peak base extouches.
for i in range(6):
    edge=sub(P[(i+1)%6],P[i]);pos(dot(edge,edge),'edge nonzero')
    for j in range(6):
        if j not in (i,(i+1)%6):pos(cross(edge,sub(P[j],P[i])),f'convex {i},{j}')
Astar=mul(1-u*v,e1);Bstar=mul(1-u*w,e2)
for i in (0,1,3,4,5):pos(cross(sub(Bstar,Astar),sub(P[i],Astar)),f'peak free-side strict {i}')
eq_enclosed(cross(sub(Bstar,Astar),sub(W,Astar)),'peak W collinear')
pos(a0,'a0');pos(b0,'b0');pos(a-a0,'a-a0');pos(b-b0,'b-b0')
pos(u*w-a0,'peak A extouch lower');pos(a-u*w,'peak A extouch upper')
pos(u*v-b0,'peak B extouch lower');pos(b-u*v,'peak B extouch upper')
pos(1-u*v-a,'peak A bound');pos(1-u*w-b,'peak B bound')

# Reconstruct angles from the stable cubic+product. See the exact
# trigonometric/algebraic sufficiency argument in the manuscript.
def tangents(t,bb,Z,L,R):
    p,q,D,L2=data(t,Z,L,R);m=1-bb;k=bb-D
    ca=(k+(q.sq()-p.sq())/k)/(2*m);cb=(k-(q.sq()-p.sq())/k)/(2*m)
    pos(1-ca,'cos A <1');pos(1+ca,'cos A >-1');pos(1-cb,'cos B <1');pos(1+cb,'cos B >-1')
    return p/(m*(1+ca)),q/(m*(1+cb))

# Base 4 is reflected, hence both leg bases are near-to-far.
angles=[(xv,yv),(xD,yD),tangents(tC,BC,W,A,B0),tangents(tE,BE,B,A,B0),(xw,yw),tangents(tL,BL,A0,B,A)]
contacts=[(4,2),(0,4),(1,5),(1,5),(1,2),(4,1)]

# Coordinate scale 1/2: target perimeter is 1. Supports of base
# endpoints are exactly zero height; don't infer this from rounding.
P2=[mul(iv('0.5'),p) for p in P]

def frame(i,rev=False):
    Z=P2[(i+1)%6] if rev else P2[i];ZZ=P2[i] if rev else P2[(i+1)%6]
    ell=norm(sub(ZZ,Z));e=mul(1/ell,sub(ZZ,Z));n=mul(-1 if rev else 1,rot(e))
    X=[dot(sub(p,Z),e) for p in P2];H=[dot(sub(p,Z),n) for p in P2]
    j,k=((i+1)%6,i) if rev else (i,(i+1)%6)
    X[j]=iv(0);X[k]=ell;H[j]=H[k]=iv(0)
    for l in range(6):
        if l not in (j,k):pos(H[l],f'frame {i} positive height {l}')
    return X,H,ell

frames=[];largest=[]
for i,(x,y) in enumerate(angles):
    X,H,ell=frame(i,i==4);frames.append((X,H,ell));L,R=contacts[i]
    pos(x,f'{i} x');pos(y,f'{i} y');pos(1-x*y,f'{i} positive apex')
    pos(4-(1+x.sq())*(1+y.sq()),f'{i} stable D<4')
    z=(1-x*y)/(x+y)
    F=[-2*X[j]+H[j]*(1/x-x) for j in range(6)]
    G=[2*X[j]+H[j]*(1/y-y) for j in range(6)]
    for j in range(6):
        if j!=L:pos(F[L]-F[j],f'{i} strict left {j}')
        if j!=R:pos(G[R]-G[j],f'{i} strict right {j}')
    # Extouch of the opposite excircle on this base; strict is stronger
    # than needed for the global lower bound.
    ext=X[L]-H[L]*(1/x-x)/2+x*z/2
    pos(ext,f'{i} extouch before');pos(ell-ext,f'{i} extouch after')
    eq_enclosed(F[L]+G[R]+x*y-1,f'{i} algebraic cost')
    eq_enclosed(H[L]-y*x.sq()/(1+x.sq()),f'{i} algebraic stationarity left')
    eq_enclosed(H[R]-x*y.sq()/(1+y.sq()),f'{i} algebraic stationarity right')
    vals=[x,y,z];k=max(range(3),key=lambda j:vals[j].l)
    for j in range(3):
        if j!=k:pos(vals[k]-vals[j],f'{i} unique largest tangent')
    largest.append(vals[k])
    print('base',i,'angles',x.approx(),y.approx(),z.approx())
# Distinct largest tangents => seven pairwise noncongruent triangles.
largest.append(u)
order=sorted(range(7),key=lambda j:largest[j].l)
for i,j in zip(order,order[1:]):pos(largest[j]-largest[i],'distinct largest tangents')
print('largest order',order)

# Global minimality. For chosen left vertex L and right vertex R,
# G_{L,R}(x)=-2 X_L+p(1/x-x)+2 X_R-1+2 sqrt(q(x-q)).
# On x>q, F >= G by AM-GM. On x<=q, use f_L(q)+2 ell-1.
# G'' changes sign at most twice, -,+,-; a known strict local minimum
# with endpoint values >=0 yields an exact interval global bound.
def Gval(X,H,L,R,x):
    p=H[L];q=H[R]
    rad=q*(x-q)
    # At exact x=q use the specialized G(q) expression below.
    return -2*X[L]+p*(1/x-x)+2*X[R]-1+2*rad.sqrt()

def Gq(X,H,L,R):
    q=H[R];return -2*X[L]+H[L]*(1/q-q)+2*X[R]-1

def Gpp(H,L,R,x):
    p=H[L];q=H[R];d=x-q
    return 2*p/x.cube()-q.sqrt()/(2*d*d.sqrt())

def small(X,H,ell,L,R,tag):
    q=H[R];pos(q,tag+' q');pos(H[L],tag+' p')
    pos(-2*X[L]+H[L]*(1/q-q)+2*ell-1,tag+' small x')
    pos(Gq(X,H,L,R),tag+' G(q)')

def c_zero(X,H,L):return H[L]/((X[L].sq()+H[L].sq()).sqrt()+X[L])

def local_min(X,H,L,R,x,upper,tag):
    pos(x-H[R],tag+' x>q');pos(upper-x,tag+' upper>x');pos(Gpp(H,L,R,x),tag+' Gpp(x)')

for i in range(6):
    X,H,ell=frames[i];L,R=contacts[i];x,y=angles[i];tag=f'global {i}'
    small(X,H,ell,L,R,tag)
    if i in (0,4):
        # Two roots x_s and u: G_L(x_s)=G_L'(x_s)=G_L(u)=0.
        local_min(X,H,L,R,x,u,tag)
        # For x>=u use the other endpoint of the same opposite leg.
        NN=5 if i==0 else 0;c0=c_zero(X,H,NN)
        pos(u-2*H[R],tag+' u>2q');pos(c0-u,tag+' c>u')
        neg(Gpp(H,NN,R,u),tag+' concave beyond u')
        pos(Gval(X,H,NN,R,c0),tag+' G_near(c)>0')
        eq_enclosed(Gval(X,H,L,R,u),tag+' peak zero')
        eq_enclosed(Gval(X,H,NN,R,u),tag+' near peak zero')
    elif i==3:
        # E-base exceptional far tail. First G_A,B0 on [q,5].
        five=iv(5);nine=iv(9)
        local_min(X,H,L,R,x,five,tag)
        pos(Gval(X,H,L,R,five),tag+' G(5)>0')
        # Switch only the right lower support to A0. The lower bound
        # G_A,A0 is increasing on [5,9] by this uniform derivative bound.
        RR=0;q2=H[RR];pos(five-q2,tag+' five>q2')
        pos(Gval(X,H,L,RR,five),tag+' switched G(5)>0')
        pos((q2/(nine-q2)).sqrt()-H[L]*(1+1/five.sq()),tag+' switched derivative positive')
        # For x>=9, f>=0 and the right AM-GM bound increases.
        pos(2*X[RR]-1+2*(q2*(nine-q2)).sqrt(),tag+' large x')
    else:
        # Standard one-singleton case: beyond c use f>=0.
        c0=c_zero(X,H,L)
        local_min(X,H,L,R,x,c0,tag)
        pos(Gval(X,H,L,R,c0),tag+' G(c)>0')
    print('global base',i,'PASS')

print('CERTIFIED seven distinct globally least-perimeter enclosing triangles;',N,'strict interval signs')
print('vertices (semiperimeter one):')
for i,p in enumerate(P):print(i,p[0].approx(),p[1].approx())
