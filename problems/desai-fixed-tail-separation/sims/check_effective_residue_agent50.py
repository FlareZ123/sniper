#!/usr/bin/env python3
"""Finite-mass lift of asymptotic Desai residue trees using exact rational errors."""
from fractions import Fraction as F
from math import factorial, gcd, ceil, floor
from functools import lru_cache
from collections import Counter
import argparse


def mul(a,b,cap=None):
    n=len(a)+len(b)-1
    if cap is not None: n=min(n,cap+1)
    c=[F(0)]*n
    for i,x in enumerate(a):
        for j,y in enumerate(b[:max(0,n-i)]):c[i+j]+=x*y
    return c

def val(a,z):
    v=F(0)
    for x in reversed(a):v=v*z+x
    return v

@lru_cache(None)
def partitions(n,d):
    if n==0:return ((),)
    if n<d:return ()
    return tuple((l,)+p for l in range(d,n+1) for p in partitions(n-l,l))

@lru_cache(None)
def den_series(h,K):
    a=[F(1)]+[F(0)]*K
    for i in range(1,h):
        for j in range(1,K+1):a[j]+=i*a[j-1]
    return a

@lru_cache(None)
def den(h,z):
    v=F(1)
    for i in range(1,h):v*=1-i*z
    return v

@lru_cache(None)
def signed_subsets(fixed):
    a={0:1}
    for l in fixed:
        b=a.copy();sgn=(-1)**(l+1)
        for h,c in a.items():b[h+l]=b.get(h+l,0)+sgn*c
        a=b
    return tuple(sorted((h,c) for h,c in a.items() if c))

def group(p):
    return Counter(p).items()

def remainder_term(h,q,poly,K,z):
    p=h-q
    major=val(poly,z)/den(h,z)
    n=K-p
    if n<0:return major*z**(-n-1)
    first=mul(poly,den_series(h,n),n)
    v=(major-val(first,z))/z**(n+1)
    assert v>=0
    return v

@lru_cache(None)
def large_h_bound(M0,K,d,f,Q,H):
    assert H<=M0//2 and M0>d*Q and K+Q<=H and K+2<=(d-1)*Q
    low=F(2**f*factorial(H))/(1-F(H-1,M0))**H*sum(
        F(M0)**(K+1+q-H)/(d**q*factorial(q)) for q in range(Q))
    high=F(2**f,2*d)*(F(factorial(Q)*d**Q)/(1-F(d*Q,M0))**Q)**(d-1)*F(M0)**(K+2-(d-1)*Q)
    return low+high

@lru_cache(None)
def bound(M0,K,rho,L,prior,alpha):
    """Absolute uniform error after order K; actual future slopes frozen at M.
    Common-only terms are removed before taking absolute values.
    """
    C=sum(rho);d=L+1 if alpha else L+2
    Q=ceil(F(K+3,d-1))+1
    H=max(K+Q+2,C+L+1,ceil(F((K+1)*d,d-1)))
    z=F(1,M0);total=F(0)
    fixed=rho+(L,) if alpha else rho
    known={L+1:(F(1,L+1),-F(C+L,L+1))} if alpha else dict((l,(a,b)) for l,a,b in prior)
    for a,c in signed_subsets(fixed):
        for h in range(a,H):
            for p in partitions(h-a,d):
                if alpha and any(l!=d for l in p):continue
                if not p:continue # fixed-only difference handled separately below
                num=[F(abs(c)*factorial(h)),F(2*h*abs(c)*factorial(h))]
                for l,m in group(p):
                    for i in range(m):
                        aa,bb=known.get(l,(F(1,l),F(0)))
                        num=mul(num,[abs(aa),abs(bb-i)])
                    num=[v/factorial(m) for v in num]
                total+=remainder_term(h,len(p),num,K,z)
    if alpha:
        for a,c in signed_subsets(rho):
            h=a+L; c=abs(c)
            assert h<H
            total+=remainder_term(h,0,[F(c*factorial(h)),F(2*h*c*factorial(h))],K,z)
    return total+large_h_bound(M0,K,d,len(fixed),Q,H)

