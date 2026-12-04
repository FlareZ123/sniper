#!/usr/bin/env python3
"""Independent nine-variable polynomial certificate for Dressler-Krone Q3.15.
Only the preparation of rational centers and inverse Jacobians uses mpmath.
All decisive inequalities are exact Gaussian integer / Fraction arithmetic.
Run from anywhere: python3 review_b_agent44.py [witness.txt]
"""
from collections import defaultdict
from fractions import Fraction
from itertools import combinations
from pathlib import Path
import hashlib
import sys
import mpmath as mp

D = 10**5
S = 10**40
H = 10**16
N = 9
Z = (0,0)

def req(condition, msg):
    if not condition: raise ArithmeticError(msg)

def add(a,b): return (a[0]+b[0], a[1]+b[1])
def sub(a,b): return (a[0]-b[0], a[1]-b[1])
def mul(a,b): return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def scale(a,c): return (a[0]*c,a[1]*c)
def mag(a): return abs(a[0])+abs(a[1])
def dot(a,b):
    z=Z
    for u,v in zip(a,b): z=add(z,mul(u,v))
    return z

def det(a):
    """Integer determinant by fraction-free Bareiss elimination, with pivoting."""
    n=len(a)
    if n==0: return 1
    a=[row[:] for row in a]; sign=1; last=1
    for k in range(n-1):
        p=next((i for i in range(k,n) if a[i][k]),None)
        if p is None: return 0
        if p!=k: a[k],a[p]=a[p],a[k]; sign=-sign
        pivot=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                q,r=divmod(pivot*a[i][j]-a[i][k]*a[k][j],last)
                req(r==0,'nonexact Bareiss division')
                a[i][j]=q
            a[i][k]=0
        last=pivot
    return sign*a[-1][-1]

def subsets(mask):
    s=mask
    while True:
        yield s
        if not s: break
        s=(s-1)&mask

def bits(mask): return [i for i in range(N) if mask>>i&1]

def polynomial(a,rows,cols):
    """Numerators of coefficients of det((A + D*diag(x))[rows,cols])/D^m.
    Here A is the integer off-diagonal matrix. Sorted indices make the
    matched diagonal cofactors order-preserving, even for nonprincipal minors.
    """
    rows=sorted(rows); cols=sorted(cols); m=len(rows)
    mask=sum(1<<i for i in set(rows)&set(cols)); out={}
    for s in subsets(mask):
        chosen=set(bits(s)); rr=[i for i in rows if i not in chosen]; cc=[i for i in cols if i not in chosen]
        sign=(-1)**sum(rows.index(i)+cols.index(i) for i in chosen)
        c=sign*D**len(chosen)*det([[a[i][j] for j in cc] for i in rr])
        if c: out[s]=c
    return out,m

def numerical(polys,seed):
    mp.mp.dps=90
    pp=[[(s,mp.mpf(c)/D**m) for s,c in p.items()] for p,m in polys]
    def fj(x):
        mon=[mp.mpc(1)]*(1<<N)
        for s in range(1,1<<N):
            b=s&-s;mon[s]=mon[s^b]*x[b.bit_length()-1]
        f=mp.matrix(N,1);j=mp.matrix(N,N)
        for k,p in enumerate(pp):
            for s,c in p:
                f[k]+=c*mon[s]
                for i in bits(s): j[k,i]+=c*mon[s^(1<<i)]
        return f,j
    x=mp.matrix([mp.mpc(u,v)/D for u,v in seed])
    for _ in range(10):
        f,j=fj(x); x-=mp.lu_solve(j,f)
    rnd=lambda v:(int(mp.nint(mp.re(v)*S)),int(mp.nint(mp.im(v)*S)))
    xx=[rnd(v) for v in x]
    _,j=fj(mp.matrix([mp.mpc(u,v)/S for u,v in xx])); b=mp.inverse(j)
    return xx,[[rnd(b[i,k]) for k in range(N)] for i in range(N)]

def translated(poly,xx):
    """Exact Gaussian numerator P_T of coefficient y^T in f(xx/S + y).
    All coefficients share positive denominator D^m S^m.
    """
    p,m=poly; mon=[(1,0)]*(1<<N)
    for s in range(1,1<<N):
        b=s&-s;mon[s]=mul(mon[s^b],xx[b.bit_length()-1])
    out=defaultdict(lambda:Z)
    for s,c in p.items():
        for t in subsets(s):
            rest=s^t
            out[t]=add(out[t],scale(mon[rest],c*S**(m-rest.bit_count())))
    return out,D**m*S**m

