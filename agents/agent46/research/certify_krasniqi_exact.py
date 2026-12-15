#!/usr/bin/env python3
"""Integer-only interval certificate for Krasniqi's first two fractional degrees.

Every endpoint represents an integer divided by 2**BITS. Operations round
outwards with Python arbitrary-precision integers. Floating point is used only
for printing optional diagnostics. No numerical quadrature library is trusted.
"""
from dataclasses import dataclass
from functools import lru_cache
from math import comb, factorial
import sys

BITS = 112
S = 1 << BITS

def ceildiv(a, b):
    assert b > 0
    return -((-a) // b)

class I:
    __slots__ = ('l', 'h')
    def __init__(self, n=0):
        self.l = self.h = n*S
    @classmethod
    def raw(cls, l, h):
        assert l <= h
        o = cls.__new__(cls); o.l=l; o.h=h
        return o
    @classmethod
    def q(cls, a, b):
        assert b > 0
        return cls.raw(a*S//b, ceildiv(a*S,b))
    def __add__(a,b): return I.raw(a.l+b.l,a.h+b.h)
    def __sub__(a,b): return I.raw(a.l-b.h,a.h-b.l)
    def __neg__(a): return I.raw(-a.h,-a.l)
    def __mul__(a,b):
        v=(a.l*b.l,a.l*b.h,a.h*b.l,a.h*b.h)
        return I.raw(min(v)//S,ceildiv(max(v),S))
    def __truediv__(a,b):
        assert b.l>0 or b.h<0
        if b.h<0: return (-a)/(-b)
        return a*I.raw(S*S//b.h,ceildiv(S*S,b.l))
    def sq(a):
        x,y=a.l*a.l,a.h*a.h
        return I.raw(0 if a.l<=0<=a.h else min(x,y)//S,ceildiv(max(x,y),S))
    def __pow__(a,n):
        assert n>=0
        v=I(1)
        while n:
            if n&1: v=v*a
            n//=2
            if n: a=a.sq()
        return v
    def mag(a): return max(abs(a.l),abs(a.h))
    def mid(a): return (a.l+a.h)//2
    def __repr__(a): return f'[{a.l/S:.16g},{a.h/S:.16g}]' # diagnostic only

def point(raw): return I.raw(raw,raw)
def err(raw): return I.raw(-raw,raw)
def q(a,b): return I.q(a,b)
ZERO,ONE,TWO=I(0),I(1),I(2)

def log12(x):
    assert S<=x.l<=x.h<=2*S
    z=(x-ONE)/(x+ONE); z2=z.sq(); term=z; out=ZERO
    for j in range(48):
        out=out+term/I(2*j+1); term=term*z2
    rem=TWO*point(term.mag())/(I(97)*(ONE-z2))
    return TWO*out+err(rem.h)
LN2=log12(TWO)

def ln_pos(x):
    assert x.l==x.h and x.l>0
    e=x.l.bit_length()-1-BITS
    y=point(x.l << -e) if e<0 else x/I(1<<e)
    assert S<=y.l<=y.h<=2*S
    return log12(y)+I(e)*LN2

def exp_i(x):
    k=0
    while x.mag()>S//2:
        x=x/TWO; k+=1
    term=out=ONE
    for j in range(1,33):
        term=term*x/I(j); out=out+term
    rem=TWO*point(term.mag())*point(x.mag())/I(33)
    out=out+err(rem.h)
    for _ in range(k): out=out.sq()
    return out

def pow_beta(x,beta): return exp_i(beta*ln_pos(x))

N=32
@dataclass
class Cell:
    c:I
    d:I
    mass:I
    m:list

def cell(a,b,beta,tail=False):
    c=ZERO if tail else (a+b)/TWO
    d=b if tail else (b-a)/TWO
    # All endpoints are dyadic and all c,d exact, but interval division by
    # 2 is exact here. The following checks are not numerical assumptions.
    assert c.l==c.h and d.l==d.h
    if tail:
        scale=pow_beta(b,beta)
        mu=[scale]+[scale*beta/(beta+I(j)) for j in range(1,N+3)]
    else:
        r=d/c; factor=beta*r*pow_beta(c,beta)
        assert 3*r.h<=S+3  # true exact ratio <=1/3, rounding may add ulps
        A=[ONE]
        for j in range(1,64): A.append(A[-1]*(beta-I(j))*r/I(j))
        rem=TWO*point(r.h)**64/(ONE-point(r.h))
        mu=[]
        for j in range(N+3):
            v=ZERO
            for l in range(j%2,64,2): v=v+TWO*A[l]/I(j+l+1)
            mu.append(factor*(v+err(rem.h)))
    e=ONE-c
    m=[mu[:N+1], [e*mu[j]-d*mu[j+1] for j in range(N+1)],
       [e.sq()*mu[j]-TWO*d*e*mu[j+1]+d.sq()*mu[j+2] for j in range(N+1)]]
    return Cell(c,d,mu[0],m)

def cells(alpha):
    beta=ONE-alpha
    assert 0<beta.l<=beta.h<S
    v=[cell(ZERO,q(1,64),beta,True)]
    for j in range(5,0,-1): v.append(cell(q(1,2**(j+1)),q(1,2**j),beta))
    for j in range(16,32): v.append(cell(q(j,32),q(j+1,32),beta))
    total=ZERO
    for C in v: total=total+C.mass
    assert total.l<=S<=total.h
    return v

def zmul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def zscale(a,b): return a[0]*b,a[1]*b
def zpow(a,n):
    z=(ONE,ZERO)
    for _ in range(n): z=zmul(z,a)
    return z

def rising(p,r):
    ans=1
    for j in range(r): ans*=p+j
    return ans

@lru_cache(None)
def zeta_tail(e,K):
    # Integral-test enclosure after a finite exact sum. No special functions.
    M=4096
    out=ZERO
    for k in range(K+1,M+1): out=out+q(1,k**e)
    lo=q(1,(e-1)*(M+1)**(e-1)); hi=q(1,(e-1)*M**(e-1))
    return out+I.raw(lo.l,hi.h)

def beta_moment(beta,j):
    out=ONE
    for i in range(1,j+1): out=out*I(i)/(beta+I(i))
    return out

def refined_tail(s,p,r,K,alpha):
    # h_p^(r+1)(x) power series; k exponent and v exponent after inserting
    # v^r/k^(5+r) are 2l+4 and 2l-1 for every r.
    beta=ONE-alpha
    out=ZERO
    M=8
    for l in range((r+2)//2,M+2):
        assert 2*l>=r+1
        coeff=q(rising(p,2*l),factorial(2*l-r-1))
        z=coeff*(s**(2*l-r-1))*beta_moment(beta,2*l-1)*zeta_tail(2*l+4,K)
        if l==M+1:
            R=(s/I(K+1)).sq()*q((p+2*l)*(p+2*l+1),(2*l-r)*(2*l-r+1))
            assert R.h<S
            rem=point(z.mag())/(ONE-point(R.h))
            out=out+err(rem.h)
        else: out=out+z if l%2 else out-z
    return out

def evaluate(s,p,r,K,v,alpha=None):
    assert 0<=s.l<=s.h<=16*S and p in (3,4) and r in (0,1,2)
    P=p+r+1; B=rising(p,r+1)
    total=ZERO
    # Precompute coefficients for the binomial series and its tail.
    ratios=[q(P+j,j+1) for j in range(N)]
    for k in range(1,K+1):
        x=s/I(k); sum_=ZERO
        for C in v:
            zc=x*(ONE-C.c); inv=ONE/(ONE+zc.sq())
            ai=(inv,zc*inv); d=x*C.d
            z=(d*ai[1],-d*ai[0])
            R=point(min(d.mag(),(C.d/(ONE-C.c)).h))
            assert R.h*1000<251*S
            M=N
            for j in range(6,N,2):
                if (I(comb(P+j,j+1))*R**(j+1)).h < S//(2**72):
                    M=j; break
            term=zpow(ai,P); a=ZERO
            for j in range(M+1):
                t=term[1] if r==0 else term[0] if r==1 else -term[1]
                a=a+t*C.m[r][j]
                if j<M: term=zscale(zmul(term,z),ratios[j])
            tail=I(comb(P+M,M+1))*R**(M+1)/(ONE-R*q(P+M+1,M+2))
            a=a+err((tail*point(C.mass.h)).h)
            sum_=sum_+a
        total=total+sum_*q(B,k**(5+r))
    if alpha is not None:
        tail=refined_tail(s,p,r,K,alpha)
    elif r==0:
        assert (s/I(K+1)).h<=S//2
        U=I(p*(p+1))*point(s.h)*q(1,5*K**5)
        tail=I.raw(0,U.h)
    else:
        U=q(B,(4+r)*K**(4+r)); tail=err(U.h)
    return total+tail

def segment(a,b,p,r,goal,v):
    stack=[(a,b,0)]; accepted=calls=maxdepth=0; minlow=None
    while stack:
        a0,b0,dep=stack.pop(); calls+=1
        K=(24 if b0<=8*S else 32) if r==0 else 24
        val=evaluate(I.raw(a0,b0),p,r,K,v)
        if val.l>goal:
            accepted+=1; maxdepth=max(maxdepth,dep)
            minlow=val.l if minlow is None else min(minlow,val.l); continue
        assert dep<25,(p,r,a0,b0,val)
        m=(a0+b0)//2; assert a0<m<b0
        stack.append((m,b0,dep+1)); stack.append((a0,m,dep+1))
    print(f'p={p} r={r} domain=[{a/S},{b/S}] cells={accepted} calls={calls} depth={maxdepth} lower={minlow/S:.16g}',flush=True)

def min_bound(s,p,alpha,kappa):
    v=cells(alpha)
    f=evaluate(s,p,0,24,v,alpha)
    d=evaluate(s,p,1,24,v,alpha)
    return I.raw((f-point(d.mag()).sq()/(TWO*kappa)).l,f.h),d

def refine(p,a,b,al,ah,kappa,s0):
    lo,hi=al.l,ah.h; s=s0
    # A Newton step is used only to choose a test point; the sign enclosure
    # follows solely from the convex lower bound and interval arithmetic.
    count=0
    while hi-lo>S//(10**14):
        ar=(lo+hi)//2; alpha=point(ar); v=cells(alpha)
        for _ in range(3):
            d=evaluate(s,p,1,24,v,alpha); dd=evaluate(s,p,2,24,v,alpha)
            assert dd.l>0
            step=point(d.mid())/point(dd.mid())
            sr=s.l-step.mid()
            if a<sr<b: s=point(sr)
        f=evaluate(s,p,0,24,v,alpha); d=evaluate(s,p,1,24,v,alpha)
        lower=(f-point(d.mag()).sq()/(TWO*kappa)).l
        if lower>0: lo=ar
        elif f.h<0: hi=ar
        else: raise RuntimeError(f'unresolved midpoint {p} {ar}/{S}: {f} {d}')
        count+=1
    alpha=I.raw(lo,hi); v=cells(alpha); d=evaluate(s,p,1,24,v,alpha)
    rad=(point(d.mag())/kappa).h
    print(f'p={p} refined alpha rational interval: [{lo}/{S}, {hi}/{S}] steps={count}',flush=True)
    print(f'p={p} refined alpha ~ {lo/S:.16g} ... {hi/S:.16g}; contact s ~ {(s.l-rad)/S:.16g} ... {(s.l+rad)/S:.16g}',flush=True)
    # Decimal outward bounds computed by exact integer division.
    D=10**14
    print(f'p={p} decimal outward alpha integers [{lo*D//S}, {ceildiv(hi*D,S)}] / {D}',flush=True)
    return lo,hi

def check(p,do_refine=True):
    a=q(27,16).l if p==3 else q(19,16).l
    b=q(125,64).l if p==3 else q(45,32).l
    al=q(86670 if p==3 else 79843,100000)
    ah=q(86671 if p==3 else 79844,100000)
    AB=I.raw(al.l,ah.h); V=cells(AB)
    kappa=q(1,16) if p==3 else q(1,4)
    segment(S//2,a,p,0,0,V)
    segment(b,16*S,p,0,0,V)
    segment(a,b,p,2,kappa.h,V)
    dl=evaluate(point(a),p,1,32,V); dr=evaluate(point(b),p,1,32,V)
    print(f'p={p} endpoint derivative bounds {dl} {dr}',flush=True)
    assert dl.h<0<dr.l
    s0=q(119635 if p==3 else 83840,65536)
    assert s0.l==s0.h
    lb,d=min_bound(s0,p,al,kappa); ub,_=min_bound(s0,p,ah,kappa)
    print(f'p={p} lower-alpha min {lb}; upper-alpha min {ub}',flush=True)
    assert lb.l>0>ub.h
    C=I(2)+I(24)*q(174,13)
    L=q(3,5)-C/I(16**3)+(q(3,5)-C/I(8**3))/I(16)-q(2,5)
    assert L.l>0
    print(f'p={p} large-s analytic T F lower {L}',flush=True)
    if do_refine: refine(p,a,b,al,ah,kappa,s0)

if __name__=='__main__':
    pvals=[int(sys.argv[1])] if len(sys.argv)>1 and sys.argv[1] in ('3','4') else [3,4]
    for p in pvals: check(p,'--coarse' not in sys.argv)
    print('PASS: exact integer interval signs, unique contacts, global brackets.',flush=True)
