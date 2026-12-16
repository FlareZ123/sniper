#!/usr/bin/env python3
"""Exact integer outward-rounded interval certificate for the corrected
same-parity extremal reduction. Standard Python 3; no floating-point signs."""
from fractions import Fraction as Q
from itertools import product
S=10**12
class I:
    __slots__=('a','b')
    def __init__(self,a,b=None):
        a,b=Q(a),Q(a if b is None else b)
        a,b=a*S,b*S
        self.a=a.numerator//a.denominator
        self.b=-((-b.numerator)//b.denominator)
    @classmethod
    def raw(cls,a,b):
        v=object.__new__(cls);v.a=a;v.b=b;return v
    def __add__(x,y):
        if not isinstance(y,I):y=I(y)
        return I.raw(x.a+y.a,x.b+y.b)
    __radd__=__add__
    def __neg__(x):return I.raw(-x.b,-x.a)
    def __sub__(x,y):return x+-asI(y)
    def __rsub__(x,y):return asI(y)+-x
    def __mul__(x,y):
        y=asI(y);p=x.a*y.a;q=x.a*y.b;r=x.b*y.a;s=x.b*y.b
        return I.raw(min(p,q,r,s)//S,-((-max(p,q,r,s))//S))
    __rmul__=__mul__
    def __truediv__(x,y):
        y=asI(y);assert y.a>0
        return x*I.raw(S*S//y.b,-((-S*S)//y.a))
    def __pow__(x,n):
        if n<0:return I(1)/(x**-n)
        a=I(1)
        while n:
            if n&1:a=a*x
            n//=2
            if n:x=x*x
        return a
    def __repr__(x):return str((Q(x.a,S),Q(x.b,S)))
def asI(x):return x if isinstance(x,I) else I(x)
T=30
r0=Q(132471795,10**8);r1=Q(132471796,10**8)
assert r0**3-r0-1<0<r1**3-r1-1 and r0**3>Q(9,4)
r=I(r0,r1);ell=(r+1)/(2*r+3);c=r**2*(r+1)/(2*r+3);gam=2*ell+r/(r+1)*ell-1-2*r/(2*r+3)*ell
assert c.a>S//2 and c.b<S and 0<ell.a<=ell.b<S and -S<gam.a<=gam.b<S
q=Q(2,3);e=4*q**T;eps=e*(7+2*T)/(1-e);assert e<1 and q*(9+2*T)<7+2*T
N=[1,1,1];D=[0,0,1]
for j in range(3,5*T+20):N.append(N[j-2]+N[j-3]);D.append(D[j-2]+D[j-3]+N[j])
A=[I(n)/r**j for j,n in enumerate(N)]
B=[I(Q(d,n))-j*ell for j,(d,n) in enumerate(zip(D,N))]
AT=c*I(1-e,1+e);BT=gam+I(-eps,eps)
P=[(a,a*b) for a,b in zip(A,B)];PT=AT,AT*BT
Z=I(0),I(0);ONE=I(1),I(0)
def add(a,b):return a[0]+b[0],a[1]+b[1]
def mul(a,b):return a[0]*b[0],a[1]*b[0]+a[0]*b[1]
def scale(a,k):return a[0]*k,a[1]*k
def shift(a,j,z=0):
    u=r**(-j);return a[0]*u,(a[1]+a[0]*(z-j*ell))*u
def p(j):return PT if j is None else P[j]
def sh(j,k):return None if j is None else j+k
def sm(*args):return None if any(x is None for x in args) else sum(args)
# States B,C referenced to the same number of core vertices, including
# the deleted root in the normalization of C.
def init(R,l):return add(shift(scale(p(R),l),1,1),shift(p(sh(R,-1)),2,1)),shift(p(R),1)
def gap(r):
    if r==0:return ONE,Z
    return p(r),shift(p(sh(r,-1)),1,1)
def middle(r,l):
    a,b=gap(r)
    if r==0:d,e0=Z,ONE
    else:d,e0=map(lambda x:shift(x,1),gap(sh(r,-1)))
    return (shift(add(scale(a,l),d),1,1),shift(add(scale(b,l),e0),1,1)),(shift(a,1),shift(b,1))
def apply(M,BC):return tuple(add(mul(a,BC[0]),mul(b,BC[1])) for a,b in M)
E=[*range(1,T+2),None];G=[*range(T+2),None]
# None in these gap lists means >=T+2, and all shifted path lengths >=T.
# Check normalized derivative minus count <0 (three leaves).
ends=[(a[0],a[1]-a[0],b[0],b[1]-b[0],L) for L in E for a,b in [gap(L)]]
mid={l:[(r,middle(r,l)) for r in G] for l in (1,2)}
checked=0;worst=-10**99
def hi(x,y):return max(x.a*y.a,x.a*y.b,x.b*y.a,x.b*y.b)
def check(BC,desc):
    global checked,worst
    B,C=BC
    for a,da,b,db,L in ends:
        h=hi(da,B[0])+hi(a,B[1])+hi(db,C[0])+hi(b,C[1]);checked+=1
        worst=max(worst,h);assert h<0,(desc,L,h,BC)
for R in E:
    check(init(R,3),(3,R))
    for first,l in [(2,1),(1,2)]:
        BC=init(R,first)
        for rr,M in mid[l]:check(apply(M,BC),(first,l,R,rr))
    BC=init(R,1)
    for rr,M in mid[1]:
        BC1=apply(M,BC)
        for s,MM in mid[1]:check(apply(MM,BC1),(1,1,1,R,rr,s))
print('all three-leaf gap boxes PASS:',checked,'largest upper normalized sign:',Q(worst,S*S))

alpha=[Q(d,n) for d,n in zip(D,N)]
def esum(x,y):return x[0]+y[0],x[1]+y[1]
def emul(x,y):return x[0]*y[0],x[1]*y[0]+x[0]*y[1]
def f(j):return N[j],D[j]
def eval_exact(terms):
    out=(0,0)
    for z,b,sizes in terms:
        v=(1,z)
        for j in sizes:v=emul(v,f(j))
        out=esum(out,v)
    return out
def eval_i(terms):
    out=Z
    for z,b,sizes in terms:
        v=ONE
        for j in sizes:v=mul(v,p(j))
        out=add(out,shift(v,b,z))
    return out
def leaf(a,b,extra=0):
    # Core a+b+1; optional additional matched-edge shift.
    t=[(1+extra,1,(a,b))]
    if a!=0:t.append((1+extra,2,(sh(a,-1),b)))
    if b!=0:t.append((1+extra,2,(a,sh(b,-1))))
    return t
def mu(v):return Q(v[1],v[0])
def im(v):return v[1]/v[0]
# Alpha_m < m ell.  D_m = 1+alpha_{m-2} except m=8.
for m in list(range(6,T+2))+[None]:
    assert (BT if m is None else B[m]).b<0,('path',m)
for m in list(range(6,T+5))+[None]:
    t=I(Q(10,3))-8*ell if m==8 else 1-2*ell+(BT if m is None else B[m-2])
    assert t.a>0,('D positive',m,t)
    i=5 if m==8 else 3
    base=leaf(i,sh(m,-i-1))
    if m is not None:
        target=Q(10,3)if m==8 else 1+alpha[m-2]
        assert mu(eval_exact(base))>=target,('base',m,mu(eval_exact(base)),target)
    else:
        # m>=T+5, so m-5>=T.
        assert (im(eval_i(base))-t).a>0,('base tail',m,im(eval_i(base)),t)
print('path/comparator margins PASS')
# Single-leaf path mean < alpha_{s+1}, apart from s=5, a=b=2.
n=0
for a,b in product([*range(1,T+1),None],repeat=2):
    # Here None >=T+1, so subtracting one leaves >=T.
    s=sm(a,b,1);v=leaf(a,b)
    if s is not None:
        x=mu(eval_exact(v));y=alpha[s+1]
        if a==b==2:assert x==Q(7,3) and x>y
        else:assert x<y,(a,b,x,y)
    else:
        assert (ell+BT-im(eval_i(v))).a>0,(a,b,im(eval_i(v)))
    n+=1
print('single-leaf versus longer path:',n,'boxes PASS')
for b in list(range(3,T))+[None]:
    if b is not None:assert alpha[b+4]-alpha[b]>=Q(4,3)
    else:assert (4*ell+BT-BT).a>Q(4,3)*S
print('length-five exception gap PASS')
# i=a <= (m-1)/2, far deletion j=m-3; m=a+b+4, a<=b+3.
# Compare weighted deficits at D_m. F includes P2 matched edge and
# reference m, i.e. three more core indices than the leaf fragment.
n=0;ex=[]
for a,b in product([*range(2,T+1),None],[*range(T+1),None]):
    if a is not None and b is not None and a>b+3:continue
    if a is None and b is not None and T+1>b+3:continue
    m=sm(a,b,4);terms=[(z,b0+3,s) for z,b0,s in leaf(a,b,1)]
    if m is not None:
        x=eval_exact(terms);y=f(m);target=Q(10,3) if m==8 else 1+alpha[m-2]
        assert x[0]<=y[0],('count',a,b,x,y)
        d=(x[1]-target*x[0])-(y[1]-target*y[0])
        if d<0:
            h=mu(eval_exact(leaf(a,b+3)))
            assert h<=target,(a,b,m,d,h,target)
            ex.append((a,b,m,d))
    else:
        x=eval_i(terms);y=PT;t=1-2*ell+BT
        assert (y[0]-x[0]).a>=0,('tail count',a,b,x[0],y[0])
        assert ((x[1]-y[1])+t*(y[0]-x[0])).a>0,('tail q',a,b,x,y,t)
    n+=1
print('far deletion weighted comparisons:',n,'boxes PASS; inactive exceptions',ex)
