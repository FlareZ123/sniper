#!/usr/bin/env python3
"""Exact rational-coefficient test for p(k)/k! multiplier sequences.

Uses the finite Bessel-Riccati theorem in finite-bessel-criterion-agent2.md.
No floating point root tests. Requires SymPy for rational polynomial isolation.
Siegel's Bessel value theorem guarantees termination of sign refinements at
nonzero algebraic arguments. All coefficients are ascending in k.
"""
from fractions import Fraction as Q
import argparse
import json
import random
from functools import lru_cache
import sympy as sp

z = sp.Symbol('z')

def poly(x):
    return sp.Poly(x, z, domain=sp.QQ)

def rat(x):
    return Q(int(sp.numer(x)), int(sp.denom(x)))

def sym(x):
    return sp.Rational(x.numerator, x.denominator)

def sgn(x):
    return int(x > 0) - int(x < 0)

def add(a,b):
    return (a[0]+b[0], a[1]+b[1])

def mul(a,b):
    v = [x*y for x in a for y in b]
    return min(v), max(v)

def scale(a,c):
    return mul(a,(Q(c),Q(c)))

def isgn(a):
    if a[0] > 0: return 1
    if a[1] < 0: return -1
    return 0

def peval(p, x):
    ans = (Q(0), Q(0))
    for a in p.all_coeffs():
        c=rat(a)
        ans=add(mul(ans,x),(c,c))
    return ans

def bessel_interval(l,h,bits):
    """Certified intervals for B(-t) and t*d_t B(-t), t in [l,h]."""
    assert 0 <= l <= h
    eps=Q(1,2**bits)
    tlo=thi=Q(1)
    b=(Q(1),Q(1)); r=(Q(0),Q(0)); k=0
    while True:
        k+=1
        tlo=tlo*l/(k*k); thi=thi*h/(k*k)
        term=(tlo,thi) if k%2==0 else (-thi,-tlo)
        b=add(b,term); r=add(r,scale(term,k))
        # For omitted terms at j>=k+1, the ratio for j*t^j/(j!)^2
        # is at most h/((k+1)*(k+2)); both tails bounded by 2*first.
        first=thi*h/((k+1)**2)
        if h <= Q((k+1)*(k+2),2) and 2*(k+1)*first <= eps:
            return (b[0]-2*first,b[1]+2*first),(r[0]-2*(k+1)*first,r[1]+2*(k+1)*first)

@lru_cache(maxsize=16384)
def bsign(t):
    if t==0: return 1
    bits=8
    while True:
        a,_=bessel_interval(t,t,bits)
        s=isgn(a)
        if s: return s
        bits*=2


def bessel_poles_past(T):
    """Isolate each pole rho through one strictly beyond T.

    At x=2sqrt(t)>=1, Prufer angle derivative is in [1/2,3/2].
    Rational half-unit x steps thus contain at most one simple J0 zero.
    Siegel: nonzero rational x is never a J0 zero. J0 positive on [0,1].
    """
    x=Q(1); prev=Q(1,4); ps=1; poles=[]
    while True:
        x+=Q(1,2); t=x*x/4; ss=bsign(t)
        if ss != ps:
            poles.append((prev,t,ps,ss))
            if prev>T:
                return poles
        prev,ps=t,ss


def refine_bessel(a):
    l,h,sl,sh=a; mid=(l+h)/2; sm=bsign(mid)
    return (l,mid,sl,sm) if sm!=sl else (mid,h,sm,sh)


def positive_intervals(p,bits):
    if p.degree()<=0: return []
    res=[]
    for (l,h),m in p.intervals(inf=0,eps=sp.Rational(1,2**bits)):
        l,h=rat(l),rat(h)
        if h==0: continue
        # With inf=0, a nonzero root is positive. Need positive lower bound.
        if l<=0: return None
        res.append((l,h,m))
    return res


