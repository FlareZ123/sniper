#!/usr/bin/env python3
"""Exact scalar certificate for the midpoint-quadrature saddle proof.
No floating point is used in any decision. See midpoint-saddle-agent15.md.
"""
from fractions import Fraction as F
from math import isqrt, prod, factorial
from functools import lru_cache
import sys

S=1<<96
PL,PU=F(3141592653589793,10**15),F(3141592653589794,10**15)

def lo(x):
    x=F(x); return F(x.numerator*S//x.denominator,S)
def hi(x): return -lo(-x)
def sqrtlo(x):
    assert x>=0
    return F(isqrt((x.numerator*S*S)//x.denominator),S)
def sqrthi(x): return sqrtlo(x)+F(1,S)

@lru_cache(None)
def log_unit(x):
    assert 1<=x<=2
    z=(x-1)/(x+1); z2=z*z; p=z; s=F(0)
    for k in range(48):
        s+=2*p/(2*k+1); p*=z2
    return lo(s),hi(s+2*p/(97*(1-z2)))

@lru_cache(None)
def log_exact(x):
    assert x>0
    n=0
    while x<1: x*=2; n-=1
    while x>2: x/=2; n+=1
    a,b=log_unit(x); c,d=log_unit(F(2))
    return (lo(a+n*c),hi(b+n*d)) if n>=0 else (lo(a+n*d),hi(b+n*c))
def logl(x): return log_exact(lo(x))[0]
def logu(x): return log_exact(hi(x))[1]

@lru_cache(None)
def exp_exact(x):
    if x<0:
        if x < -150:
            # e>2; x<=-150 => exp(x)<2^-150.
            return F(0),F(1,1<<150)
        a,b=exp_exact(-x); return lo(1/b),hi(1/a)
    n=0
    while x>1: x/=2; n+=1
    p=s=F(1)
    for k in range(1,41): p=p*x/k; s+=p
    tail=p*x/41/(1-x/42)
    a,b=lo(s),hi(s+tail)
    for _ in range(n): a,b=lo(a*a),hi(b*b)
    return a,b

def expl(x): return exp_exact(lo(x))[0]
def expu(x): return exp_exact(hi(x))[1]

def atan_small(x):
    assert 0<=x<=F(1,2)
    p=x; z=x*x; s=F(0)
    for k in range(48):
        s+=(-1)**k*p/(2*k+1); p*=z
    return lo(s),hi(s+p/97)

def atan_upper(x):
    assert x>=0
    if x<=F(1,2): return atan_small(hi(x))[1]
    if x>2: return hi(PU/2-atan_small(lo(1/x))[0])
    z=(x-1)/(x+1)
    if z>=0: return hi(PU/4+atan_small(hi(z))[1])
    return hi(PU/4-atan_small(lo(-z))[0])

def cosl(x):
    assert 0<=x<=2
    return lo(1-x*x/2+x**4/24-x**6/720+x**8/40320-x**10/3628800)

# Certify the pi enclosure (Machin's identity, alternating series).
a,b=atan_small(F(1,5)); c,d=atan_small(F(1,239))
assert PL<16*a-4*d<16*b-4*c<PU


def row(d,T,H,LAM):
    h=F(H,100); lam=F(LAM,100)
    assert d>=11 and T>=12 and T%2==0 and 0<h<F(1,2) and 0<lam<1
    C0=F(7,5)
    def C(j): return d*sum((F(1,(j+k)**2) for k in range(1,T+1)),F(0))
    U=(5*d+6)//7
    J=next(j for j in range(1,U+1) if C(j)<=C0)
    assert J>=4 and C(J-1)>C0 and F(T*(d-1),2)>U and (T+1)*(T+2)//2>=d
    assert logu(F(4))<C0
    th=hi(PU/d); sl=lo(PL/d-th**3/6); c=lo(1-th**2/2)
    z=hi(F(U,T)*(1+F(U,T))*th**2)
    R=lo(J/(1+z/2)); ep=hi(1/(4*R*R)); rho=hi(1/(4*R))
    eta=hi(F(1,2)/R+ep); r=lo(R-F(1,2)-rho)
    b=lo(J*sl/(1+z)-rho)
    L=lo(c-ep); mlog=lo((1-ep/(2*(1-2*ep)))/(1+ep))
    rouche=hi((1+1/(L*R))**3/(3*L**3*mlog))
    assert R>0 and r>3 and 0<ep<F(1,2) and c>F(1,2) and L>0 and mlog>0 and rouche<1 and b>0
    reN=lo(1-F(1,2)/R-ep); imN=hi(th*(F(1,T)+F(1,J))/2+ep)
    phN=hi(imN/reN)
    q=hi((1+((1-c)/T+1/(4*R*R))/2+ep)/L)
    ph=hi(th+phN+ep/L)
    CQ=cosl(2*ph); cq=lo(1-ph**2/2); beta=q/2
    assert reN>0 and q>=1 and q*q<=3 and 4*ph<PL/2 and CQ>0 and beta<1 and q<2*cq
    assert (1-(3*ph)**2/2)/3>beta**2/(5*(1-beta))
    Fq=hi(logu(1-2*q*cq+q*q)/2+q*cq)
    mu=lo(min(CQ/8,-Fq/(q*q)))
    assert mu>0
    def angle(a):
        assert c-1/a>0
        return hi(atan_upper(th/(c-1/a))+phN)
    def find_a(z0,teff,vals):
        v=next(a for a in map(F,vals) if (a-1)**2+a*th**2<1/(z0+(F(1,2)+rho)/teff)**2)
        return v
    a_s=find_a(F(1,8),max(T,8*r),['8.5','8.25','8','7.75','7.5','7','6'])
    a_m=find_a(F(1),max(T,r),['1.98','1.96','1.94','1.92','1.9','1.85','1.8','1.7'])
    a_p=find_a(F(2),max(T,r/2),['1.49','1.48','1.47','1.46','1.45','1.4','1.35','1.3','1.2'])
    p_s,p_m,p_p=map(angle,(a_s,a_m,a_p))
    cs,cm,cp=map(lambda p:lo(1-p*p/2),(p_s,p_m,p_p))
    assert 0<p_s<PL/4 and 0<p_m<PL/4 and 0<p_p<PL/2 and min(cs,cm,cp)>0
    ls=hi((1-cs)/((1+cs)/2)**2); lm=hi((1-cm)/((1+cm)/2)**2)
    alpha=F(1,2*d)
    r_m=max(r,F(T,8)); Ls=lo(F(15,16)-ls); Lm=lo(logl(F(2))-lm)
    Lp=lo(logl(F(4))+logl((1+cp)/2)/2-q)
    Lf=lo(logl(F(2))-(q-1)+logl(F(24,25)))
    assert Ls>1/(1+r)+1/r and Lm>1/(1+r_m)+1/r_m
    assert Lp>F(2,2*T+1)+F(1,T) and Lf>F(3,2*T)
    e_s=lo(Ls*r-logu(1+r)-ls*F(8,27))
    e_m=lo(Lm*r_m-logu(1+r_m)-lm*F(8,27))
    e_p=lo(T*Lp-logu(F(2*T+1)))
    e_f=lo(T*Lf-logu(F(T))/2-1)
    es=[(e_s,r),(e_m,r_m),(e_p,F(2*T)),(e_f,F(2*T))]
    gd=lo(min(e-logu(F(d))-alpha*logu(x) for e,x in es))
    gr=lo(min(e-logu(x) for e,x in es))
    assert gd>0 and gr>0
    assert (1+(1+2*rho)/T)**2/16<1-F(24,25)**2 and 1+2*rho<T
    Bnear=prod(1+cm*r/(2*k) for k in range(1,T+1))
    Bfar=(F(24,25)*T)**T/factorial(T)
    Bmid=sqrtlo(prod(1+F(T*T,4*k*k) for k in range(1,T+1)))
    B=min(Bnear,Bfar,Bmid)
    assert B>0
    A=lo(d*r*r*T/((r+1)*(r+T+1)))
    kap=lo((sl-ep)/(1+eta)); KI=hi(F(1,2)+logu(r)/(2*PL*kap*r))
    assert A>0 and mu*A>F(1,2) and kap>0 and r>expu(F(1))
    # Arc: if r<t/2, a must exceed a_arc, and v_real<=R_real.
    aa=find_a(F(1,2),max(T,2*r),['2.98','2.95','2.9','2.85','2.8','2.7','2.5'])
    assert angle(aa)<PL/2
    ratio=hi((1+aa*th**2/(2*(aa-1)**2))/(1-eta)+1/r)
    arcconst=F(11,10)
    assert F(1,2)+2*(logu(F(2))-F(1,2))+logu(ratio)/2<arcconst
    assert (1+logu(F(2)))/2<arcconst
    # Gaussian and ray errors.
    pm=expu(d*(d-1)/(2*B)); km=hi(1/(1-expu(-PL*b)))
    kc=hi(1/(expl(2*PL*b*(1-h))-1))
    assert q*h<1
    cr=hi(q/(3*(1-q*h))); c4=hi(q*q/(4*(1-q*h)))
    damp=lo(CQ/2-cr*h); assert damp>0
    sqA=sqrtlo(A); sq2pi=sqrtlo(2*PL)
    ec=hi(3*c4/(A*CQ**2*sqrtlo(CQ))+15*cr*cr/(2*A*(2*damp)**3*sqrtlo(2*damp)))
    eg=hi(2*expu(-CQ*A*h*h/2)/(sq2pi*CQ*h*sqA))
    kp=hi((kc*pm+pm-1)/sqrtlo(2*damp))
    cL=CQ/2; cR=lo(CQ*(beta-logu(1+beta))/(beta*beta)); slope=lo(CQ/(2*(1+beta)))
    assert cR>0 and slope>0
    tailL=hi(km*pm*expu(-cL*A*h*h)/(sq2pi*2*cL*h*sqA))
    tailR=hi(km*pm*expu(-cR*A*h*h)/(sq2pi*2*cR*h*sqA))
    tail2=hi(km*pm*expu(-cR*A/4)/(slope*sq2pi*sqA))
    small=hi(KI/sq2pi*((1-lam)**(1-d)*sqrthi(A)*expu(-mu*A)+lam**(1-d)*(expu(-gd)/2)**d*sqrthi(F(3*d))))
    arc=hi(6*sqrthi(F(3*d)/(2*PL*r))*(expu(arcconst-gr)/sqrtlo(r)+expu(-gd-alpha*logl(r))/2)**d)
    err=hi(ec+eg+kp+tailL+tailR+tail2+small+arc)
    # Endpoint phase.
    V=U+1
    I=hi(V*(1+F(V,T))*(1+F(2*V,T))*PU**3/(6*d*d))
    delta=hi(PU/(2*R))
    dre=hi(V*(1+F(V,T))*(1+F(2*V,T))*th*th/2+2*rho)
    bi=hi(V*(1+F(V,T))*th+rho)
    lowre=J-dre; assert lowre>0
    seam=hi(max(I+delta,delta+bi/(lowre+1)))
    endpoint=hi((1+F(1,T))*th/(2*(1-th**2/8-rho*th/T))+ph)
    assert max(seam,endpoint)<PL/2
    tol=min(cosl(seam),cosl(endpoint))
    assert err<tol,(d,T,H,LAM,float(err),float(tol))
    return J,err,tol,gd,gr,A

# Parameters chosen numerically, then all checked exactly by row().
PARAM={11:(192,27,20),12:(100,27,33),13:(90,28,35),14:(80,27,41),15:(78,27,44),16:(50,27,41),17:(38,27,40),18:(30,27,38),19:(28,27,37),20:(28,27,37),21:(28,26,27)}
for d in range(22,28): PARAM[d]=(26,25,30)
for d in range(28,64): PARAM[d]=(24,22,45)

if __name__=='__main__':
    ds=range(11,64) if len(sys.argv)==1 else [int(x) for x in sys.argv[1:]]
    for d in ds:
        T,H,LAM=PARAM[d]
        j,e,c,gD,gR,A=row(d,T,H,LAM)
        # Display only: round the certified bounds outwards to millesimals.
        eu=(e.numerator*1000+e.denominator-1)//e.denominator
        cl=c.numerator*1000//c.denominator
        print(f'PASS d={d} T={T} Jmin={j} h={H}/100 lambda={LAM}/100 error<={eu}/1000 endpoint-cos>={cl}/1000',flush=True)
    print('ALL PASS',len(ds),'rows')
