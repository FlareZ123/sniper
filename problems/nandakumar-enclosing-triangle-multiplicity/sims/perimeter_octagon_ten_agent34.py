#!/usr/bin/env python3
"""Exact rational-interval certificate: asymmetric octagon, ten pairwise noncongruent perimeter minima.
Integer dyadic intervals, interval automatic differentiation, exact rational
matrix inverse and a contraction proof. No floating-point proof decisions.
"""
from dataclasses import dataclass
from fractions import Fraction as Q
from math import isqrt

S=1<<192
D=24

def ceil(a,b):
    assert b>0
    return -((-a)//b)

@dataclass(frozen=True,slots=True)
class I:
    l:int
    h:int
    def __post_init__(self):assert self.l<=self.h
    def __add__(a,b):
        if isinstance(b,A):return NotImplemented
        b=iv(b);return I(a.l+b.l,a.h+b.h)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l)
    def __sub__(a,b):return a+-b
    def __rsub__(a,b):return iv(b)+-a if not isinstance(b,A) else NotImplemented
    def __mul__(a,b):
        if isinstance(b,A):return NotImplemented
        b=iv(b);p=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(p)//S,ceil(max(p),S))
    __rmul__=__mul__
    def __truediv__(a,b):
        if isinstance(b,A):return NotImplemented
        b=iv(b)
        if b.h<0:return (-a)/(-b)
        assert b.l>0,(a,b)
        p=((a.l*S,b.l),(a.l*S,b.h),(a.h*S,b.l),(a.h*S,b.h))
        return I(min(x//y for x,y in p),max(ceil(x,y) for x,y in p))
    def __rtruediv__(a,b):return iv(b)/a if not isinstance(b,A) else NotImplemented
    def sq(a):
        l=min(a.l*a.l,a.h*a.h) if a.l*a.h>0 else 0
        return I(l//S,ceil(max(a.l*a.l,a.h*a.h),S))
    def sqrt(a):
        assert a.l>=0,a
        l=isqrt(a.l*S);h=isqrt(a.h*S)
        return I(l,h+(h*h<a.h*S))
    def mag(a):return max(abs(a.l),abs(a.h))
    def mid(a):return Q(a.l+a.h,2*S)
    def approx(a):return f'[{a.l/S:.14g},{a.h/S:.14g}]' # display only

def iv(x):
    if isinstance(x,I):return x
    x=Q(x);return I(x.numerator*S//x.denominator,ceil(x.numerator*S,x.denominator))

@dataclass(frozen=True,slots=True)
class A:
    v:I
    d:tuple
    def __add__(a,b):
        b=ad(b);return A(a.v+b.v,tuple(x+y for x,y in zip(a.d,b.d)))
    __radd__=__add__
    def __neg__(a):return A(-a.v,tuple(-x for x in a.d))
    def __sub__(a,b):return a+-ad(b)
    def __rsub__(a,b):return ad(b)+-a
    def __mul__(a,b):
        b=ad(b);return A(a.v*b.v,tuple(x*b.v+a.v*y for x,y in zip(a.d,b.d)))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=ad(b);v=a.v/b.v
        return A(v,tuple((x-v*y)/b.v for x,y in zip(a.d,b.d)))
    def __rtruediv__(a,b):return ad(b)/a

def ad(x):return x if isinstance(x,A) else A(iv(x),(iv(0),)*D)
def independent(x,j):return A(x,tuple(iv(i==j) for i in range(D)))

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def mul(s,a):return tuple(s*x for x in a)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def rot(a):return (-a[1],a[0])
def unit(t):return ((1-t*t)/(1+t*t),2*t/(1+t*t))

# Exact rational peak shape, with semiperimeter one.
p=iv('0.282864');q=iv('0.256875');U=(1-p*q)/(p+q);bh=1/U
rh=iv('0.00001')
L0=(5,6,7,7,1,2,3,3);R0=(3,3,4,5,7,7,0,1)

def data(x):
    P,Qq,wx,wy,ch,dh,Ch,Dh=x[:8];W=(wx,wy)
    V=(1-P*Qq)/(P+Qq);sh=(rh+1/V)/(1-rh/V);vh=(rh+P)/(1-rh*P)
    n=[unit(t) for t in (iv(0),ch,dh,bh)]+[mul(-1,unit(t)) for t in (rh,Ch,Dh,sh)]
    e=list(map(rot,n));h0=2*U*p*p/(1+p*p);hb=2*U*q*q/(1+q*q)
    h4=dot(n[4],W)+2*V*P*P/(1+P*P);h7=dot(n[7],W)+2*V*Qq*Qq/(1+Qq*Qq)
    h=[h0,dot(n[1],W),dot(n[2],W),hb,h4,iv(0),iv(0),h7]
    A0=[add(mul(h[i],n[i]),mul((h[(i+1)%8]-h[i]*dot(n[i],n[(i+1)%8]))/dot(e[i],n[(i+1)%8]),e[i])) for i in range(8)]
    A0[1]=W;A0[5]=(iv(0),iv(0))
    return A0,n,e,h,V,vh,sh

def f(x):
    V,n,e,h,_,_,_=data(x);r=[]
    for i in range(8):
        u,v=x[8+2*i:10+2*i];l,rr=L0[i],R0[i]
        H=h[i]-dot(n[i],V[l]);J=h[i]-dot(n[i],V[rr]);X=dot(e[i],V[l]);Y=dot(e[i],V[rr])
        r += [H-2*v*u*u/(1+u*u),J-2*u*v*v/(1+v*v),-2*X+H*(1/u-u)+2*Y+J*(1/v-v)+2*u*v-2]
    return r

center_strings='''0.282854621763605820175033661659594664179155697436
0.256883382952614451385159416908744034617428774341
0.0863092448220984506305593650649667222897080584381
-0.00127190941760829607322547727514135266375390098012
0.255492558399643071896223807860066503444027510755
0.29598265922445149964417642369746621529045792655
0.255490348922736016656680793241248349444580794335
0.295981280213167199719342034788733297509715118433
0.293750437709502566035266341406206401930585924947
1.60239689059324753933368100950486385765620177025
0.267090221971788442224484687193222112954563261991
0.354277377020511092487605404227658169965661027137
0.284261149488082542572494143639114569727878020678
0.294384532256648652242578307778547007369307209861
1.62623876802433076538861363743786993082678902502
0.264525914308189171302430359432389215124384045113
0.293740221594964767243026171154864610740364765231
1.60240413265589758730436999471511873508054116655
0.267080890971280837727202993539691537975082869519
0.354292914538876225982390480142411479599381681571
0.284251265865240053868695675041636214212546709803
0.294394518369086420634301762249971338510442711621
1.62622969787210836790698863704325727574498070697
0.264535635334651337830319218128106097826191965046'''.splitlines()
# Actual center is a dyadic point, not the decimal interval; radius is 2^-100.
c=[I(iv(z).l,iv(z).l) for z in center_strings]
r=1<<92
box=[I(a.l-r,a.h+r) for a in c]
Fc=f([independent(x,j) for j,x in enumerate(c)])
Fb=f([independent(x,j) for j,x in enumerate(box)])
# Exact rational inverse of the midpoint Jacobian.
M=[[v.mid() for v in a.d]+[Q(i==j) for j in range(D)] for i,a in enumerate(Fc)]
for j in range(D):
    i=max(range(j,D),key=lambda i:abs(M[i][j]));M[j],M[i]=M[i],M[j]
    z=M[j][j];assert z!=0
    M[j]=[v/z for v in M[j]]
    for i in range(D):
        if i!=j:
            z=M[i][j];M[i]=[a-z*b for a,b in zip(M[i],M[j])]
Y=[[iv(v) for v in a[D:]] for a in M]
err=max(sum((iv(i==j)-sum(Y[i][k]*Fb[k].d[j] for k in range(D))).mag() for j in range(D)) for i in range(D))
res=max(sum(Y[i][k]*Fc[k].v for k in range(D)).mag() for i in range(D))
# Norm of I-YDf <=1/4; center displacement <= radius/4.
assert 4*err<S,(err,S)
assert 4*res<r,(res,r)
print('contraction root: PASS; derivative and displacement both strictly <1/4 (relative radius)')

# All subsequent strict tests hold on the entire root box.
NTEST=0

def pos(x,tag):
    global NTEST
    x=iv(x);assert x.l>0,(tag,x.approx());NTEST+=1

def neg(x,tag):pos(-x,tag)

def checkzero(x,tag):
    x=iv(x);assert x.l<=0<=x.h,(tag,x.approx())

V,n,e,h,Us,vh,sh=data(box)
P,Qq,wx,wy,ch,dh,Ch,Dh=box[:8];W=(wx,wy)
for z,tag in [(p,'p'),(q,'q'),(P,'P'),(Qq,'Q'),(ch,'c'),(vh-ch,'c<free S'),(dh-vh,'free S<d'),(bh-dh,'d<b'),(Ch-rh,'C>r'),(p-Ch,'C<free T'),(Dh-p,'free T<D'),(sh-Dh,'D<s'),(U-1,'obtuse T'),(Us-1,'obtuse S'),((1+U.sq())*(1+p.sq())-4,'T high p'),((1+U.sq())*(1+q.sq())-4,'T high q'),((1+Us.sq())*(1+P.sq())-4,'S high P'),((1+Us.sq())*(1+Qq.sq())-4,'S high Q')]:pos(z,tag)
for i in range(8):
    pos(dot(e[i],n[(i+1)%8]),f'normal {i} positive gap sine')
    pos(dot(sub(V[i],V[(i-1)%8]),e[i]),f'edge {i} length')
    for j in range(8):
        if j not in (i,(i-1)%8):pos(h[i]-dot(n[i],V[j]),f'convex {i},{j}')
# Peak T: two supports at 0,b, free line through W0=0.
nt=unit(p);et=rot(nt);x=p*q;y=U*q;z=U*p
N=add(mul(-z,et),mul(x,e[0]));F=sub(mul(y,et),mul(x,e[3]))
# Peak S: rotate the local peak by pi+r about its free contact W.
nv=unit(vh);ev=rot(nv);xs=P*Qq;ys=Us*Qq;zs=Us*P
NS=add(W,add(mul(zs,ev),mul(xs,e[4])));FS=add(W,sub(mul(-ys,ev),mul(xs,e[7])))
for j in range(8):
    if j!=5:pos(dot(nt,V[j]),f'T free-side {j}')
    if j!=1:pos(dot(nv,sub(W,V[j])),f'S free-side {j}')
for i,Cp in [(0,N),(3,F),(4,NS),(7,FS)]:
    pos(dot(sub(Cp,V[(i-1)%8]),e[i]),f'peak extouch {i} before')
    pos(dot(sub(V[i],Cp),e[i]),f'peak extouch {i} after')
# Both peak triangles' supporting lines and costs are exact tangent identities.

# Half-scale coordinates, target perimeter 1, with base left endpoint origin.
frames=[];largest=[]
for i in range(8):
    u,v=box[8+2*i:10+2*i];L,R=L0[i],R0[i]
    rev=(i%4==0)
    if rev:u,v=v,u;L,R=R,L
    Z=V[i if rev else (i-1)%8];et=mul(-1 if rev else 1,e[i])
    ell=dot(sub(V[i],V[(i-1)%8]),e[i])/2
    X=[dot(sub(P,Z),et)/2 for P in V];H=[(h[i]-dot(n[i],P))/2 for P in V]
    j,k=(i,(i-1)%8) if rev else ((i-1)%8,i)
    X[j]=iv(0);X[k]=ell;H[j]=H[k]=iv(0)
    for j in range(8):
        if j not in (i,(i-1)%8):pos(H[j],f'base {i} height {j}')
    pos(u,f'base {i} u');pos(v,f'base {i} v');pos(1-u*v,f'base {i} uv');pos(4-(1+u.sq())*(1+v.sq()),f'base {i} stable')
    ff=[-2*X[j]+H[j]*(1/u-u) for j in range(8)]
    gg=[2*X[j]+H[j]*(1/v-v) for j in range(8)]
    for j in range(8):
        if j!=L:pos(ff[L]-ff[j],f'base {i} unique left {j}')
        if j!=R:pos(gg[R]-gg[j],f'base {i} unique right {j}')
    w=(1-u*v)/(u+v)
    ext=X[L]-H[L]*(1/u-u)/2+u*w/2
    pos(ext,f'base {i} extouch before');pos(ell-ext,f'base {i} extouch after')
    checkzero(ff[L]+gg[R]+u*v-1,f'base {i} cost diagnostic')
    checkzero(H[L]-v*u.sq()/(1+u.sq()),f'base {i} left stationary diagnostic')
    checkzero(H[R]-u*v.sq()/(1+v.sq()),f'base {i} right stationary diagnostic')
    vals=[u,v,w];j=max(range(3),key=lambda j:vals[j].l)
    for k in range(3):
        if k!=j:pos(vals[j]-vals[k],f'base {i} unique largest tangent')
    largest.append(vals[j]);frames.append((X,H,ell,L,R,u,v))
# Ten strictly distinct largest tangents => ten pairwise noncongruent triangles.
largest += [U,Us]
order=sorted(range(10),key=lambda j:largest[j].l)
for i,j in zip(order,order[1:]):pos(largest[j]-largest[i],'distinct largest tangent')

# Exact global AM-GM lower-bound certificate.
def G(X,H,L,R,s):
    a,b=H[L],H[R];return -2*X[L]+a*(1/s-s)+2*X[R]-1+2*(b*(s-b)).sqrt()
def Gq(X,H,L,R):
    b=H[R];return -2*X[L]+H[L]*(1/b-b)+2*X[R]-1

def Gpp(H,L,R,s):
    a,b=H[L],H[R];d=s-b;return 2*a/(s.sq()*s)-b.sqrt()/(2*d*d.sqrt())

def cz(X,H,L):return H[L]/((X[L].sq()+H[L].sq()).sqrt()+X[L])
for i,(X,H,ell,L,R,u,v) in enumerate(frames):
    tag=f'global {i}';b=H[R]
    pos(b,tag+' right height');pos(H[L],tag+' left height')
    pos(-2*X[L]+H[L]*(1/b-b)+2*ell-1,tag+' small x');pos(Gq(X,H,L,R),tag+' G(q)')
    pos(u-b,tag+' u>q');pos(Gpp(H,L,R,u),tag+' local min')
    if i%4 in (0,3):
        NN={0:2,3:0,4:6,7:4}[i];Up=U if i<4 else Us
        pos(Up-u,tag+' peak beyond singleton');pos(Up-2*b,tag+' peak>2q')
        neg(Gpp(H,NN,R,Up),tag+' switch concave beyond peak')
        checkzero(G(X,H,L,R,Up),tag+' peak zero old left')
        checkzero(G(X,H,NN,R,Up),tag+' peak zero new left')
        if i%4==0:
            c0=cz(X,H,NN);pos(c0-Up,tag+' c>peak');pos(G(X,H,NN,R,c0),tag+' G(c)>0')
        else:
            lo,hi=iv(3),iv('3.6');RR=6 if i==3 else 2;bb=H[RR]
            pos(lo-Up,tag+' switch after peak');pos(G(X,H,NN,R,lo),tag+' G(3)>0')
            pos(lo-bb,tag+' switched right height');pos(G(X,H,NN,RR,lo),tag+' switched G(3)>0')
            pos((bb/(hi-bb)).sqrt()-H[NN]*(1+1/lo.sq()),tag+' switched derivative positive')
            pos(2*X[RR]-1+2*(bb*(hi-bb)).sqrt(),tag+' increasing far tail')
    else:
        c0=cz(X,H,L);pos(c0-u,tag+' c>singleton');pos(G(X,H,L,R,c0),tag+' G(c)>0')
    print(tag,'PASS')
print('CERTIFIED exactly ten pairwise noncongruent geometric global minima;',NTEST,'strict interval signs')
print('vertices (semiperimeter one):')
for i,P in enumerate(V):print(i,*[z.approx() for z in P])
