#!/usr/bin/env python3
"""Exact certificate for both singular zero-shift boundary bands, 0<=c<=1.

Uses the preceding all-intercept band certificate's exact C, D, partition
and Hermite functions. Floating scores select an event only; every proof
inequality is rational and all Bernstein intervals are checked exactly.
"""
from fractions import Fraction as Q
from functools import lru_cache
from math import comb, factorial as f, prod, isqrt, log, exp, log1p
from runpy import run_path
from pathlib import Path
prev=run_path(str(Path(__file__).with_name('affine-spectral-bands-agent41.py')))
C,D,prob,small_shapes,poly=(prev[k] for k in ('C','D','prob','small_shapes','poly'))
R0,R1,K=30,127,128

@lru_cache(None)
def inverse(r,s,j,sharper=False):
    basic=Q(r**j,D(s,j))
    if not sharper: return basic
    if j<=12:
        val=Q(0)
        for l,cells,hook,ft in small_shapes(j):
            if l<=r:
                schur=Q(prod(r+b-a for a,b in cells),hook)
                assert schur.denominator==1
                val+=ft*schur/prod(2*s+2*a-2*b-1 for a,b in cells)
        assert val<=basic
        return val
    val=sum(Q(min(r**j,comb(j,l)*comb(r+l-1,l)*r**(j-l)),
              D(s,l)*(2*s+3-2*min(l,j-l))**(j-l)) for l in range(1,j+1))
    return min(basic,val)

def sqrt_up(q,scale=1000):
    z=(q.numerator*scale**2+q.denominator-1)//q.denominator
    h=isqrt(z)
    if h*h<z:h+=1
    return Q(h,scale)

@lru_cache(None)
def cof(r,s):
    A=Q(1,4)+Q(r-1,2*s+3)
    first=2*Q(2*s+1,2)*Q(2*s+3,2)*Q(2*s+5,2)*A**s*sqrt_up(A)
    A=Q(2*r,s+1)
    second=32*(s+1)*A**s*sqrt_up(A)*Q(101,100)**(s+1)
    return min(first,second)

@lru_cache(None)
def del_eps(s,c):
    de=ep=Q(1,c+1)
    for i in range(1,s+1):
        de/=2*i+1+c;ep=(de+ep)/(2*i+2+c)
    return de,ep

@lru_cache(None)
def boundary(r,s,e,c):
    # e=1 odd boundary; e=0 even boundary. Sign is positive for odd s.
    if s%2:return Q(0)
    d=2*s+2-e
    de,ep=del_eps(s,c)
    return f(d)*cof(r,s)*(de if e else ep+Q(r-1,c+1)*de)

@lru_cache(None)
def top(r,s,sharp=False):
    # k=s+1 odd for even s: only an upper FP bound is needed.
    b=Q(1) if s%2==0 else 4+Q(s+1,3)
    return D(s+1,s+1)*b*r*inverse(r,s,s,sharp)

@lru_cache(None)
def direct(r,s,e,sharp=False,force_jensen=False):
    d=2*s+2-e
    err=Q(0) if e else top(r,s,sharp)
    if not force_jensen:
        lower=f(d)*(C(r,d)-sum(inverse(r,s,j,sharp)*C(r,d-2*j)/(2**j*f(j)) for j in range(1,s+1,2)))
        if lower>err+boundary(r,s,e,0): return True
    mean=Q(r,2)
    n=sum(inverse(r,s,j,sharp)*Q(f(d),2**j*f(j)*f(d-2*j))/mean**(2*j) for j in range(1,s+1,2))
    return n+(err+boundary(r,s,e,1))/mean**d<1

@lru_cache(None)
def events(r):
    o=[]
    for i in range(50,99):
        a=Q(i,100); pu=prob(r,a)
        for j in range(11,51):
            b=Q(j,10); eta=4*b/(a*a*r)
            if eta>=1:continue
            p=pu*(1-1/b)
            o.append((a,b,p,eta,log(p.numerator)-log(p.denominator),log(float(a*r))))
    return o

@lru_cache(None)
def choose(r,s,e):
    d=2*s+2-e;k=s+1
    best=None
    for a,b,p,et,lq,lm in events(r):
        eta=et*Q(d-1,2*s-1)
        if eta>=1:continue
        lh=d/8*log1p(-float(eta))
        if not e:
            lp=k*log(float(eta)/4)
            if lp>=lh:continue
            lh+=log1p(-exp(lp-lh))
        score=lq+d*lm+lh
        if best is None or score>best[0]:best=(score,a,b,p,eta)
    return best

