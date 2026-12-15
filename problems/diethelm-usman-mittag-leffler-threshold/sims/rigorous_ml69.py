#!/usr/bin/env python3
"""Independent rational interval checker, no libm/MPFR for mathematical decisions.
All endpoints are integers in units 2^-P. The only analytic inputs are the
Stirling remainder (positive-real argument), gamma recurrence/log-convexity,
Machin identity, elementary Taylor remainders, and the series ratio bound.
"""
from fractions import Fraction as Q
from math import factorial, comb
from functools import lru_cache
import sys

P=448
S=1<<P
N=55
M=24
LOGTERMS=160
EXPTERMS=100


def ceildiv(a,b):
    assert b>0
    return -((-a)//b)

class I:
    __slots__=('l','h')
    def __init__(self,l,h):
        assert l<=h
        self.l,self.h=l,h
    @staticmethod
    def of(x):
        if isinstance(x,I): return x
        q=Q(x)
        n=q.numerator*S;d=q.denominator
        return I(n//d,ceildiv(n,d))
    @staticmethod
    def box(a,b):
        return I(I.of(a).l,I.of(b).h)
    def __add__(self,x):
        x=I.of(x);return I(self.l+x.l,self.h+x.h)
    __radd__=__add__
    def __neg__(self):return I(-self.h,-self.l)
    def __sub__(self,x):return self+-I.of(x)
    def __rsub__(self,x):return I.of(x)+-self
    def __mul__(self,x):
        if isinstance(x,int):
            return I(self.l*x,self.h*x) if x>=0 else I(self.h*x,self.l*x)
        x=I.of(x)
        a,b,c,d=self.l*x.l,self.l*x.h,self.h*x.l,self.h*x.h
        return I(min(a,b,c,d)//S,ceildiv(max(a,b,c,d),S))
    __rmul__=__mul__
    def __truediv__(self,x):
        if isinstance(x,int):
            assert x!=0
            return I(self.l//x,ceildiv(self.h,x)) if x>0 else -self/(-x)
        x=I.of(x)
        if x.h<0:return -self/-x
        assert x.l>0
        vals=[(a*S,b) for a in (self.l,self.h) for b in (x.l,x.h)]
        return I(min(a//b for a,b in vals),max(ceildiv(a,b) for a,b in vals))
    def __rtruediv__(self,x):return I.of(x)/self
    def __pow__(self,k):
        assert isinstance(k,int) and k>=0
        if k==0:return I.of(1)
        if k==1:return self
        a=self**(k//2)
        if a.l>=0:
            b=I(a.l*a.l//S,ceildiv(a.h*a.h,S))
        elif a.h<=0:
            b=I(a.h*a.h//S,ceildiv(a.l*a.l,S))
        else:b=I(0,ceildiv(max(a.l*a.l,a.h*a.h),S))
        return b*self if k%2 else b
    def absmax(self):return max(abs(self.l),abs(self.h))
    def sym(self):
        u=self.absmax();return I(-u,u)
    def shift(self,k):
        return I(self.l<<k,self.h<<k) if k>=0 else I(self.l//(1<<-k),ceildiv(self.h,1<<-k))
    def low(self):return Q(self.l,S)
    def high(self):return Q(self.h,S)
    def __repr__(self):return '[%s,%s]'%(float(self.low()),float(self.high())) # diagnostic only
    def gt(self,x):return self.low()>Q(x)
    def lt(self,x):return self.high()<Q(x)


def atanh_log(t):
    # log((1+t)/(1-t)) = 2 sum t^(2j+1)/(2j+1), 0<=t<=1/3.
    assert 0<=t.l and t.h<=ceildiv(S,3)
    t2=t*t;power=t;tot=I.of(0)
    for j in range(LOGTERMS):
        tot=tot+power/(2*j+1)
        power=power*t2
    tail=power/(2*LOGTERMS+1)/(1-t2)
    return 2*(tot+I(0,tail.h))

LN2=atanh_log(I.of(Q(1,3)))

def log_rat(q):
    q=Q(q);n,d=q.numerator,q.denominator
    assert n>0
    e=n.bit_length()-d.bit_length()
    if e>=0:
        dd=d<<e; nn=n
    else:dd=d;nn=n<<(-e)
    if nn<dd:
        nn*=2;e-=1
    assert dd<=nn<2*dd
    t=I.of(Q(nn-dd,nn+dd))
    return atanh_log(t)+e*LN2

def log(x):
    x=I.of(x);assert x.l>0
    return I(log_rat(x.low()).l,log_rat(x.high()).h)


def atan_small(q):
    q=I.of(q);assert 0<=q.l<=q.h<=S//2
    t2=q*q;power=q;tot=I.of(0)
    for j in range(120):
        term=power/(2*j+1)
        tot=tot+(term if j%2==0 else -term)
        power=power*t2
    # 120 even; next term positive, alternating remainder at most it.
    return tot+I(0,(power/241).h)

PI=16*atan_small(Q(1,5))-4*atan_small(Q(1,239))
LOG2PI=log(2*PI)
assert PI.gt(Q(314,100)) and PI.lt(Q(22,7))


def exp(x):
    x=I.of(x)
    # Choose an integer shift without floating arithmetic. Verify the residual.
    e=(x.l+x.h)//(LN2.l+LN2.h)
    y=x-e*LN2
    # Point calls are narrow; for a wide interval use monotonic endpoint calls.
    if y.absmax()>S:
        assert x.l<x.h
        return I(exp(I(x.l,x.l)).l,exp(I(x.h,x.h)).h)
    term=I.of(1);tot=term
    for k in range(1,EXPTERMS+1):
        term=term*y/k;tot=tot+term
    rem=ceildiv(2*S,factorial(EXPTERMS+1))
    return (tot+I(-rem,rem)).shift(e)


def cos_sin(x):
    x=I.of(x);assert x.absmax()<=S
    x2=x*x
    c=I.of(1);s=x;ct=c;st=s
    for k in range(1,65):
        ct=-ct*x2/((2*k-1)*(2*k));c=c+ct
        st=-st*x2/((2*k)*(2*k+1));s=s+st
    # Taylor remainder (derivatives of sin/cos have modulus <=1).
    rc=ceildiv(S,factorial(129));rs=ceildiv(S,factorial(130))
    return c+I(-rc,rc),s+I(-rs,rs)


def bernoulli(n):
    b=[Q(1)]
    for k in range(1,n+1):
        b.append(-sum(Q(comb(k+1,j))*b[j] for j in range(k))/Q(k+1))
    return b
B=bernoulli(2*M)
ST=[Q(0)]+[B[2*j]/(2*j*(2*j-1)) for j in range(1,M+1)]
PS=[Q(0)]+[-B[2*j]/(2*j) for j in range(1,M+1)]

@lru_cache(maxsize=100000)
def reciprocal_and_psi(z,need_psi=False):
    """z exact rational >=2, return rigorous reciprocal gamma and optionally psi.
    Positive-real Stirling asymptotic remainder has sign and modulus of first
    omitted term as bound; same for the differentiated Binet formula.
    """
    z=Q(z);assert z>=2
    # w >=64. Compute the gamma recurrence product exactly, then its log.
    shift=max(0,ceildiv((64-z).numerator,(64-z).denominator))
    w=z+shift
    if z==2 and not need_psi:return I.of(1),None
    prod=Q(1)
    for k in range(shift):prod*=z+k
    wi=I.of(w);inv=1/wi;inv2=inv*inv
    lw=log_rat(w)
    lg=(wi-Q(1,2))*lw-wi+LOG2PI/2-log_rat(prod)
    ps=lw-inv/2 if need_psi else None
    pw=inv
    for j in range(1,M):
        lg=lg+pw*ST[j]
        if need_psi:ps=ps+pw*inv*PS[j]
        pw=pw*inv2
    r=pw*ST[M]
    lg=lg+I(min(0,r.l),max(0,r.h))
    if need_psi:
        r=pw*inv*PS[M];ps=ps+I(min(0,r.l),max(0,r.h))
        for k in range(shift):ps=ps-I.of(1/(z+k))
        assert ps.l>=0
    c=exp(-lg) if z!=2 else I.of(1)
    assert c.l>=0 and c.h>0
    return c,ps

@lru_cache(maxsize=20000)
def coeffs(a,need_psi=False):
    return [reciprocal_and_psi(2+a*k,need_psi and k>0) for k in range(N+3)]


def poly(c,x):
    v=I.of(0)
    for a in reversed(c):v=v*x+a
    return v

def diff(c):return [k*c[k] for k in range(1,len(c))]

def lowerpoly(a,b):
    ca=coeffs(a);cb=coeffs(b)
    vals=[cb[k][0].l if k%2==0 else -ca[k][0].h for k in range(N+1)]
    return [I(v,v) for v in vals]


def positive_cover(c,a,b,target,depthcap=50):
    """Exact interval-Taylor proof. Leaves cover closed intervals without gaps."""
    dc=diff(c);ddc=diff(dc)
    stack=[(Q(a),Q(b),0)];n=0;md=0;mn=None
    while stack:
        u,v,d=stack.pop();mid=(u+v)/2;h=(v-u)/2
        fm=poly(c,I.of(mid));df=poly(dc,I.of(mid));ddf=poly(ddc,I.box(u,v))
        # Taylor bound: F(mid)+F'(mid)*delta + F''(xi)*delta^2/2.
        # A nonnegative F'' contributes >=0; negative lower endpoint uses h^2.
        low=fm.low()-Q(df.absmax(),S)*h+min(Q(0),ddf.low())*h*h/2
        if low>target:
            n+=1;md=max(md,d);mn=low if mn is None else min(mn,low)
        elif fm.high()<=target or d>=depthcap:
            return None
        else:stack.extend([(mid,v,d+1),(u,mid,d+1)])
    return n,md,mn


def fixed_positive(a,b,target):
    q=positive_cover(lowerpoly(a,a),0,b,target)
    assert q is not None, (a,b,target)
    print('positive',a,b,'leaves/depth',q[:2],'floor lower*1e24',q[2]*10**24//1,flush=True)


def upper_point(a,x,target):
    c=coeffs(a)
    u=poly([c[k][0] if k%2==0 else -c[k][0] for k in range(N+2)],I.of(x))
    assert u.lt(target), (a,x,u,target)
    print('negative',a,x,'ceil upper*1e24',ceildiv(u.h*10**24,S),flush=True)


def parameter_gap():
    stack=[(Q(1599,1000),Q(9,5),0)];p=n=md=0;mn=None
    target=Q(1,10000)
    while stack:
        a,b,d=stack.pop();c=lowerpoly(a,b)
        # Reject a parameter box early if a point is provably below target.
        if poly(c,I.of(Q(47,5))).high()<=target:q=None
        else:q=positive_cover(c,0,Q(47,5),target,depthcap=12)
        if q is None:
            assert d<20
            mid=(a+b)/2;stack.extend([(mid,b,d+1),(a,mid,d+1)])
        else:
            p+=1;n+=q[0];md=max(md,d);mn=q[2] if mn is None else min(mn,q[2])
    print('parameter gap',p,'parameter leaves',n,'x leaves','depth',md,'floor lower*1e9',mn*10**9//1,flush=True)


def lower_formula(A):
    th=PI/A;delta=th-PI/2;co,_=cos_sin(delta)
    return exp(A*log((th+PI/2)/co))

def U_and_derivative(A):
    th=PI/A;delta=th-PI/2;co,si=cos_sin(delta)
    T=2*th/co;lt=log(T);U=exp(A*lt)
    return U,U*(lt-1-th*si/co)


def upper_formula_gap():
    stack=[(Q(1599,1000),Q(9,5),0)];n=md=0;mx=None
    while stack:
        a,b,d=stack.pop();val=lower_formula(I.box(a,b))
        if val.lt(Q(89,10)):
            n+=1;md=max(md,d);mx=val.high() if mx is None else max(mx,val.high())
        else:
            assert d<20
            mid=(a+b)/2;stack.extend([(mid,b,d+1),(a,mid,d+1)])
    print('L formula gap',n,'leaves/depth',md,'ceil upper*1e6',ceildiv(mx.numerator*10**6,mx.denominator),flush=True)


def F_bundle(a,b,X,derivative=False):
    """F,Fx,Fxx,Fa on parameter interval, with explicit derivative tails."""
    assert Q(3,2)<=a<=b<=2 and 0<=X.l<=X.h<=32*S
    A=coeffs(a,derivative);B=coeffs(b,derivative)
    c=[];da=[]
    for k in range(N+2):
        v=I(B[k][0].l,A[k][0].h)
        c.append(v if k%2==0 else -v)
        if derivative:
            if k==0:da.append(I.of(0))
            else:
                psi=I(A[k][1].l,B[k][1].h)
                da.append(-k*c[-1]*psi)
    # k0 = first omitted degree. For k>=k0, consecutive terms (even
    # after weighting by k^2) at x<=32 and a>=1.5 have ratio <1/2.
    k0=N+2;assert Q((k0+1)**2,k0*k0)*32/(Q(3,2)*k0+2)<Q(1,2)
    c0=I(0,A[k0][0].h);v=I(X.h,X.h)
    res=[];p=c
    for j in range(3):
        fac=1 if j==0 else (k0 if j==1 else k0*(k0-1))
        rem=(2*fac*c0*v**(k0-j)).h
        res.append(poly(p,X)+I(-rem,rem));p=diff(p)
    if derivative:
        # 0<=psi(z)<=log z<=z, so k*psi(ak+2)<=4*k^2.
        rem=(8*k0*k0*c0*v**k0).h
        res.append(poly(da,X)+I(-rem,rem))
    return res

ALO=Q('1.5991152063230130193');AHI=Q('1.5991152063230130194')


def tangency():
    a,b=ALO,AHI;xl=Q('14.0086990255');xr=Q('14.0086990256')
    A=I.box(a,b);th=PI/A;co,C=cos_sin(th-PI/2)
    for x,sign in [(xl,-1),(xr,1)]:
        X=I.of(x);F,Fx,_,_=F_bundle(a,b,X,True)
        t=exp(log(X)/A)
        phase=co*t-th
        assert (phase-PI/2).gt(0) and (3*PI/2-phase).gt(0),phase
        g=Fx+(1+C*t)/(A*X)*F
        assert g.lt(0) if sign<0 else g.gt(0),(x,g)
        print('normalized derivative sign',x,sign,g,flush=True)
    F,Fx,Fxx,Fa=F_bundle(a,b,I.box(xl,xr),True)
    assert Fxx.gt(Q(15,10000)) and Fxx.lt(Q(17,10000)),Fxx
    assert Fa.lt(-Q(33,100)) and Fa.gt(-Q(35,100)),Fa
    print('tangency box',xl,xr,'Fxx',Fxx,'Fa',Fa,flush=True)


def upper_chain_bundle(a,b):
    U,Up=U_and_derivative(I.box(a,b))
    F,Fx,_,Fa=F_bundle(a,b,U,True)
    return F,Fa+Fx*Up


def certify_parameter(fun,a,b,sign,label,centered=False):
    stack=[(Q(a),Q(b),0)];n=md=0;worst=None
    while stack:
        a,b,d=stack.pop();f,df=fun(a,b)
        if centered:
            mid=(a+b)/2
            fm,_=fun(mid,mid)
            rad=I(0,df.absmax())*I.of((b-a)/2)
            alt=fm+I(-rad.h,rad.h)
            f=I(max(f.l,alt.l),min(f.h,alt.h))
            v=f
        else:v=df
        vv=-v if sign<0 else v
        if vv.gt(0):
            n+=1;md=max(md,d);worst=vv.low() if worst is None else min(worst,vv.low())
        else:
            assert d<20,(label,a,b,v)
            mid=(a+b)/2;stack.extend([(mid,b,d+1),(a,mid,d+1)])
    print(label,n,'leaves/depth',md,'floor positive margin*1e9',worst*10**9//1,flush=True)


def upper_threshold():
    assert Q(1599,1000)<ALO<AHI<Q(17,10)
    certify_parameter(upper_chain_bundle,Q(1599,1000),Q(7,4),-1,'H derivative negative')
    certify_parameter(upper_chain_bundle,Q(7,4),Q(19,10),-1,'H negative',True)
    certify_parameter(upper_chain_bundle,Q(19,10),Q(2),1,'H derivative positive')
    l=Q(171,100);h=Q(43,25)
    assert upper_chain_bundle(l,l)[0].gt(0) and upper_chain_bundle(h,h)[0].lt(0)
    for _ in range(40):
        m=(l+h)/2;v=upper_chain_bundle(m,m)[0]
        if v.gt(0):l=m
        elif v.lt(0):h=m
        else:raise AssertionError(('unresolved H bisection',m,v))
    assert h-l<Q(1,10**14)
    print('H root bracket',l,h,'decimal 1e15 floor/ceil',l*10**15//1,ceildiv(h.numerator*10**15,h.denominator),flush=True)
    U,_=U_and_derivative(I.of(Q(17,10)))
    assert (PI**2-U).gt(0)
    print('U(1.7)<pi^2; exact convexity argument extends to [1.7,2]',flush=True)

def main():
    assert N%2==1 and Q(3,2)<ALO<AHI<Q(8,5)
    fixed_positive(Q('1.59911520630'),32,Q(7,10**12))
    fixed_positive(ALO,32,Q(1,10**20))
    upper_point(AHI,Q('14.00869902555538'),-Q(1,10**20))
    fixed_positive(Q(8,5),11,Q(1,1000))
    upper_point(Q(8,5),Q(14),-Q(1,10000))
    upper_point(Q(9,5),Q(49,5),-Q(1,100))
    parameter_gap();upper_formula_gap();tangency()
    if '--upper' in sys.argv:upper_threshold()
    print('PASS independent rational checks',flush=True)

if __name__=='__main__':
    if '--upper-only' in sys.argv:upper_threshold()
    else:main()
