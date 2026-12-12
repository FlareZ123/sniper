#!/usr/bin/env python3
"""Exact interval proof of p^2 H'' < 1/4 for every C4 Bernoulli residue list.
Imports the previously certified fixed-point interval primitives.
"""
from ternary_curvature_agent8 import I,S,one,zero,half,log_point,atanh_small,L
from fractions import Fraction
from functools import lru_cache
from time import monotonic

@lru_cache(maxsize=131072)
def exp_point(x):
    assert x>=0
    if x>=64*S:return I(0,S>>64)
    t=I(x)/64;term=one;total=one
    for k in range(1,36):term=term*(-t)/k;total=total+term
    tail=term*t/36;total=total.widen(max(abs(tail.l),abs(tail.u)))
    for _ in range(6):total=total.sq()
    return total

def exp_neg(x):
    assert x.l>=0
    return I(exp_point(x.u).l,exp_point(x.l).u)

@lru_cache(maxsize=131072)
def series_point(u):
    assert 0<=u<S
    if u==0:return one
    x=I(u)
    if u<S//4096:
        a=one+x/2+x.sq()/3;tail=x.sq()*x/4/(one-x)
        return I(a.l,a.u+tail.u)
    return -log_point(S-u)/x

@lru_cache(maxsize=131072)
def angle_point(p):
    pp=I(p);q=one-pp;m=q.sq()+pp.sq();den=m.sqrt()+q
    w=pp/den;z=w.sq();assert z.u<=S//2
    term=one;a=one
    for k in range(1,30):term=term*(-z);a=a+term/(2*k+1)
    tail=term*z/61;a=a.widen(max(abs(tail.l),abs(tail.u)))
    return 2*a/den

