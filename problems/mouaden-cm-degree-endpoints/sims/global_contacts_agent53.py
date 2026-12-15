#!/usr/bin/env python3
"""Mouaden contact classification, exact fixed-point interval arithmetic.
No external numerical libraries. All subdivision endpoints are rational.
"""
from fractions import Fraction as Q
from math import comb, factorial
from functools import lru_cache
import sys
P=1536; S=1<<P
N=208; T=30; ORDER=3

def ceildiv(a,b): return -((-a)//b)
class I:
    __slots__=('l','h')
    def __init__(self,l=0,h=None,raw=False):
        if raw: self.l,self.h=l,h;return
        l=Q(l);h=l if h is None else Q(h)
        self.l=l.numerator*S//l.denominator;self.h=ceildiv(h.numerator*S,h.denominator)
    def __add__(a,b):
        b=asI(b);return I(a.l+b.l,a.h+b.h,True)
    __radd__=__add__
    def __neg__(a):return I(-a.h,-a.l,True)
    def __sub__(a,b):return a+-asI(b)
    def __rsub__(a,b):return asI(b)+-a
    def __mul__(a,b):
        if isinstance(b,(int,Q)):
            if isinstance(b,int):return I(min(a.l*b,a.h*b),max(a.l*b,a.h*b),True)
            n,d=b.numerator,b.denominator
            return I(min(a.l*n,a.h*n)//d,ceildiv(max(a.l*n,a.h*n),d),True)
        v=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I(min(v)>>P,ceildiv(max(v),S),True)
    __rmul__=__mul__
    def recip(a):
        assert a.l>0 or a.h<0,a
        return I(S*S//a.h,ceildiv(S*S,a.l),True)
    def __truediv__(a,b):
        if isinstance(b,(int,Q)):return a*Q(1,b)
        return a*b.recip()
    def __rtruediv__(a,b):return asI(b)*a.recip()
    def __pow__(a,n):
        if n<0:return a.recip()**(-n)
        if n==0:return I(1)
        if n==1:return a
        if n==2:
            h=max(a.l*a.l,a.h*a.h);l=0 if a.l<=0<=a.h else min(a.l*a.l,a.h*a.h)
            return I(l>>P,ceildiv(h,S),True)
        return (a**(n//2))**2*(a if n%2 else 1)
    def __repr__(a):return '[%.12g,%.12g]'%(a.l/S,a.h/S)
    def absmax(a):return max(abs(a.l),abs(a.h))
    def absolute(a):return I(0,a.absmax(),True) if a.l<=0<=a.h else (a if a.l>0 else -a)
    def upper(a):return Q(a.h,S)
    def lower(a):return Q(a.l,S)
    def widen(a,b):
        h=asI(b).absmax();return I(a.l-h,a.h+h,True)
    def pos(a):return a.l>0
    def neg(a):return a.h<0

def asI(x):return x if isinstance(x,I) else I(x)

def alternating(ar):
    s=sum((I(v) for v in ar[:-1]),I(0));return s.widen(I(ar[-1]))

def arctan_inv(m):return alternating([Q((-1)**k,(2*k+1)*m**(2*k+1)) for k in range(500)])
PI=16*arctan_inv(5)-4*arctan_inv(239)
Z3=Q(5,2)*alternating([Q((-1)**(n-1),n**3*comb(2*n,n)) for n in range(1,850)])
M=PI**2/3-Q(37,12); M1=4*Z3-Q(25,6)
assert (M-Q(1,5)).pos() and (M-Q(1,4)).neg() and M1.pos() and (M1-1).neg()

@lru_cache(maxsize=1000)
def exp_point(x):
    assert 0<=x<=32*S
    y=I(x,x,True)/64; term=I(1);total=term
    for k in range(1,220):term=-term*y/k;total+=term
    return total.widen(term*y/220)**64

def exp_neg(x):
    x=asI(x);assert x.l>=0 and x.h<=32*S
    return I(exp_point(x.h).l, exp_point(x.l).h,True)

def cos(x):
    assert x.l>=0 and x.h<=I(Q(22,7)).h
    y=x**2;term=I(1);total=term
    for k in range(1,180):term=-term*y/((2*k-1)*2*k);total+=term
    return total.widen(term*y/(359*360))

def horner(p,x):
    """Fast interval evaluation at an exact nonnegative rational x."""
    n,d=x.numerator,x.denominator
    assert n>=0
    l=h=0
    for a in reversed(p):
        l=(l*n)//d+a.l;h=ceildiv(h*n,d)+a.h
    return I(l,h,True)

def horner_box(p,x):
    v=I(0)
    for a in reversed(p):v=v*x+a
    return v

# Node evaluations: use Taylor coefficients at zero for 0<=t<=1.
# W=t/(1-exp(-t)); u''=2W-t-2; phi=uW/t-r0.
# |uW/t|<2000 on |t|=3 by the elementary sinh estimate in the note.
@lru_cache(maxsize=1)
def small_coeffs():
    K=660
    a=[I(Q((-1)**j,factorial(j+1))) for j in range(K+2)]
    b=[I(1)]
    for n in range(1,K+2):b.append(-sum((a[j]*b[n-j] for j in range(1,n+1)),I(0)))
    u=[I(0)]*4+[2*b[n-2]/(n*(n-1)) for n in range(4,K+2)]
    h=[sum((u[j]*b[n+1-j] for j in range(4,n+2)),I(0)) for n in range(K+1)]
    p=[h[n]*n*(n-1)*(n-2) for n in range(3,K+1)]
    rem=Q(2000*(K+1)**3,3**(K+1))/(1-Q(K+2,K+1)**3/3)
    return p,I(rem)

@lru_cache(maxsize=1)
def exponential_coeffs():
    K=900; a=I(0);b=I(0);out=[]
    for n in range(1,K+1):
        a+=Q(1,n*n);b+=Q(1,n**3)
        c=M+2+2*a+(Q(13,12) if n>=2 else 0)
        d=-M1-Q(25,3)+4*b+(Q(25,6) if n>=2 else 0)
        out.append((I(Q(n**3,6)),I(-n**3-Q(3*n*n,2)),n**3*c+6*n*n+3*n,n**3*d-3*n*n*c-6*n-1))
    return out

def f_and_g(t):
    z=exp_neg(t);g=t*z
    if t.h<=S:
        p,err=small_coeffs()
        f=horner_box(p,t).widen(err)-1+z*(11+13*t)/12
    else:
        assert t.l>=S
        assert t.h<=30*S
        inv=t.recip();e=z;total=I(0);out=exponential_coeffs()
        tt=t*t
        for A,B,C,D in out:
            total+=e*(A*tt+B*t+C+D*inv);e*=z
        K=len(out);assert (z-Q(3,8)).neg() and Q(K+2,K+1)**3*Q(3,8)<Q(1,2)
        f=-t*total.widen(600*(K+1)**3*e)
    return f,g

def cheb_coefficients():
    cf=[I(0) for _ in range(N)];cg=[I(0) for _ in range(N)]
    for j in range(N):
        x=cos(PI*Q(2*j+1,2*N));t=T*(1+x)/2
        f,g=f_and_g(t)
        c0,c1=I(1),x
        cf[0]+=f;cg[0]+=g;cf[1]+=f*c1;cg[1]+=g*c1
        for k in range(2,N):
            c0,c1=c1,2*x*c1-c0
            cf[k]+=f*c1;cg[k]+=g*c1
        if j%40==0:print('interpolation nodes',j+1,'/',N,flush=True)
    return [[c[0]/N]+[v*Q(2,N) for v in c[1:]] for c in (cf,cg)]

def interpolation_error(j):
    rho=Q(7,5);rr=Q(N+1,N)**(2*j)/rho
    assert rr<1
    return I(4*10**9*Q(2,T)**j*N**(2*j)*rho**(-N)/(1-rr))

def chebder(c):
    n=len(c)-1;d=[I(0) for _ in range(n)];d[n-1]=2*n*c[n]
    if n>=2:d[n-2]=2*(n-1)*c[n-1]
    for k in range(n-3,-1,-1):d[k]=d[k+2]+2*(k+1)*c[k+1]
    d[0]/=2
    return [v*Q(2,T) for v in d]

def monomial(c):
    # exact integer coefficients of T_k(2x-1)
    p=[I(0) for _ in range(N)];t0=[1];t1=[-1,2]
    p[0]+=c[0];p[0]-=c[1];p[1]+=2*c[1]
    for k in range(2,N):
        t2=[0]*(k+1)
        for j,a in enumerate(t1):t2[j]-=2*a;t2[j+1]+=4*a
        for j,a in enumerate(t0):t2[j]-=a
        for j,a in enumerate(t2):p[j]+=c[k]*a
        t0,t1=t1,t2
    return p

def prepare():
    cf,cg=cheb_coefficients()
    errors=[interpolation_error(j) for j in range(ORDER+2)]
    limits=([I(Q(1,10)),I(Q(1,2)),I(2),I(4),I(8)],
            [I(Q(1,2)),I(Q(11,10)),I(Q(21,10)),I(Q(31,10)),I(Q(41,10))])
    for c,lim in zip((cf,cg),limits):
        d=c
        for j,b in enumerate(lim):
            bound=sum((v.absolute() for v in d),I(0))+errors[j]
            assert (bound-b).neg(),('derivative norm',j,bound,b)
            print('norm',j,bound,'<',b,flush=True)
            if j<ORDER+1:d=chebder(d)
    f,g=monomial(cf),monomial(cg)
    assert (I(Q(1,3))-2*I(Q(1,8))).pos()
    for k in range(88):
        lo=Q(1,8)+Q(k,100)
        if lo>=1:break
        hi=min(Q(1),lo+Q(1,100));mid=(lo+hi)/2
        rad=limits[0][1]*((hi-lo)/2)+errors[0]
        assert (horner(f,mid/T)-rad).pos(),('small-t positivity',lo,hi)
    print('small-t positivity PASS',flush=True)
    return [f,g],errors,limits

# For k>=1, subtract value at u=1, with Lipschitz bound in u.
def kernel_bound(bounds,j,k,nu,t):
    if k==0:return bounds[j]
    direct=bounds[j]*Q(2,1)/nu**k
    if j+1>=len(bounds):return direct
    improved=(j*bounds[j]+t*bounds[j+1])*Q(2,1)/(1+nu)**k
    return I(min(direct.l,improved.l),min(direct.h,improved.h),True)

def polyder(p,j):return [a*Q(i,j*T) for i,a in enumerate(p) if i]

class Envelope:
    def __init__(self,nu,poly,errors,limits):
        self.nu=nu;self.errors=errors;self.limits=limits
        K=ORDER+1
        mu=[I(1)]+[I(0) for _ in range(K)];moments=[mu[:]]
        for m in range(1,N):
            inv=[I(Q(1,nu+m))]
            for k in range(1,K+1):inv.append(-inv[-1]/(nu+m))
            mu=[m*sum((mu[l]*inv[k-l] for l in range(k+1)),I(0)) for k in range(K+1)]
            moments.append(mu)
        self.pp=[]
        for p in poly:
            p_by_k=[]
            for k in range(K+1):
                pk=[p[m]*moments[m][k] for m in range(N)];der=[pk]
                for j in range(1,ORDER+1):der.append(polyder(der[-1],j))
                p_by_k.append(der)
            self.pp.append(p_by_k)
        self.cache={}
    def coef(self,which,t,j,k):
        key=(which,t,j,k)
        if key not in self.cache:self.cache[key]=horner(self.pp[which][k][j],t/T)
        return self.cache[key]
    def integral(self,which,t,ht,hnu,q=0,r=0,a0=None):
        # q=0/1 order derivative; r=0/1 time derivative. If a0 supplied,
        # enclose K+a0 D using combined Taylor coefficients.
        assert q in (0,1) and r in (0,1)
        nulo=self.nu-hnu;assert nulo>0
        if a0 is None:
            def coeff(j,k):return self.coef(which,t,j,k)
            eb=self.errors; lb=self.limits[which]
        else:
            def coeff(j,k):return self.coef(0,t,j,k)+a0*self.coef(1,t,j,k)
            eb=[e*(1+abs(a0)) for e in self.errors]
            lb=[a+abs(a0)*b for a,b in zip(*self.limits)]
        rad=I(0);base=coeff(r,q)*factorial(r)
        top=ORDER-r
        for j in range(top+1):
            for k in range(top+1-j):
                if (ht==0 and j) or (hnu==0 and k):continue
                mult=factorial(j+r)//factorial(j)*(k+1 if q else 1)
                err=kernel_bound(eb,j+r,k+q,self.nu,t)*Q(k+1 if q else 1,factorial(j))
                if j==0 and k==0:
                    rad+=err;continue
                c=mult*coeff(j+r,k+q)
                rad+=(c.absolute()+err)*ht**j*hnu**k
        for j in range(top+2):
            k=top+1-j
            if (ht==0 and j) or (hnu==0 and k):continue
            err=kernel_bound(lb,j+r,k+q,nulo,t+ht)*Q(k+1 if q else 1,factorial(j))
            rad+=err*ht**j*hnu**k
        return base.widen(rad)
    def ratio(self,lo,hi,hnu):
        t=(lo+hi)/2;ht=(hi-lo)/2
        K=self.integral(0,t,ht,hnu);D=self.integral(1,t,ht,hnu)
        return -K/D if D.pos() else None
    def stationary(self,lo,hi,hnu):
        t=(lo+hi)/2;ht=(hi-lo)/2
        K=self.integral(0,t,ht,hnu);D=self.integral(1,t,ht,hnu)
        Kt=self.integral(0,t,ht,hnu,r=1);Dt=self.integral(1,t,ht,hnu,r=1)
        S0=K*Dt-Kt*D
        return S0.pos() or S0.neg()
    def slope(self,lo,hi,hnu):
        t=(lo+hi)/2;ht=(hi-lo)/2
        K=self.integral(0,t,ht,hnu);D=self.integral(1,t,ht,hnu)
        if not D.pos():return None
        Kv=self.integral(0,t,ht,hnu,q=1);Dv=self.integral(1,t,ht,hnu,q=1)
        return (-Kv*D+K*Dv)/D**2

class Unresolved(Exception):pass

def cover(intervals,func,label,minwidth=Q(1,4000)):
    todo=list(intervals);passed=0
    while todo:
        lo,hi=todo.pop()
        if lo>=hi:continue
        if func(lo,hi):passed+=1;continue
        if hi-lo<minwidth:raise Unresolved((label,lo,hi))
        mid=(lo+hi)/2;todo.extend(((lo,mid),(mid,hi)))
    return passed

def tail_upper(v):
    # A=phi'', A>0, integral A=M, integral s A=M1.
    # |f(s)|<=s^3e^-s for s>=15. Convex secant bulk bound.
    z=exp_neg(15);q=exp_neg(Q(45,2))
    bulk=(1-v)*(M+M1/5)/30
    middle=4*z*(15**3+3*15**2+6*15+6)
    terminal=30/v*Q(45,2)**3*q
    return (bulk+middle+terminal)/(1-16*z)

E=(Q(3),Q(33,8));L=Q(27,4)
ANCHORS=[Q(13,4),Q(7,2),Q(15,4),Q(4),Q(42,5),Q(17,2),Q(35,4),Q(9),Q(37,4),Q(19,2),Q(10),Q(11),Q(12)]

def choose_anchor(env,hnu,anchors):
    ar=[env.ratio(t,t,hnu) for t in anchors]
    vals=[r.lower() for r in ar if r is not None]
    assert vals
    a=max(vals);return Q(a.numerator*(1<<30)//a.denominator,1<<30)

def cell(env,hnu,allowed,slope=None,anchors=ANCHORS,tail=False,label=''):
    a0=choose_anchor(env,hnu,anchors)
    if a0<=0:raise Unresolved((label,'anchor',env.nu,hnu,a0))
    if tail and not (tail_upper(env.nu-hnu)-a0).neg():raise Unresolved((label,'tail',env.nu,hnu,a0,tail_upper(env.nu-hnu)))
    forbidden=[];x=Q(1)
    for l,h in allowed:
        if l>x:forbidden.append((x,l))
        x=h
    if x<T and tail:forbidden.append((x,Q(T)))
    def exclude(l,h):
        if env.integral(0,(l+h)/2,(h-l)/2,hnu,a0=a0).pos():return True
        return env.stationary(l,h,hnu)
    n=cover(forbidden,exclude,(label,'outside'))
    s=0
    if slope is not None:
        sep,early=slope
        def pred(l,h,relation):
            v=env.slope(l,h,hnu)
            return v is not None and ((v-sep).neg() if relation=='<' else (v-sep).pos())
        s+=cover([allowed[0]],lambda l,h:pred(l,h,early),(label,'early slope'))
        s+=cover([allowed[1]],lambda l,h:pred(l,h,'>' if early=='<' else '<'),(label,'late slope'))
    return n,s

def run_band(name,vlo,vhi,allowed,poly,errors,limits,slope=None,anchors=ANCHORS,tail=False,step=Q(1,100)):
    todo=[];v=vlo
    while v<vhi:
        h=min(v+step,vhi);todo.append((v,h));v=h
    todo.reverse();counts=[0,0];success=0;splits=0
    while todo:
        l,h=todo.pop();env=Envelope((l+h)/2,poly,errors,limits)
        try:n,s=cell(env,(h-l)/2,allowed,slope,anchors,tail,name)
        except Unresolved as exc:
            if h-l<Q(1,200000):raise RuntimeError(('nu resolution',l,h,exc))
            m=(l+h)/2;todo.extend(((m,h),(l,m)));splits+=1
            if splits%10==0:print(name,'splits',splits,'at',float(l),float(h),str(exc)[:160],flush=True)
            continue
        counts[0]+=n;counts[1]+=s;success+=1
        if success%10==0 or not todo:print(name,'passed',success,'nu end',float(h),'splits',splits,'time cells',counts,flush=True)
    print('CERTIFIED',name,success,counts,flush=True)

def main():
    poly,errors,limits=prepare()
    e=Envelope(Q(1,50),poly,errors,limits);rr=e.ratio(Q(9),Q(9),Q(0));assert rr and (rr-Q(33,100)).pos(),rr
    print('low-order anchor PASS',rr,flush=True)
    e=Envelope(Q(17,20),poly,errors,limits)
    n=cover([(Q(1),L)],lambda l,h:e.integral(0,(l+h)/2,(h-l)/2,Q(0)).pos(),'high order positivity')
    print('high-order positivity PASS',n,flush=True)
    bands=[('late-low',Q(1,50),Q(12,100),[(L,Q(T))],None,False),
           ('switch-low',Q(12,100),Q(14,100),[E,(Q(72,10),Q(97,10))],(Q(-39,100),'>'),True),
           ('early-middle',Q(14,100),Q(52,100),[E],None,True),
           ('switch-high',Q(52,100),Q(55,100),[E,(Q(775,100),Q(1075,100))],(Q(-8,100),'<'),True),
           ('late-high',Q(55,100),Q(17,20),[(L,Q(T))],None,False)]
    for name,l,h,allow,slope,tail in bands:
        if len(sys.argv)>1 and name not in sys.argv[1:]:continue
        run_band(name,l,h,allow,poly,errors,limits,slope=slope,tail=tail)
    if len(sys.argv)==1:print('ALL GLOBAL CONTACT CLASSIFICATION CERTIFICATES PASSED',flush=True)
if __name__=='__main__':main()