@lru_cache(None)
def coeffs(K,rho,L,counts,alpha):
    """Coefficient list through degree K; common only canceled explicitly."""
    C=sum(rho);d=L+1 if alpha else L+2
    H=ceil(F((K+1)*d,d-1))
    fixed=rho+(L,) if alpha else rho
    affine={L+1:(F(1,L+1),-F(C+L,L+1))} if alpha else dict((l,(a,b)) for l,a,b in counts)
    out=[F(0)]*(K+1)
    for a,c in signed_subsets(fixed):
        for h in range(a,H):
            for p in partitions(h-a,d):
                if not p or any(l not in affine for l in p):continue
                order=h-len(p)
                if order>K:continue
                sign=(-1)**(sum(p)+len(p))
                num=[F(sign*c*factorial(h)),F(-2*h*sign*c*factorial(h))]
                for l,m in group(p):
                    aa,bb=affine[l]
                    for i in range(m):num=mul(num,[aa,bb-i])
                    num=[v/factorial(m) for v in num]
                series=mul(num,den_series(h,K-order),K-order)
                for i,x in enumerate(series):out[order+i]+=x
    if alpha:
        for a,c in signed_subsets(rho):
            h=a+L
            if h>K:continue
            c*=(-1)**(L+1)
            num=[F(c*factorial(h)),F(-2*h*c*factorial(h))]
            for i,x in enumerate(mul(num,den_series(h,K-h),K-h)):out[h+i]+=x
    return tuple(out)

def crt(m,d,r,q):
    g=gcd(d,q)
    if (r-m)%g:return None
    u=q//g;t=((r-m)//g*pow(d//g,-1,u))%u if u>1 else 0
    n=d*u;return (m+d*t)%n,n


AUDIT=[]

def gate(M0,L,rho,j,prior,a,m,d):
    """Compute exact expanded interval; refuse all additional nonasymptotic branches."""
    aa=coeffs(j,rho,L,(),True)
    bb=coeffs(j,rho,L,prior+((j,a,F(0)),),False)
    dif=[x-y for x,y in zip(aa,bb)]
    assert all(x==0 for x in dif[:-1]),(L,rho,j,prior,a,dif)
    K=dif[-1]/((-1)**(j+1)*factorial(j))
    E=F(ceil((bound(M0,j,rho,L,(),True)+bound(M0,j,rho,L,prior,False))/factorial(j)))
    R=1-sum(l*ai for l,ai,bi in prior)-j*a
    offset=sum(rho)+sum(l*bi for l,ai,bi in prior)
    u=j*(j-1)//2-2*j
    # b*(1+u z) >= K-E z;
    # b*(1+(u+j)z) <= K+R+(E-offset) z.
    z=F(1,M0);assert 1+u*z>0 and 1+(u+j)*z>0
    lo=min(K,(K-E*z)/(1+u*z)); hi=max(K+R,(K+R+(E-offset)*z)/(1+(u+j)*z))
    if not a:lo=max(lo,F(0))
    q=a.denominator;p=a.numerator;g=gcd(d,q)
    low=ceil(q*lo);high=floor(q*hi);low+=(-p*m-low)%g
    nxt=[]
    # Lattice endpoints for the limiting interval.  A zero slope also requires b>=0.
    L0=max(K,F(0)) if not a else K
    r=(-p*m)%g
    tlo=ceil((q*L0-r)/g);thi=floor((q*(K+R)-r)/g)
    bm=F(r+g*(tlo-1),q);bp=F(r+g*(thi+1),q)
    # A lower boundary below zero when a=0 is excluded directly by b>=0.
    for B in range(low,high+1,g):
        b=F(B,q)
        if not K<=b<=K+R:
            return None, (j,rho,prior,a,m,d,K,R,lo,hi,b,E)
        md=crt(m,d,(-B*pow(p,-1,q))%q if q>1 else 0,q)
        assert md is not None
        nxt.append((prior+((j,a,b),),(b-K)/(j+1),*md))
    assert (not a and bm<0) or (bm<K and bm*(1+u*z)<K-E*z)
    assert bp>K+R and bp*(1+(u+j)*z)>K+R+(E-offset)*z
    assert len(nxt)==max(0,thi-tlo+1)
    AUDIT.append((M0,L,rho,j,K,R,E,offset,u,q,r,g,tlo,thi,bm,bp,not a))
    return nxt,None