def certify(polys,pivot,xx,b):
    qdata=[translated(p,xx) for p in polys]
    den=qdata[0][1]; req(all(d==den for p,d in qdata),'different polynomial denominators')
    f=[p[0] for p,d in qdata]; j=[[p[1<<i] for i in range(N)] for p,d in qdata]
    err=Fraction(max(sum(mag(sub((den*S if i==k else 0,0),dot(b[i],col))) for k,col in enumerate(zip(*j))) for i in range(N)),den*S)
    bn=Fraction(max(sum(map(mag,row)) for row in b),S)
    eta=Fraction(max(mag(dot(row,f)) for row in b),S*den)
    # Multi-affine centered Taylor polynomial bounds every Jacobian row.
    delta=max(sum((Fraction(s.bit_count()*mag(c),den*H**(s.bit_count()-1)) for s,c in p.items() if s.bit_count()>=2),Fraction(0)) for p,d in qdata)
    q=err+bn*delta
    req(bn<10**6 and all(mag(z)<1999*S for z in xx),'uniform perturbation bound failure')
    req(q<1 and eta<Fraction(1,H)*(1-q),'contraction/self-map failure')
    pp,pden=translated(pivot,xx)
    pv=Fraction(mag(pp[0]),pden)
    variation=sum((Fraction(mag(c),pden*H**s.bit_count()) for s,c in pp.items() if s),Fraction(0))
    req(pv>variation,'rank-six pivot not certified nonzero')
    req(any(abs(v)*H>S for u,v in xx),'nonreality failure')
    return q,eta,pv-variation

def main(path):
    data=Path(path).read_bytes()
    req(hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()=='94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9','wrong pinned data')
    ls=[l.split() for l in data.decode().splitlines() if l.strip() and not l.startswith('#')]
    a=[list(map(int,l)) for l in ls[:9]]; boxes=[]; qmax=Fraction(0); etamax=Fraction(0); pvmin=None
    for k,l in enumerate(ls[9:],1):
        r,c=map(lambda s:list(map(int,s)),l[:2]); seed=list(map(int,l[2:]));seed=list(zip(seed[::2],seed[1::2]))
        polys=[polynomial(a,r+[i],c+[j]) for i in range(N) if i not in r for j in range(N) if j not in c]
        pivot=polynomial(a,r,c)
        xx,b=numerical(polys,seed)
        q,eta,pv=certify(polys,pivot,xx,b)
        boxes.extend([xx,[(u,-v) for u,v in xx]])
        qmax=max(qmax,q); etamax=max(etamax,eta); pvmin=pv if pvmin is None else min(pvmin,pv)
        print('certified conjugate pair',k,flush=True)
    req(len(boxes)==42,'wrong box count')
    for x,y in combinations(boxes,2):
        req(any(mag(sub(u,v))*H>2*S for u,v in zip(x,y)),'overlapping diagonal balls')
    req(qmax<Fraction(1,10**5) and etamax<Fraction(1,10**25) and pvmin>1,'summary bound failure')
    print('PASS: 42 distinct simple nonreal rank-six completions; all 861 pair separations; every pivot nonzero')
    print('exact global bounds: q < 10^-5, eta < 10^-25, pivot L1 norm > 1, ||B|| < 10^6, center norm < 1999')
    # Any entrywise data change <= 10^-50 in scalar L1 norm.  All entries
    # in the completion boxes stay below 2000, so telescoping products
    # in the 7x7 determinants and 6x6 derivative cofactors gives these bounds.
    from math import factorial
    eps=Fraction(1,10**50); M=2000
    ef=factorial(7)*7*M**6*eps; ej=N*factorial(6)*6*M**5*eps
    ep=factorial(6)*6*M**5*eps
    qpert=Fraction(1,10**5)+10**6*ej
    etapert=Fraction(1,10**25)+10**6*ef
    req(qpert<1 and etapert<Fraction(1,H)*(1-qpert) and ep<1, 'perturbed contraction or pivot bound')
    print('PASS: all contractions, pivots, and separations persist for entrywise data perturbation <= 10^-50')
    print('diagnostic approximate maxima/minimum:',float(qmax),float(etamax),float(pvmin))

if __name__=='__main__': main(sys.argv[1] if len(sys.argv)>1 else Path(__file__).with_name('witness.txt'))
