#!/usr/bin/env python3
"""Exact asymptotic residue sieve for odd Desai I0 collisions.
All arithmetic Fraction, no floating point.
"""
from fractions import Fraction as F
from collections import Counter, defaultdict
from math import factorial, gcd, ceil, floor
from functools import lru_cache
import argparse

@lru_cache(maxsize=None)
def weight(h,d):
    # coefficient of z^(h+d) in h! z^h (1-2hz) prod_{i<h}(1-iz)^(-1)
    if d<0: return 0
    a=[1]+[0]*d
    for i in range(h):
        for k in range(1,d+1): a[k]+=i*a[k-1]
    return factorial(h)*(a[d]-(2*h*a[d-1] if d else 0))

def mul1(p,a,b):
    # p in z^(-1), multiply by a z^-1 + b
    out=[F(0)]*(len(p)+1)
    for i,x in enumerate(p):
        out[i]+=b*x;out[i+1]+=a*x
    return out

def sig(l): return -1 if l%2==0 else 1

@lru_cache(maxsize=None)
def factor_terms(l,a,b,J):
    # list (mass h, number of inverse-z powers v, coeff)
    out=[(0,0,F(1))]; p=[F(1)]
    maxm=J//(l-1) if a else J//l
    if not a:
        assert b.denominator==1 and b>=0
        maxm=min(maxm,int(b))
    for m in range(1,maxm+1):
        p=mul1(p,a,b-m+1)
        f=F(sig(l)**m,factorial(m))
        out.extend((l*m,v,f*x) for v,x in enumerate(p) if x and l*m-v<=J)
    return tuple(out)

@lru_cache(maxsize=None)
def coefficient(counts,J):
    # count tuple (length, slope, offset)
    p={(0,0):F(1)}
    for l,a,b in counts:
        if not (a or b): continue
        terms=factor_terms(l,a,b,J)
        nxt=defaultdict(F)
        for (h,v),c in p.items():
            for h2,v2,c2 in terms:
                if h+h2-v-v2<=J:
                    nxt[h+h2,v+v2]+=c*c2
        p={k:v for k,v in nxt.items() if v}
    return sum(c*weight(h,J-h+v) for (h,v),c in p.items())

def crt(m,d,r,q):
    """x=m mod d and x=r mod q, canonical combined residue or None."""
    g=gcd(d,q)
    if (r-m)%g: return None
    u=q//g
    t=((r-m)//g*pow(d//g,-1,u))%u if u>1 else 0
    n=d*u
    return (m+d*t)%n,n

def partitions(n,lo=2):
    if n==0: yield ()
    for a in range(lo,n+1):
        for p in partitions(n-a,a):yield (a,)+p

def run(L,rho,maxj,maxstates=100000,verbose=False):
    C=sum(rho); er=sum(x%2==0 for x in rho)%2
    if L%2==0 and er!=0:return {'L':L,'rho':rho,'status':'parity-excluded','depth':0,'counts':[]}
    common=tuple((l,F(0),F(b)) for l,b in sorted(Counter(rho).items()))
    acounts=common+((L,F(0),F(1)),(L+1,F(1,L+1),F(-C-L,L+1)))
    a0=F(C+2,(L+1)*(L+2))
    j0=L+2
    # Verify a0 directly at leading order j0-1.
    D=coefficient(acounts,j0-1)-coefficient(common+((j0,a0,F(0)),),j0-1)
    assert D==0,(L,rho,D)
    d=L+1; m=(C+L)%d
    if L%2: m=(C+L+(L+1)*(1-er))%(2*d);d*=2
    states=[((),a0,m,d)] # prior (length,slope,offset), current slope, residue, modulus
    stats=[]
    for j in range(j0,maxj+1):
        A=coefficient(acounts,j)
        nxt=[]
        for prior,a,m,d in states:
            R=1-sum(l*ai for l,ai,bi in prior)-j*a
            if R<0: continue
            K=(A-coefficient(common+prior+((j,a,F(0)),),j))/ (sig(j)*factorial(j))
            q=a.denominator;p=a.numerator
            lo,hi=ceil(q*K),floor(q*(K+R))
            if not a:lo=max(lo,0)
            # Compatible residues imply B=-p*m mod gcd(d,q).
            g=gcd(d,q)
            lo+=( -p*m-lo)%g
            if hi>=lo and (hi-lo)//g+1>maxstates:
                return {'L':L,'rho':rho,'status':'branch-cap','depth':j,'counts':stats,'largest_q':q,'potential':(hi-lo)//g+1}
            for B in range(lo,hi+1,g):
                b=F(B,q)
                r=(-B*pow(p,-1,q))%q if q>1 else 0
                md=crt(m,d,r,q)
                if md is None:continue
                a1=(b-K)/(j+1)
                assert 0<=a1<=R/(j+1)
                nxt.append((prior+((j,a,b),),a1,*md))
                if len(nxt)>maxstates:
                    return {'L':L,'rho':rho,'status':'branch-cap','depth':j,'counts':stats,'largest_q':q}
        stats.append(len(nxt))
        if verbose:print('step',L,rho,j,len(nxt),'max denominator',max((x[1].denominator for x in nxt),default=0),flush=True)
        if not nxt:return {'L':L,'rho':rho,'status':'excluded','depth':j,'counts':stats}
        states=nxt
    return {'L':L,'rho':rho,'status':'survives','depth':maxj,'counts':stats,'states':states[:5]}

def main():
    p=argparse.ArgumentParser();p.add_argument('--L',type=int,default=2);p.add_argument('--through',type=int);p.add_argument('--depth',type=int,default=12);p.add_argument('--maxstates',type=int,default=100000);p.add_argument('--verbose',action='store_true');p.add_argument('--empty',action='store_true');a=p.parse_args()
    for L in range(a.L,(a.through or a.L)+1):
        cases=[()] if a.empty else [r for c in range(L) for r in partitions(c)]
        for rho in cases:
            ans=run(L,rho,L+a.depth,a.maxstates,a.verbose);print(ans,flush=True)
if __name__=='__main__':main()