def cd(p):
    l,u=I(p.l),I(p.u);a=2*l*(one-l);b=2*u*(one-u)
    z=I(max(0,a.l),min(S//2,b.u));C=(one-p)*I(series_point(z.l).l,series_point(z.u).u)
    D=I(angle_point(p.l).l,angle_point(p.u).u)
    return C,D

@lru_cache(maxsize=131072)
def trig_point(t):
    assert 0<=t<=64*S
    x=I(t)/64;z=-x.sq();c=one;s=x;a=c;b=s
    for j in range(1,19):
        a=a*z/((2*j-1)*(2*j));b=b*z/((2*j)*(2*j+1));c=c+a;s=s+b
    ea=a*z/(37*38);eb=b*z/(38*39)
    c=c.widen(max(abs(ea.l),abs(ea.u)));s=s.widen(max(abs(eb.l),abs(eb.u)))
    for _ in range(6):c,s=c.sq()-s.sq(),2*c*s
    return c,s

def trig(theta):
    t=(theta.l+theta.u)//2;r=max(t-theta.l,theta.u-t);c,s=trig_point(t)
    c=c.widen(r);s=s.widen(r)
    return I(max(-S,c.l),min(S,c.u)),I(max(-S,s.l),min(S,s.u))

def pow_small(t,k):
    r=one
    for _ in range(k):r=r*t
    return r

def powers(p,y,kind):
    """Return t^N, p*(t^N)', p^2*(t^N)''; fixed N=0,1,2 or N>=3."""
    t=one-2*p
    if kind<3:
        return (pow_small(t,kind), -2*kind*p*pow_small(t,kind-1) if kind>=1 else zero,4*kind*(kind-1)*p.sq()*pow_small(t,kind-2) if kind>=2 else zero)
    lowC=2*series_point(2*p.l)
    highC=2*series_point(2*p.u) if p.u<S//2 else None
    a=[]
    for j in range(3):
        w=y-j*p; w=I(max(0,w.l,(y.l*(3-j))//3),w.u)
        hi=exp_point((I(w.l)*lowC).l).u
        lo=exp_point((I(w.u)*highC).u).l if highC is not None else (S if w.u==0 else 0)
        a.append(I(lo,hi))
    return a[0],-2*y*a[1],4*y*(y-p)*a[2]

def log_interval(v):
    assert v.l>0
    return I(log_point(v.l).l,log_point(v.u).u)

def upper_tail(y,z):
    """Try analytic bounds on compact boxes, uniformly in multiplicity and bias."""
    # Full mixing: y>=4 makes y^j exp(-y/2) decreasing for j<=2.
    if y.l>=4*S:
        yy=I(y.l);r=exp_neg(yy/2);b=exp_neg(2*yy)
        d0=b+2*r;d1=6*yy*b+2*r*(2*yy+1);d2=36*yy.sq()*b+2*r*(4*yy.sq()+4*yy+4)
        if d0.u<S and ((d1.sq()+d2*d0)/(one-d0)).u<S//4:return True
    # Order-two mixing. For z>=1, z^j exp(-2z) decreasing, j<=2.
    if z.l>=S:
        yy=I(y.u);zz=I(z.l);a=exp_neg(2*zz);b=6*zz*a;c=36*zz.sq()*a
        M=1+4*yy;N=M.sq()+1+6*yy
        U=a;V=b+2*M*a;W=c+4*M*b+(2*N+4*M.sq())*a
        err=N*U.sq()+4*M*U*V+2*V.sq()+2*U*W
        if U.u<=S//2 and err.u<S//4:return True
    return False

def bounds(args,mkind,ckind,vfixed):
    # Coordinates are (y if m>=3, z if c>=3, rho, v if m>=3).
    k=0
    if mkind==3:y=args[k];k+=1
    else:y=None
    if ckind==3:z=args[k];k+=1
    else:z=None
    rho=args[k];k+=1
    v=args[k] if mkind==3 else I(vfixed*S)
    lim=[half]
    if y is not None:lim.append(y/3)
    if z is not None:lim.append(z/3)
    p=rho*I(min(x.l for x in lim),min(x.u for x in lim))
    if y is None:y=2*p
    if z is None:z=ckind*p
    return y,z,p,v

def check(args,mkind,ckind,vfixed):
    y,z,p,v=bounds(args,mkind,ckind,vfixed);x=y+z
    if 6*x.u<=S:return True,0
    if y.u<=S//1024 and 10*z.l>=S:return True,0
    if upper_tail(y,z):return True,1
    q=one-p;pl,pu=I(p.l),I(p.u);m=I((pu.sq()+(one-pu).sq()).l,(pl.sq()+(one-pl).sq()).u)
    m=I(max(S//2,m.l),m.u)
    a=-(one-2*p)/m;b=one/m
    C,D=cd(p);r=exp_neg(y*C);theta=y*v*D;c,s=trig(theta)
    # Odd-mode complex amplitude psi and its scaled derivatives.
    A=y*a;B=y*v*b;U=y*(y-p)*a.sq()+(y*p-y.sq()*v.sq())*b.sq();V=2*v*y*(y-p)*a*b
    re=r*c;im=r*s;re1=r*(A*c-B*s);im1=r*(A*s+B*c);re2=r*(U*c-V*s);im2=r*(U*s+V*c)
    t0,t1,t2=powers(p,z,ckind)
    wr=re*t0;wi=im*t0;wr1=re1*t0+re*t1;wi1=im1*t0+im*t1;wr2=re2*t0+2*re1*t1+re*t2;wi2=im2*t0+2*im1*t1+im*t2
    s0,s1,s2=powers(p,y,mkind)
    # Near-uniform quadratic Fourier curvature Q is nonnegative, and an
    # explicit lower bound drops only the nonnegative product cross term.
    delta=s0+2*r*t0
    if delta.u<S:
        d1=-s1+2*r*(2*y*t0-t1)
        d2=s2+2*r*(4*y.sq()*t0-4*y*t1+t2)
        Q=s1.sq()+s0*s2+r.sq()*t0.sq()*(4*y*(y-p)*(one-2*p).sq()/m.sq()+4*y*p/m)+2*r.sq()*(t1.sq()+t0*t2)
        err=(delta*d1.sq()+d2*delta.sq()/2)/(one-delta)
        if err.u-max(0,Q.l)<S//4:return True,1
        corr=I(-max(0,Q.l))
        for j,(r0,r1,r2) in enumerate(((wr,wr1,wr2),(wi,wi1,wi2),(-wr,-wr1,-wr2),(-wi,-wi1,-wi2))):
            k=1 if j%2==0 else -1
            u=k*s0+2*r0;g=k*s1+2*r1;hh=k*s2+2*r2
            u=I(max(-delta.u,u.l),min(delta.u,u.u))
            corr=corr+(u*g.sq()/(one+u)-hh*u*(L(u)-one))/4
        if corr.u<S//4:return True,1
    # Conditional score bound: sum(d_i-1)<=7, E K^2 <=(7+2x)^2.
    R=(7+4*x).sq()+7+4*x
    total=0
    for j,(r0,r1,r2) in enumerate(((wr,wr1,wr2),(wi,wi1,wi2),(-wr,-wr1,-wr2),(-wi,-wi1,-wi2))):
        k=1 if j%2==0 else -1
        f=(one+k*s0+2*r0)/4;g=(k*s1+2*r1)/4;h=(k*s2+2*r2)/4
        # All actual profiles here have full support for 0<p<1; odd mass <=y.
        hi=min(S,f.u,y.u if j%2 else S)
        if hi<=0:return True,2
        lo=max(0,f.l)
        if lo>hi:return True,2
        f=I(lo,hi)
        candidates=[]
        if f.l>0:
            l=log_interval(4*f);term=-g.sq()/f-h*l;candidates.append(term.u)
        if f.u<=S//16:
            # -f log(4f) increasing here; drop nonpositive Fisher term.
            term=R*I(f.u)*(-log_point(4*f.u));candidates.append(term.u)
        if not candidates:return False,2
        total+=min(candidates)
    return total<S//4,2

def bands(top):
    cuts=[0,S//16,S//8,S//4,S//2,S,2*S,4*S,8*S,16*S,top*S]
    cuts=sorted(set(x for x in cuts if x<=top*S))
    return [I(l,u) for l,u in zip(cuts,cuts[1:])]

def run_mode(mkind,ckind,vfixed,limit=3000000):
    from itertools import product
    dims=[]
    if mkind==3:dims.append(bands(20))
    if ckind==3:dims.append(bands(10))
    dims.append([I(0,S)])
    if mkind==3:dims.append([I(0,S)])
    stack=[(list(a),0) for a in product(*dims)]
    n=0;passed=[0,0,0];dep=0;start=monotonic();initial=len(stack)
    while stack:
        args,d=stack.pop();n+=1;dep=max(dep,d)
        yes,kind=check(args,mkind,ckind,vfixed)
        if yes:passed[kind]+=1;continue
        assert d<70 and n<limit,(mkind,ckind,vfixed,args,d,n)
        y,z,p,v=bounds(args,mkind,ckind,vfixed)
        ws=[];k=0
        if mkind==3:
            a=args[k];k+=1;ws.append(Fraction(a.u-a.l,max(a.l,S//16)))
        if ckind==3:
            a=args[k];k+=1;ws.append(Fraction(a.u-a.l,max(a.l,S//16)))
        a=args[k];k+=1
        # p coordinate matters proportionally to attainable bias; v matters with y.
        ws.append(Fraction((a.u-a.l)*max(S//32,p.u),S*S)*2)
        if mkind==3:
            a=args[k];ws.append(Fraction((a.u-a.l)*min(S,y.u),S*S))
        j=max(range(len(ws)),key=ws.__getitem__);a=args[j];mid=(a.l+a.u)//2
        assert a.l<mid<a.u
        for b in (I(a.l,mid),I(mid,a.u)):
            aa=args.copy();aa[j]=b;stack.append((aa,d+1))
        if n%20000==0:print('nodes',mkind,ckind,vfixed,n,passed,'stack',len(stack),'depth',dep,'secs',round(monotonic()-start,1),flush=True)
    assert n==2*sum(passed)-initial
    print('PASS',mkind,ckind,vfixed,n,passed,dep,round(monotonic()-start,3),flush=True)
    return n,passed,dep

if __name__=='__main__':
    import sys
    if len(sys.argv)>1:run_mode(*map(int,sys.argv[1:]))
    else:
        for c in range(4):run_mode(3,c,0)
        for c in range(1,4):
            for v in range(2):run_mode(2,c,v)