def reduction(coeffs):
    """p(D)B = A(z) B + C(z) DB; D=z*d/dz, D^2B=zB."""
    A=C=poly(0); u=poly(1); v=poly(0); Z=poly(z)
    for a in coeffs:
        A+=u*sym(a); C+=v*sym(a)
        u,v=Z*(u.diff()+v),u+Z*v.diff()
    return poly(A.as_expr()),poly(C.as_expr())


def nonnegative_integer_values(coeffs):
    """Cauchy root bound; outside it p has positive sign."""
    if all(a>=0 for a in coeffs): return True
    if len(coeffs)==1: return coeffs[0]>=0
    bound=1+max(abs(a/coeffs[-1]) for a in coeffs[:-1])
    n=(bound.numerator+bound.denominator-1)//bound.denominator
    for k in range(n+1):
        if sum(a*k**j for j,a in enumerate(coeffs))<0:
            return False
    return True


def negative_side_signs(u,v,l,h):
    """Signs of F = R(-t)+u/v on each side of an algebraic v pole."""
    su=isgn(peval(u,(l,h)))
    if not su: return None
    if l<h:
        sl=sgn(rat(v.eval(sym(l)))); sr=sgn(rat(v.eval(sym(h))))
        if not sl or not sr: return None
    else:
        vv=v; m=0
        while vv.eval(sym(l))==0:
            vv=vv.diff(); m+=1
        sr=sgn(rat(vv.eval(sym(l)))); sl=sr*(-1)**m
    return (su*sl,su*sr)


def critical_sign(u,v,l,h,bits):
    """F at an algebraic critical point not a v pole: nonzero by Siegel."""
    bi,ri=bessel_interval(l,h,bits)
    ui,vi=peval(u,(l,h)),peval(v,(l,h))
    ns=isgn(add(mul(ui,bi),mul(vi,ri)))
    ds=isgn(mul(vi,bi))
    return ns*ds if ns and ds else 0


def decide(coeffs):
    coeffs=list(map(Q,coeffs))
    while coeffs and coeffs[-1]==0: coeffs.pop()
    if not coeffs: return dict(multiplier=True,reason='zero sequence')
    # Overall nonzero scalar normalization is harmless.
    if coeffs[-1]<0: coeffs=[-c for c in coeffs]
    if not nonnegative_integer_values(coeffs):
        return dict(multiplier=False,reason='mixed signs at integer indices')
    m=len(coeffs)-1; d=m//2
    A,C=reduction(coeffs)
    at=poly(A.as_expr().subs(z,-z)); ct=poly(C.as_expr().subs(z,-z))
    if C.is_zero:
        nr=A.degree()-sum(k for _,k in A.intervals())
        return dict(multiplier=(nr==0),nonreal=nr,reason='C=0 polynomial factor',A=str(A.as_expr()),C='0')
    g=at.gcd(ct); u=at.exquo(g); v=ct.exquo(g)
    W=poly(-z*v.as_expr()**2-u.as_expr()**2+z*(u.diff().as_expr()*v.as_expr()-u.as_expr()*v.diff().as_expr()))
    assert not W.is_zero
    S=poly(v.as_expr()*W.as_expr()).sqf_part()
    # Include gcd roots in the cutoff (common factors can occur at arbitrary algebraic roots).
    cutoff_poly=poly(S.as_expr()*g.as_expr()).sqf_part()
    bits=8
    while (ci:=positive_intervals(cutoff_poly,bits)) is None: bits*=2
    T=max([Q(1)]+[h+1 for _,h,_ in ci])
    poles=bessel_poles_past(T); J=len(poles)
    expected=J+d if m%2 or -rat(at.LC())/rat(ct.LC())<0 else J+d-1
    r0=next(k for k in range(m+1) if sum(a*k**j for j,a in enumerate(coeffs))>0)
    origin_sign=(-1)**r0 * sgn(rat(ct.terms()[-1][1]))
    # Count positive t roots of gcd with multiplicity; r0 already counts zero.
    gpos=sum(k for (l,h),k in g.intervals(inf=0) if h>0)
    bits=8
    while True:
        alg=positive_intervals(S,bits)
        if alg is None:
            bits*=2; continue
        # Refine pole intervals to be disjoint from algebraic intervals and each other.
        if any(not (a[1]<b[0] or b[1]<a[0]) for a in poles for b in alg):
            poles=[refine_bessel(a) for a in poles]
            bits*=2; continue
        if any(a[1]>=b[0] for a,b in zip(poles,poles[1:])):
            poles=[refine_bessel(a) for a in poles]; continue
        if any(a[1]>=b[0] for a,b in zip(alg,alg[1:])):
            bits*=2; continue
        nodes=[(l,h,-1,1,'B') for l,h,_,_ in poles]
        ok=True
        for l,h,_ in alg:
            if v.degree()>0 and v.count_roots(sym(l),sym(h)):
                signs=negative_side_signs(u,v,l,h)
                if signs is None: ok=False; break
                sl,sr=signs; kind='C'
            else:
                s=critical_sign(u,v,l,h,bits)
                if not s: ok=False; break
                sl=sr=s; kind='W'
            nodes.append((l,h,sl,sr,kind))
        if ok: break
        bits*=2
    nodes.sort(key=lambda t:t[0]); assert nodes[-1][4]=='B'
    # F has at most one simple zero in each open component and never zero at W-only points.
    signs=[]; prev=origin_sign; n=0
    for _,_,sl,sr,kind in nodes:
        if prev!=sl: n+=1
        signs.append([kind,prev,sl,sr]); prev=sr
    actual=r0+gpos+n
    nr=expected-actual
    assert nr>=0 and nr%2==0,(coeffs,expected,actual,signs)
    return dict(multiplier=(nr==0),nonreal=nr,degree=m,J=J,expected=expected,real_prefix=actual,
                origin_mult=r0,gcd_positive_t_roots=gpos,F_roots=n,A=str(A.as_expr()),C=str(C.as_expr()),
                W=str(W.as_expr()),signs=signs)