def allowed(r,s,e,sharp=False):
    d=2*s+2-e
    b=choose(r,s,e)
    if b is None:return -1,None
    _,a,beta,p,eta=b
    R=p*(a*r)**d
    power=R**8*(1-eta)**d
    pos=isqrt(isqrt(isqrt((power.numerator-1)//power.denominator)))
    err=boundary(r,s,e,0)
    if not e:err+=top(r,s,sharp)+R*(eta/4)**(s+1)
    factor=r**(1 if e else 2)*inverse(r,s,s,sharp)
    B=(pos-err)//factor
    if B>=0:assert (err+factor*B)**8<power
    return B,(a,beta)

def chord(s,e):
    return (6*s)**s if e else (s+1)*(3*(2*s+1)*Q(s+1,s))**s

def bernstein(s,e,B):
    d=2*s+2-e;L=4*(d-1);scale=f(s)
    p=poly(s,1) if e else poly(s+1,0)[1:]
    t=[p[j]*L**j*(scale//comb(s,j)) for j in range(s+1)]
    coeff=[sum(t[j]*comb(i,j) for j in range(i+1)) for i in range(s+1)]
    stack=[(coeff,scale,0)];n=0;depth=0
    while stack:
        v,sc,lev=stack.pop();n+=1;depth=max(depth,lev)
        if min(v)>=-B*sc:continue
        assert min(v[0],v[-1])>=-B*sc,(s,e,B,'endpoint fails')
        assert lev<30,(s,e,B,'subdivision limit')
        a=[0]*(s+1);b=[0]*(s+1);tmp=v[:]
        a[0]=tmp[0]<<s;b[s]=tmp[-1]<<s
        for i in range(1,s+1):
            tmp=[tmp[j]+tmp[j+1] for j in range(len(tmp)-1)]
            a[i]=tmp[0]<<(s-i);b[s-i]=tmp[-1]<<(s-i)
        stack.append((a,sc<<s,lev+1));stack.append((b,sc<<s,lev+1))
    return n,depth

def tail(r,k0,a,b,p):
    assert 5*b/(a*a*r)<=Q(1,2)
    assert k0>=16
    th=Q(6,5);h=Q(101,100);s=k0
    # ratios of all three even errors (and odd boundary) to the positive event.
    Bn=Q(297,32)*th/(a*a*r)
    Bt=th/(a*a*r)
    Bb=4*h*Bt
    vals=[2*(s+1)*th/(p*a*a)*Bn**s,
          2*(2*s+1)*(4+Q(s+1,3))/p*Bt**(s+1),
          64*r*(s+1)**2*(s+2)/p*Bb**(s+1),
          128*h*(s+1)*th/(p*a)*Bb**s]
    ratios=[Q(s+2,s+1)*Bn,
            Q(2*s+3,2*s+1)*(4+Q(s+2,3))/(4+Q(s+1,3))*Bt,
            Q(s+2,s+1)**2*Q(s+3,s+2)*Bb,
            Q(s+2,s+1)*Bb]
    assert all(v<Q(1,4) for v in vals),(r,s,'tail values',list(map(float,vals)))
    assert all(v<1 for v in ratios),(r,s,'tail ratios')

def s0(r):
    # Lower bound after multiplying by (c+1)^2, c in [0,1].
    assert Q(r*r,2)-Q(2*(r-1),3)-(r+1)*cof(r,0)>0,(r,'s0')

def main():
    # Unbounded r>=128: use the same monotone bounds at 128.
    s0(128)
    for s in range(1,16):
        for e in range(2):assert direct(128,s,e,force_jensen=True),(128,s,e,'direct')
    tail(128,16,Q(1,2),Q(2),Q(1,4))
    count=[0,0,0]; targets={}; selected={}
    for r in range(R0,R1+1):
        s0(r)
        a=Q(4,5);b=Q(6,5);tail(r,K,a,b,prob(r,a)*(1-1/b))
        for s in range(1,K):
            for e in range(2):
                if direct(r,s,e):count[0]+=1;continue
                B,ab=allowed(r,s,e)
                if B>=chord(s,e):count[1]+=1;continue
                # If coarse bounds insufficient, use exact Laguerre small shapes
                # or the RSK bound, retaining the stronger of the two.
                if direct(r,s,e,True):count[0]+=1;continue
                B2,ab2=allowed(r,s,e,True)
                if B2>B:B,ab=B2,ab2
                if B>=chord(s,e):count[1]+=1;continue
                assert B>=0,(r,s,e,'no positive budget')
                count[2]+=1
                if (s,e) not in targets or B<targets[s,e]:
                    targets[s,e]=B;selected[s,e]=(r,ab)
        print('RANK',r,'cases',count,flush=True)
    nodes=depth=0
    for (s,e),B in sorted(targets.items()):
        n,l=bernstein(s,e,B);nodes+=n;depth=max(depth,l)
        print('BERNSTEIN',s,e,selected[s,e],n,l,flush=True)
    print('PASS: boundary ranks',R0,'through',R1,'s<K',K,'direct/chord/Bernstein cases',count,
          'distinct Bernstein polynomials',len(targets),'interval nodes',nodes,'max depth',depth)
if __name__=='__main__':main()
