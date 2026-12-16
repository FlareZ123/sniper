#!/usr/bin/env python3
"""Self-contained validated-contour certificate for Kim--Park C4.2.
All rigorous numerical operations use fixed-point dyadic complex balls.
Floating-point calculations only propose centers, radii and mesh choices.
"""
import math, cmath, argparse, time
from fractions import Fraction
from dataclasses import dataclass

if not __debug__:
    raise RuntimeError("Run without -O: assertions are the certificate checks.")

def exact_div(a,b):
    q,r=divmod(a,b)
    assert r==0 and q>=0
    return q

def calc(N,m=None):
    """Integer coefficient recurrences; m=None is the unbounded-colour class."""
    t=[0]*(N+1); f=[0]*(N+1); f[0]=1
    h=[0]*(N+1); h[0]=1
    bt=[0]*(N+1); bf=[0]*(N+1)
    t[1]=1
    if m is not None:
        H=[[0]*(N+1) for i in range(m+1)]; H[0][0]=1
    for n in range(1,N+1):
        for k in range(n,N+1,n): bt[k]+=n*t[n]
        f[n]=exact_div(sum(bt[j]*f[n-j] for j in range(1,n+1)),n)
        for k in range(n,N+1,n): bf[k]+=n*f[n]
        if m is None:
            h[n]=exact_div(sum(bf[j]*h[n-j] for j in range(1,n+1)),n)
        else:
            for k in range(1,min(m,n)+1):
                H[k][n]=exact_div(sum(f[d]*H[k-j][n-j*d] for j in range(1,k+1) for d in range(1,n//j+1)),k)
            h[n]=sum(H[k][n] for k in range(min(m,n)+1))
        if n<N: t[n+1]=h[n]
    return t,f,h


BITS=72
Q=1<<BITS

def ceildiv(a,b): return -((-a)//b)
def lo(x):
    if isinstance(x,int): return x*Q
    if isinstance(x,Fraction): return x.numerator*Q//x.denominator
    if isinstance(x,float):
        n,d=x.as_integer_ratio(); return n*Q//d
    return lo(Fraction(x))
def hi(x):
    if isinstance(x,int): return x*Q
    if isinstance(x,Fraction): return ceildiv(x.numerator*Q,x.denominator)
    if isinstance(x,float):
        n,d=x.as_integer_ratio(); return ceildiv(n*Q,d)
    return hi(Fraction(x))
def mulhi(a,b):
    assert a>=0 and b>=0
    return ceildiv(a*b,Q)
def mullo(a,b):
    assert a>=0 and b>=0
    return a*b//Q
def divhi(a,b):
    assert a>=0 and b>0
    return ceildiv(a*Q,b)
def divlo(a,b):
    assert a>=0 and b>0
    return a*Q//b
def powhi(a,n):
    assert a>=0 and n>=0
    out=Q
    while n:
        if n&1:out=mulhi(out,a)
        a=mulhi(a,a);n//=2
    return out

def hypotlo(a,b): return math.isqrt(a*a+b*b)
def hypothei(a,b):
    v=a*a+b*b;r=math.isqrt(v);return r+(r*r<v)

@dataclass(frozen=True,slots=True)
class Ball:
    a:int
    b:int=0
    r:int=0
    @staticmethod
    def real(x):
        a=lo(x);return Ball(a,0,hi(x)-a)
    @staticmethod
    def point(z):
        if isinstance(z,complex):
            a=lo(z.real);b=lo(z.imag);return Ball(a,b,(hi(z.real)-a)+(hi(z.imag)-b))
        return Ball.real(z)
    @staticmethod
    def raw(a,b=0): return Ball(a,b,0)
    def add(self,o):return Ball(self.a+o.a,self.b+o.b,self.r+o.r)
    def neg(self):return Ball(-self.a,-self.b,self.r)
    def sub(self,o):return self.add(o.neg())
    def mul(self,o):
        a=(self.a*o.a-self.b*o.b)//Q;b=(self.a*o.b+self.b*o.a)//Q
        rad=ceildiv((abs(self.a)+abs(self.b))*o.r+(abs(o.a)+abs(o.b))*self.r+self.r*o.r,Q)+2
        return Ball(a,b,rad)
    def scale(self,n,d=1):
        assert d>0
        a=self.a*n//d;b=self.b*n//d
        return Ball(a,b,ceildiv(self.r*abs(n),d)+2)
    def inflate(self,r):return Ball(self.a,self.b,self.r+r)
    def upper(self):return hypothei(self.a,self.b)+self.r
    def lower(self):return max(0,hypotlo(self.a,self.b)-self.r)
    def real_lo(self):return self.a-self.r
    def real_hi(self):return self.a+self.r
    def imag_lo(self):return self.b-self.r
    def imag_hi(self):return self.b+self.r
    def approx(self):return complex(self.a/Q,self.b/Q)

ZERO=Ball(0);ONE=Ball(Q)

# Taylor remainder bound for complex exp: |z|<=8, terms through degree 60.
# 8^61/61! /(1-8/62) < 1/Q.
assert Fraction(8**61,math.factorial(61))*Fraction(62,54)<Fraction(1,Q)
def bexp(z):
    assert z.upper()<=8*Q,('exp argument',z.approx(),z.r/Q)
    s=ONE;t=ONE
    for k in range(1,61):
        t=t.mul(z).scale(1,k);s=s.add(t)
    return s.inflate(1)

def expup(x):
    assert x>=0
    # Positive scalar exponential with rigorously rounded-up Taylor terms.
    # Range reduction by integer powers of 2; argument <=1.
    k=0
    while x>Q:
        x=ceildiv(x,2);k+=1
    t=Q;s=Q
    for j in range(1,35):
        t=ceildiv(t*x,Q*j);s+=t
    # Tail <=2/35! < 1/Q, for x<=1.
    assert Fraction(2,math.factorial(35))<Fraction(1,Q)
    s+=1
    for _ in range(k):s=mulhi(s,s)
    return s

def explow(x):
    # lower bound via positive Taylor for x>=0, reciprocal for x<0
    if x<0:return divlo(Q,expup(-x))
    t=Q;s=Q
    for j in range(1,35):
        t=t*x//(Q*j);s+=t
    return s

def expbound(x):
    return expup(x) if x>=0 else divhi(Q,explow(-x))

# Global plane-majorant bounds at q=1/6: T(q)<=1/4, F(q)-1<=1/3.
# For |x|<=2/7, x^j<=1/12 for j>=2, so T'<=3/2, F'<=2.
# T''<=27, F''<=36 via k(k-1)<=3*2^(k-2).
# B(x)<=3/4*x^2/(1-x), A(x)<=x^2/(1-x).
# B',A' bounds and second derivatives follow by summing geometric series.

def majorants(R,U):
    """All arguments/bounds are integer multiples of 1/Q; U>=0."""
    assert 0<=R<=lo(Fraction(2,7)) and U>=0,(R/Q,U/Q)
    rr=mulhi(R,R);den=Q-R
    a=divhi(rr,den);b=ceildiv(3*a,4)
    ap=divhi(2*R,den);bp=ceildiv(3*divhi(R,den),2)
    aa=divhi(Q,mullo(den,den));bb=divhi(Q,mullo(Q-rr,Q-rr))-Q
    bpp=ceildiv(3*aa,2)+27*bb;app=2*aa+36*bb
    s=expup(U+b);H=expup(s-Q+a)
    s2=mulhi(s,s);s3=mulhi(s2,s);RH=mulhi(R,H)
    q=mulhi(s,bp)+ap;qp=mulhi(s,mulhi(bp,bp)+bpp)+app
    dx=mulhi(H,Q+mulhi(R,q))
    dxx=mulhi(H,2*q+mulhi(R,mulhi(q,q)+qp))
    dxy=mulhi(H,s+mulhi(R,mulhi(s,q+bp)))
    dyy=mulhi(RH,s+s2)
    dyyy=mulhi(RH,s+3*s2+s3)
    return dict(B=b,A=a,Bp=bp,Ap=ap,Bpp=bpp,App=app,S=s,H=H,X=dx,XX=dxx,XY=dxy,YY=dyy,YYY=dyyy)

# Analytic input polynomials at |x|<=R0=2/7, tail majorized at radius 2/5.
L=84
RAD=Fraction(2,5)
RADLO=lo(RAD)

class Series:
    def __init__(self,m,tail=False,M=22):
        self.m=m;self.tail=tail;self.M=M
        t,f,h=calc(L+2,m)
        self.t=t;self.f=f
        self.B=[Ball.real(Fraction(sum(d*t[d] for d in range(1,n) if n%d==0),n)) if n else ZERO for n in range(L+1)]
        self.A=[Ball.real(Fraction(sum(d*f[d] for d in range(1,n) if n%d==0),n)) if n else ZERO for n in range(L+1)]
        self.Bf=[p.a/Q for p in self.B];self.Af=[p.a/Q for p in self.A]
        self.Fp=[Ball.real(x) for x in f]
        self.Ff=[float(x) for x in f]
        # Bounds for B,A at x=2/5: <=1/5, <=4/15.
    @staticmethod
    def horner(coeff,x):
        s=coeff[-1]
        for c in reversed(coeff[:-1]):s=s.mul(x).add(c)
        return s
    @staticmethod
    def horner_f(coeff,x):
        s=coeff[-1]
        for c in reversed(coeff[:-1]):s=s*x+c
        return s
    def tail_bound(self,R,kind):
        ratio=divhi(R,RADLO)
        assert ratio<Q
        # All omitted degrees >=L+1; difference for tail modes at >=2(M+2).
        base=hi(Fraction(1,5) if kind=='B' else Fraction(4,15))
        err=mulhi(base,powhi(ratio,L+1))
        if self.tail:err+=mulhi(base,powhi(ratio,2*(self.M+2)))
        return err
    def input_ball(self,x):
        R=x.upper(); assert R<=lo(Fraction(2,7))
        B=self.horner(self.B,x).inflate(self.tail_bound(R,'B'))
        if self.m is None:
            A=self.horner(self.A,x).inflate(self.tail_bound(R,'A'))
            return B,A
        vals=[None,None];u=x
        for j in range(2,self.m+1):
            u=u.mul(x)
            # F_m(u), truncated degree floor(L/j); bound omitted terms using F(1/6)-1<=1/3.
            k=L//j
            val=self.horner(self.Fp[:k+1],u)
            q=6*u.upper();assert q<Q
            val=val.inflate(mulhi(hi(Fraction(1,3)),powhi(q,k+1)))
            vals.append(val)
        return B,vals
    def input_float(self,x):
        B=self.horner_f(self.Bf,x)
        if self.m is None:return B,self.horner_f(self.Af,x)
        vals=[None,None];u=x
        for j in range(2,self.m+1):
            u*=x;vals.append(self.horner_f(self.Ff[:L//j+1],u))
        return B,vals
    def trunc_err(self,R,Y):
        """Tail H_m and H_{m-1} relative to untruncated series with same inputs.
        Cauchy on |v|=3. Higher cycles <=2 sum_{j>=2}(3R)^j/j.
        B bounded by positive plane majorant; |e^(y+B)-1|<=e^(|y|+B)-1.
        """
        assert self.tail
        q=3*R;assert q<Q
        # sum q^j/j, finite terms through 40 plus geometric tail.
        p=mulhi(q,q);ss=0
        for j in range(2,41):
            ss+=ceildiv(p,j);p=mulhi(p,q)
        ss+=divhi(ceildiv(p,41),Q-q)
        b=ceildiv(3*divhi(mulhi(R,R),Q-R),4)
        e=expup(Y+b)
        G=expup(3*(e-Q)+2*ss)
        # tail for H_m, k>=m+1: <= G*3^(-M)/(2)
        # tail for H_(m-1), k>=m: <=3G*3^(-M)/2
        h=ceildiv(G,2*3**self.M)
        hm1=ceildiv(3*G,2*3**self.M)
        return h,hm1
    def psi_ball(self,x,y,inputs=None):
        B,vals=self.input_ball(x) if inputs is None else inputs
        s=bexp(y.add(B))
        if self.m is None:
            H=bexp(s.sub(ONE).add(vals));P=x.mul(H);Py=P.mul(s)
            # Inputs already enclose all m>=M. Add omitted group-count tail.
            if self.tail:
                h,hm1=self.trunc_err(x.upper(),y.upper())
                P=P.inflate(mulhi(x.upper(),h))
                Py=Py.inflate(mulhi(mulhi(x.upper(),s.upper()),hm1))
            return P,Py
        vals=[None,s]+vals[2:]
        H=[ONE]
        for k in range(1,self.m+1):
            a=ZERO
            for j in range(1,k+1):a=a.add(vals[j].mul(H[k-j]))
            H.append(a.scale(1,k))
        P=x.mul(H[self.m]);Py=x.mul(s).mul(H[self.m-1])
        return P,Py
    def psi_float(self,x,y,inputs=None):
        B,vals=self.input_float(x) if inputs is None else inputs
        s=cmath.exp(y+B)
        if self.m is None:
            P=x*cmath.exp(s-1+vals);return P,P*s
        vals=[None,s]+vals[2:];H=[1+0j]
        for k in range(1,self.m+1):H.append(sum(vals[j]*H[k-j] for j in range(1,k+1))/k)
        return x*H[-1],x*s*H[-2]
    def root(self,x,rho,tau,guess=None):
        inp=self.input_float(x)
        if guess is None:
            w=complex(1-x.real/rho,-x.imag/rho)
            guess=tau-0.8*cmath.sqrt(w)
        y=guess
        for i in range(50):
            try:
                P,Py=self.psi_float(x,y,inp);d=1-Py
                if abs(d)<1e-12:break
                dy=(y-P)/d
                if abs(dy)>0.3:dy*=.3/abs(dy)
                y-=dy
                if abs(dy)<2e-14:return y
            except (OverflowError,ZeroDivisionError):break
        P,Py=self.psi_float(x,y,inp)
        if abs(y-P)<1e-9:return y
        raise ArithmeticError(('root failed',x,y,abs(y-P)))

@dataclass(frozen=True,slots=True)
class Critical:
    r0:int;t0:int;re:int;te:int;rloc:int;yloc:int;qlo:int;qhi:int
    @property
    def rlo(self):return self.r0-self.re
    @property
    def rhi(self):return self.r0+self.re
    @property
    def tlo(self):return self.t0-self.te
    @property
    def thi(self):return self.t0+self.te

# Decimal proposals only; all critical enclosures below are exact dyadic tests.
CENTERS={
    None: ("0.23868564645498744", "0.5541956729728328"),
    3: ("0.24268910261744153", "0.5746208679441343"),
    4: ("0.2396423304554865", "0.5593751313766838"),
    5: ("0.23891584644900504", "0.555488558203173"),
    6: ("0.2387408797728991", "0.5545117808065018"),
    7: ("0.23869886150210673", "0.5542719364988813"),
    8: ("0.2386888036187228", "0.5542139524094911"),
    9: ("0.23868640026642324", "0.5542000425033323"),
    10: ("0.23868582639751706", "0.5541967164285087"),
    11: ("0.23868568940603616", "0.554195922068797"),
    12: ("0.2386856567068806", "0.5541957324311767"),
    13: ("0.23868564890197355", "0.5541956871648729"),
    14: ("0.23868564703904832", "0.5541956763602817"),
    15: ("0.2386856465943944", "0.554195673781369"),
    16: ("0.2386856464882619", "0.5541956731658187"),
    17: ("0.2386856464629296", "0.5541956730188958"),
    18: ("0.23868564645688312", "0.5541956729838275"),
    19: ("0.23868564645543996", "0.5541956729754569"),
    20: ("0.23868564645509543", "0.5541956729734592"),
    21: ("0.23868564645501325", "0.5541956729729823"),
}

def critical_cert(s):
    r,y=CENTERS[s.m]
    r0,t0=lo(Fraction(r)),lo(Fraction(y))
    re=hi(Fraction(1,10**7));te=hi(Fraction(1,10**5))
    rlo,rhi=r0-re,r0+re;tlo,thi=t0-te,t0+te
    assert hi(Fraction(1,6))<rlo<rhi<lo(Fraction(2,7)) and tlo>0
    def PP(a,b):return s.psi_ball(Ball.raw(a),Ball.raw(b))
    # At rlo a positive supersolution; at rhi the global convex minimum is >0.
    P,Py=PP(rlo,t0);assert P.real_hi()<t0,('critical lower',s.m,(P.real_hi()-t0)/Q)
    P,Py=PP(rhi,t0);D=Py.sub(ONE)
    assert P.real_lo()-t0>mulhi(D.upper(),te),('critical upper',s.m,(P.real_lo()-t0)/Q,D.upper()/Q)
    # Derivative signs at both extreme x values enclose critical y and the min at rhi.
    assert PP(rhi,tlo)[1].real_hi()<Q,('critical tlo',s.m)
    assert PP(rlo,thi)[1].real_lo()>Q,('critical thi',s.m)
    Blo=s.input_ball(Ball.raw(rlo))[0].real_lo();Bhi=s.input_ball(Ball.raw(rhi))[0].real_hi()
    qlo=mullo(rlo,explow(tlo+Blo));qhi=mulhi(rhi,expbound(thi+Bhi))
    assert qlo>lo(Fraction(1,3)) and qhi<lo(Fraction(1,2))
    yloc=lo(Fraction(3,50));rloc=lo(Fraction(1,5000))
    # At criticality Psi_yy = 1 + rho*s^2*H_(m-2), H_(m-2)>=1.
    # The bracket alone implies the lower bound (no asymptotic theorem needed).
    assert mullo(rlo,explow(2*tlo))>hi(Fraction(49,80))
    Bmin=lo(Fraction(129,80));Alow=divlo(tlo,rhi)
    assert tlo>yloc and Alow>0
    for _ in range(10):
        M=majorants(rhi+rloc,thi+yloc)
        roulo=mullo(Bmin,mullo(yloc,yloc))//2
        rouhi=ceildiv(mulhi(M['YYY'],powhi(yloc,3)),6)+mulhi(M['X'],rloc)
        den=Bmin-ceildiv(mulhi(M['YYY'],yloc),2)
        if den>0:
            C=divhi(M['XY'],den)
            uniq=ceildiv(mulhi(M['YY'],powhi(C,2)),2)+ceildiv(M['XX'],2)+mulhi(M['XY'],C)+ceildiv(mulhi(mulhi(M['YYY'],powhi(C,3)),rloc),6)
            uniq=mulhi(uniq,rloc)
            realgap=Alow-mulhi(M['XX'],rloc)-mulhi(M['XY'],yloc)
            qcutlo=mullo(mullo(qlo,divlo(Q,expup(yloc))),Q-ceildiv(powhi(yloc,2),6))
            qcuthi=mulhi(mulhi(qhi,Q+divhi(rloc,rlo)),expup(yloc+mulhi(M['Bp'],rloc)))
            if roulo>rouhi and uniq<Alow and realgap>0 and qcutlo>hi(Fraction(1,3)) and qcuthi<lo(Fraction(1,2)):
                print('local',s.m,'rho',r0/Q,'tau',t0/Q,'rho*s',[qlo/Q,qhi/Q],'rloc',rloc/Q,'yloc',yloc/Q,'rouche margins',roulo/Q,rouhi/Q,'critical exclusion',uniq/Q,Alow/Q,flush=True)
                return Critical(r0,t0,re,te,rloc,yloc,qlo,qhi)
        rloc//=2
    raise ArithmeticError(('local critical proof failed',s.m,roulo/Q,rouhi/Q,den/Q))

@dataclass(slots=True)
class Cell:
    x0:int;x1:int;y0:int;y1:int;depth:int
    a:int=0;b:int=0;inner:int=0;outer:int=0;local:bool=False
    def center(self):return (self.x0+self.x1)//2,(self.y0+self.y1)//2
    def dx(self):
        x,y=self.center();return hypothei(max(x-self.x0,self.x1-x),max(y-self.y0,self.y1-y))+2
    def minrad2(self):
        a=0 if self.x0<=0<=self.x1 else min(abs(self.x0),abs(self.x1))
        b=min(abs(self.y0),abs(self.y1));return a*a+b*b
    def maxdist2(self,a=0,b=0):return max(abs(self.x0-a),abs(self.x1-a))**2+max(abs(self.y0-b),abs(self.y1-b))**2
    def split(self):
        x,y=self.center();d=self.depth+1
        return [Cell(a,b,c,e,d) for a,b in [(self.x0,x),(x,self.x1)] for c,e in [(self.y0,y),(y,self.y1)]]

def root_disk(s,x,y,dx,inner_cap=None):
    # x,y exact dyadic points. The returned radii certify a unique simple root in each disk,
    # for every z in the x disk, by Rouche with the actual linear derivative at (x,y).
    R=x.upper()+dx
    if R>lo(Fraction(2,7)):return None
    P,Py=s.psi_ball(x,y);e=y.sub(P).upper();d=ONE.sub(Py).lower()
    if d<=0:return None
    M0=majorants(R,max(0,y.a));res=e+mulhi(M0['X'],dx)
    if 2*res>d:return None
    outer=min(lo(Fraction(3,20)),divlo(d,max(1,M0['YY'])))
    for _ in range(6):
        M=majorants(R,max(0,y.a+outer))
        if mulhi(M['YY'],outer)<=d:break
        outer=divlo(d,max(1,M['YY']))
    if outer<=0:return None
    M=majorants(R,max(0,y.a+outer))
    drift=mulhi(M['XY'],dx)
    if drift>=d:return None
    inner=max(8,divhi(2*res,d-drift))
    if inner_cap is not None and inner>inner_cap:return None
    if 2*inner>=outer:return None
    def ok(rad):
        lhs=res+mulhi(drift,rad)+ceildiv(mulhi(M['YY'],powhi(rad,2)),2)
        rhs=mullo(d,rad)
        return lhs<rhs
    if not ok(inner) or not ok(outer):return None
    return inner,outer

def cut_bounds(s,c,x0,x1):
    # Input real x in [x0,x1] inside a validated cell. Inner root ball.
    a,b,r=c.a,c.b,c.inner
    vlo=b-r;vhi=b+r
    if vlo<=0 or vhi>=Q:return None
    B0=s.input_ball(Ball.raw(x0))[0].real_lo();B1=s.input_ball(Ball.raw(x1))[0].real_hi()
    qlo=mullo(mullo(x0,explow(a-r+B0)),Q-ceildiv(powhi(vhi,2),6))
    qhi=mulhi(x1,expbound(a+r+B1))
    if qlo<=hi(Fraction(1,3)) or qhi>=lo(Fraction(1,2)):return None
    Jlo=mullo(vlo,min(Q-2*qhi,3*qlo-Q))
    return Jlo,qlo,qhi,vlo

def validate_cell(s,c,crit,R,cut_start,ca,cb,jump_req,guess=None):
    x0,y0=c.center();dx=c.dx();x=Ball.raw(x0,y0)
    if x.upper()+dx>lo(Fraction(2,7)):return False,None
    if dx>lo(Fraction(1,25)):return False,None
    try:yf=s.root(x.approx(),crit.r0/Q,crit.t0/Q,guess)
    except ArithmeticError:return False,None
    y=Ball.raw(lo(yf.real),lo(yf.imag))
    P,Py=s.psi_float(x.approx(),yf)
    d=abs(1-Py)
    if dx/Q>0.06*d*d:return False,yf
    disk=root_disk(s,x,y,dx)
    if disk is None:return False,yf
    c.a,c.b=y.a,y.b;c.inner,c.outer=disk
    if c.y0==0 and c.x0<0:
        if 2*abs(c.b)+c.inner>=c.outer:return False,yf
    if c.y0==0 and c.x1>=cut_start and c.x0<=R:
        l=max(c.x0,cut_start);h=min(c.x1,R)
        if l<=h:
            vals=cut_bounds(s,c,l,h)
            if vals is None:return False,yf
            if h>=ca and l<=cb:
                if vals[0]<jump_req:return False,yf
    return True,yf

def tile(s,crit,outer_factor=Fraction(21,20),verbose=False):
    R=mullo(crit.r0,lo(outer_factor))
    skiprad=crit.rloc-crit.re-4
    cut_start=crit.r0+skiprad
    ca=crit.r0+lo(Fraction(1,500));cb=crit.r0+lo(Fraction(1,250))
    jump_req=hi(Fraction(1,1000))
    assert crit.rhi+crit.rloc<R and crit.re<skiprad
    assert cut_start<ca<cb<R
    stack=[(Cell(-R,R,0,R,0),None)];leaves=[];nt=0;t0=time.monotonic();depthmax=0
    while stack:
        c,guess=stack.pop();nt+=1
        if c.minrad2()>R*R:continue
        if c.maxdist2(crit.r0,0)<skiprad*skiprad:
            c.local=True;leaves.append(c);continue
        ok,yf=validate_cell(s,c,crit,R,cut_start,ca,cb,jump_req,guess)
        if ok:
            leaves.append(c);depthmax=max(depthmax,c.depth)
            if verbose and len(leaves)%1000==0:print('mesh',s.m,len(leaves),'depth',depthmax,'elapsed',round(time.monotonic()-t0,2),flush=True)
        else:
            if c.depth>=24:raise ArithmeticError(('tile refinement failed',s.m,c, (c.x0/Q,c.x1/Q,c.y0/Q,c.y1/Q),yf))
            stack.extend((z,None) for z in reversed(c.split()))
    print('mesh complete',s.m,'leaves',len(leaves),'local',sum(c.local for c in leaves),'visited',nt,'maxdepth',depthmax,'sec',round(time.monotonic()-t0,2),flush=True)
    return R,ca,cb,jump_req,leaves

def distance(a,b,c,d):return hypothei(a-c,b-d)

def anchor(s,crit,cell,x,y):
    z=Ball.raw(x,y)
    g=complex(cell.a/Q,cell.b/Q)
    yf=s.root(z.approx(),crit.r0/Q,crit.t0/Q,g)
    v=Ball.raw(lo(yf.real),lo(yf.imag))
    disk=root_disk(s,z,v,0)
    assert disk is not None,('anchor certificate failed',s.m,x/Q,y/Q,yf)
    return v.a,v.b,disk[0]

def check_edge(s,crit,u,v,x,y):
    if u.local and v.local:return 0
    if not u.local and not v.local:
        d=distance(u.a,u.b,v.a,v.b)
        if d+u.inner<v.outer or d+v.inner<u.outer:return 0
        a,b,r=anchor(s,crit,u,x,y)
        assert distance(a,b,u.a,u.b)+r<u.outer,('anchor not in first disk',s.m,x/Q,y/Q)
        assert distance(a,b,v.a,v.b)+r<v.outer,('anchor not in second disk',s.m,x/Q,y/Q)
        return 1
    if u.local:u,v=v,u
    # v local; midpoint strictly in local x disk, positive imaginary x.
    assert y>0 and distance(x,y,crit.r0,0)+crit.re<crit.rloc
    if u.b-u.inner>0 and distance(u.a,u.b,crit.t0,0)+u.inner+crit.te<crit.yloc:return 0
    a,b,r=anchor(s,crit,u,x,y)
    assert distance(a,b,u.a,u.b)+r<u.outer,('local anchor not in outer disk',s.m,x/Q,y/Q)
    assert b-r>0,('local anchor wrong branch',s.m,x/Q,y/Q,b/Q,r/Q)
    assert distance(a,b,crit.t0,0)+r+crit.te<crit.yloc,('local anchor outside critical y disk',s.m,x/Q,y/Q)
    return 1

# Straightforward two-pointer edge sweep; no geometry relies on float.
def glue(s,crit,R,leaves):
    from collections import defaultdict
    VL=defaultdict(list);VR=defaultdict(list);HB=defaultdict(list);HT=defaultdict(list)
    for i,c in enumerate(leaves):
        VL[c.x0].append((c.y0,c.y1,i));VR[c.x1].append((c.y0,c.y1,i))
        HB[c.y0].append((c.x0,c.x1,i));HT[c.y1].append((c.x0,c.x1,i))
    nedge=nanchor=0
    for a,b,vertical in [(VL,VR,True),(HB,HT,False)]:
        for k in sorted(a.keys()&b.keys()):
            A=sorted(a[k]);B=sorted(b[k]);i=j=0
            while i<len(A) and j<len(B):
                ae,be=A[i][1],B[j][1]
                l=max(A[i][0],B[j][0]);h=min(ae,be)
                if l<h:
                    p=(l+h)//2;x,y=(k,p) if vertical else (p,k)
                    u,v=leaves[A[i][2]],leaves[B[j][2]]
                    nanchor+=check_edge(s,crit,u,v,x,y);nedge+=1
                if ae<=be:i+=1
                if be<=ae:j+=1
    # Every cell meeting the critical real bracket must be local.
    assert all(c.local for c in leaves if c.y0==0 and c.x0<=crit.rhi and c.x1>=crit.rlo),('critical bracket not locally covered',s.m)
    assert any(not c.local and c.x0<=0<=c.x1 and c.y0==0 for c in leaves)
    print('glued',s.m,'edges',nedge,'point anchors',nanchor,flush=True)
    return nedge,nanchor

def threshold(s,crit,R,ca,cb,jump,leaves):
    ymax=max(hypothei(c.a,c.b)+c.inner for c in leaves if not c.local)
    # Outer circle has no local cells, all roots bounded by ymax; F=exp(T+B).
    assert all(c.maxdist2()<R*R for c in leaves if c.local)
    B=majorants(R,0)['B']
    M=ymax+mulhi(3*R,expup(ymax+B))
    # pi<4. Compare exact powers, not floating logs.
    a=1;b=1;n=0
    while a*jump*(cb-ca)<=b*4*M*cb:
        a*=R;b*=cb;n+=1
        assert n<10000
    print('threshold',s.m,'N',n,'R',R/Q,'cut',ca/Q,cb/Q,'jump',jump/Q,'Ymax',ymax/Q,'M',M/Q,flush=True)
    return n

def run_mode(m,tailM=22,outer_factor=Fraction(21,20),verbose=False):
    s=Series(None,tail=True,M=tailM) if m==0 else Series(m)
    crit=critical_cert(s)
    R,ca,cb,jump,leaves=tile(s,crit,outer_factor,verbose)
    glue(s,crit,R,leaves)
    return threshold(s,crit,R,ca,cb,jump,leaves)

def finite_checks(N):
    """Verify through N inclusive, with the envelope for every m>=22."""
    tinf,finf,_=calc(N,None)
    for m in range(3,23):
        t,f,_=calc(N,m)
        if m==22:
            low=min(t[n]-2*finf[n-1] for n in range(12,N+1))
            high=min(3*f[n-1]-tinf[n] for n in range(1,N+1))
        else:
            low=min(t[n]-2*f[n-1] for n in range(12,N+1))
            high=min(3*f[n-1]-t[n] for n in range(1,N+1))
        assert low>0 and high>0,(m,low,high)
        print('FINITE',m,'lower_margin',low,'upper_margin',high,flush=True)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--mode',type=int,choices=[0]+list(range(3,22)),
                        help='one contour only: 0 means every m>=22')
    args=parser.parse_args()
    if args.mode is not None:
        print('RESULT',args.mode,run_mode(args.mode),flush=True)
        return
    thresholds={}
    for m in list(range(3,22))+[0]:
        n=run_mode(m)
        thresholds[m]=n
        print('RESULT',m,n,flush=True)
    N=max(thresholds.values())
    assert N<=429
    finite_checks(429)
    print('PASS: all finite checks through 429 and all larger orders; every integer m>=3',flush=True)

if __name__=='__main__':
    main()