def run(M0,L,rho,maxj):
    C=sum(rho);er=sum(l%2==0 for l in rho)%2
    if L%2==0 and er:return [],None
    d=L+1;m=(C+L)%d
    if L%2:m=(C+L+d*(1-er))%(2*d);d*=2
    states=[((),F(C+2,(L+1)*(L+2)),m,d)];stats=[]
    for j in range(L+2,maxj+1):
        nxt=[]
        for prior,a,m,d in states:
            ns,err=gate(M0,L,rho,j,prior,a,m,d)
            if err:return stats,err
            nxt+=ns
        stats.append(len(nxt))
        if not nxt:return stats,None
        states=nxt
    return stats,('survives',L,rho,len(states))

def check(M0,L,maxj,verbose=False):
    assert M0>=7*L*max(1024,243*L)
    cases=[r for c in range(3*L) for r in partitions(c,2)]
    maximum=0;nodes=0
    for rho in cases:
        stats,err=run(M0,L,rho,maxj)
        if err:
            if verbose:print('FAIL',rho,stats,err[0],str(err[-1])[:40],flush=True)
            return False,rho,stats,err
        if verbose:print('PASS',rho,stats,flush=True)
        nodes+=sum(stats);maximum=max([maximum]+stats)
    return True,len(cases),nodes,maximum

CERTIFIED={3:21504,4:500000,5:100000,6:500000,7:1000000,8:5000000,9:100000000}

def lean_rat(x):
    x=F(x)
    return f'(({x.numerator} : Rat) / {x.denominator})'

def write_lean(path):
    # The generated declarations kernel-check every boundary comparison independently
    # of Python's rational inequality implementation. The analytic tail estimates
    # and coefficient-generation correctness are not formally verified by this file.
    with open(path,'w') as f:
        f.write('import Std\nnamespace EffectiveResidue50Endpoints\nset_option maxRecDepth 8192\nset_option maxHeartbeats 0\n')
        for i,row in enumerate(AUDIT):
            M0,L,rho,j,K,R,E,O,u,q,r,g,tlo,thi,bm,bp,zero=row
            z=F(1,M0)
            if zero and bm<0: lower=f'{lean_rat(bm)} < 0'
            else: lower=f'{lean_rat(bm)} < {lean_rat(K)} ∧ {lean_rat(bm)} * (1+{lean_rat(u)}*{lean_rat(z)}) < {lean_rat(K)}-{lean_rat(E)}*{lean_rat(z)}'
            upper=f'{lean_rat(K)}+{lean_rat(R)} < {lean_rat(bp)} ∧ {lean_rat(K)}+{lean_rat(R)}+({lean_rat(E)}-{lean_rat(O)})*{lean_rat(z)} < {lean_rat(bp)}*(1+{lean_rat(u+j)}*{lean_rat(z)})'
            # Nearest lattice boundary and adjacent inside value checks.
            grid=f'{lean_rat(bm)} = ({lean_rat(r)}+{lean_rat(g)}*{lean_rat(tlo-1)})/{lean_rat(q)} ∧ {lean_rat(bp)} = ({lean_rat(r)}+{lean_rat(g)}*{lean_rat(thi+1)})/{lean_rat(q)}'
            f.write(f'theorem gate{i} : ({lower}) ∧ ({upper}) ∧ ({grid}) := by grind\n')
        f.write('end EffectiveResidue50Endpoints\n')
        for i in range(len(AUDIT)):f.write(f'#print axioms EffectiveResidue50Endpoints.gate{i}\n')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('L',type=int,nargs='?');p.add_argument('M0',type=int,nargs='?');p.add_argument('--depth',type=int,default=20);p.add_argument('--verbose',action='store_true');p.add_argument('--lean-output');a=p.parse_args()
    pairs=CERTIFIED.items() if a.L is None else [(a.L,a.M0 or CERTIFIED[a.L])]
    for L,M0 in pairs:
        before=len(AUDIT);result=check(M0,L,L+a.depth,a.verbose)
        print(L,M0,result if result[0] else result[:3], 'gates',len(AUDIT)-before,flush=True);assert result[0]
    if a.lean_output:write_lean(a.lean_output)