def selftest():
    cases=[([1],True),([1,1],True),([0,1],True),([0,-1,1],True),([0,-2,1],False),
           ([1,0,1],True),([1,1,1],True),(['1/20','-1/2',1],True),([1,'-1/2',1],False),
           ([4,'-1/2',1],True),([1,-1,1],False),([2,-2,1],False),
           ([1,1,1,1],True),([1,0,0,1],False),([100,0,0,1],False),
           ([1,0,0,0,1],False),([100,0,0,0,1],False),([0,0,0,0,1],True),([1,0,1,-2,1],False),([1,1,-1,3,-3,1],False),([0,0,1,-2,1],True)]
    for c,want in cases:
        out=decide(c); print(c,out['multiplier'],out.get('nonreal'),out.get('J'),flush=True)
        assert out['multiplier']==want,(c,out,want)

def crosscheck():
    """Independent exact Jensen root isolation at finitely many degrees."""
    rng=random.Random(243171); npass=nfail=unwitnessed=0
    for m in range(1,9):
        for _ in range(12):
            c=[rng.randint(0,12) for _ in range(m)]+[rng.randint(1,12)]
            out=decide(c); found=None
            for n in [2,3,4,5,8,12,16,24]:
                jpoly=poly(sum(sp.binomial(n,k)*sum(a*k**j for j,a in enumerate(c))*z**k/sp.factorial(k) for k in range(n+1)))
                if sum(v for _,v in jpoly.intervals())<jpoly.degree():
                    found=n; break
            if out['multiplier']:
                assert found is None,(c,out,found)
                npass+=1
            else:
                nfail+=1
                if found is None: unwitnessed+=1
    print(dict(cases=npass+nfail,multipliers=npass,nonmultipliers=nfail,negative_without_sampled_Jensen_witness=unwitnessed))

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('coefficients',nargs='*',help='ascending rational coefficients, e.g. 1 0 1')
    ap.add_argument('--selftest',action='store_true')
    ap.add_argument('--crosscheck',action='store_true')
    args=ap.parse_args()
    if args.selftest: selftest()
    elif args.crosscheck: crosscheck()
    else: print(json.dumps(decide(args.coefficients),indent=2))
