"""All-order fixed-b cubic replay with far-pair gates at additional primes.

Inherits A73's proven X<21*min(b,X-b), lifted Bezout cap, Hensel
pruning and bitset divisor enumeration. A successful zero-residual run
covers all p, not just a bounded graph-order search. Extra gates are
sufficient exclusions only; not testing every prime cannot cause false
exclusion. A resource-aborted job is not an exhaustive run.
"""
from cone_small_complement73 import *
from cone_cubic_crossdensity_search73 import spectral_cubic,diagonal_gate,lifted_cubic_gate
from cone_cubic_liftsearch73 import twin_motif_gate
from cone_bitdiv73 import candidates_fast
import argparse

SMALL_PRIMES = tuple(map(int,S.primerange(2,1000)))

def far_pair_gate(X,b,k,V,primes):
    if X<=10:return None
    Go,c,co,ci,G,U,D,Q,W,_=V
    a=k-1;u=X-4
    Lam=G+(u+1)*ci+a*c
    beta=(Lam/ci+3)*U-Q
    g=G+u*ci+a*c
    # If e>Cstar and z<r, at least one of these three rational
    # factors has positive prime valuation; small extra primes suffice
    # as a sound partial gate.
    primes=set(primes)|{ell for ell in SMALL_PRIMES
        if Go.denominator%ell==0 or c.numerator%ell==0 or ci.denominator%ell==0}
    for ell in sorted(primes):
        z=val(Go,ell);r=min(val(b*c,ell),val(co,ell))
        gam=val(c,ell);al=val(ci,ell);e=2*gam-z
        if z>=r:continue
        C=max(al+int(ell==2),val(Lam,ell))
        m0=min(val(U,ell),val(D,ell),val(Q,ell))
        bounds=[]
        if e>C:bounds.append(m0+al-C)
        v=val(g,ell)
        if v<min(al,e):bounds.append(-v)
        if bounds and val(beta,ell)<e+max(bounds)-al:return ell
    return None

def search(b,lo=6,hi=None):
    tot=[0]*11;rem=[]
    for X in range(lo,21*b if hi is None else min(hi+1,21*b)):
        f=3;kind='cubic_lift';u=X-4;q=b+1
        if X%2 or b>=X or X>=21*min(b,X-b) or b*q>=X*u or q==u or gcd(b//gcd(b,X),u//gcd(u,q))>1:continue
        tot[0]+=1
        J,allowed,r0,M,ok=prune(kind,X,f,b)
        raw=prod(v+1 for v in setup(kind,X,f,b)[4].values());new=prod(len(es) for es in allowed.values()) if ok else 0
        tot[1]+=raw;tot[2]+=new
        np,pp=candidates_fast(X,f,b,J,allowed,r0,M,feasible,polyval) if ok else (0,[])
        tot[3]+=np;tot[4]+=len(pp)
        for k in pp:
            V=evals(X,f,b,k);den=V[0].denominator
            primes=[ell for ell in allowed if den%ell==0]
            for ell in primes:
                while den%ell==0:den//=ell
            assert den==1
            if pole_gate('cubic',X,f,b,k,V,primes):tot[5]+=1;continue
            if diagonal_gate(X,b,k,V,primes):tot[6]+=1;continue
            if lifted_cubic_gate(X,b,k,V,primes):tot[7]+=1;continue
            if spectral_cubic(X,f,b,k,V):tot[8]+=1;continue
            if twin_motif_gate(X,b,k,V,primes):tot[9]+=1;continue
            ell=far_pair_gate(X,b,k,V,primes)
            if ell:
                tot[10]+=1
                print('FAR',X,b,k,'prime',ell,flush=True)
                continue
            rem.append((X,f,b,k))
            print('RESIDUAL',X,f,b,k,flush=True)
        print('X',X,'divisors',raw,new,'candidates',np,len(pp),flush=True)
    print('TOTAL b',b,'counts',tot,'residuals',rem,flush=True)
    return tot,rem

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('b',type=int)
    ap.add_argument('--lo',type=int,default=6)
    ap.add_argument('--hi',type=int)
    a=ap.parse_args()
    # Mandatory tiny scalar regression, not a repeat of the b=7 search.
    assert far_pair_gate(24,7,260,evals(24,3,7,260),[79])==2
    search(a.b,a.lo,a.hi)
