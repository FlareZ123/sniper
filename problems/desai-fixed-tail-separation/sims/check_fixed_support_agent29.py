"""Exact independent tests of the fixed-support separation theorem.
Run Python 3 (standard library only). No random sampling.
"""
from collections import Counter, defaultdict
from fractions import Fraction as Q
from functools import lru_cache
from itertools import permutations, product
from math import comb, factorial, prod

@lru_cache(None)
def partitions(n,lo=1):
    if n==0: return ((),)
    return tuple((d,)+p for d in range(lo,n+1) for p in partitions(n-d,d))

def fall(x,r):
    return prod(x-i for i in range(r))

def rise(x,r):
    return prod(x+i for i in range(r))

def cycle_type(p):
    seen=set();sizes=[]
    for i in range(len(p)):
        if i in seen: continue
        j=i;d=0
        while j not in seen:
            seen.add(j);d+=1;j=p[j]
        sizes.append(d)
    return tuple(sorted(sizes))

@lru_cache(None)
def histograms(n):
    h=defaultdict(Counter)
    # Fix one n-cycle; conjugation proves the cycle-type law agrees with
    # the product of two independently uniform members of their classes.
    for p in permutations(range(n)):
        h[cycle_type(p)][cycle_type(tuple((v+1)%n for v in p))]+=1
    return h

@lru_cache(None)
def placement(n,shape,alpha):
    return Q(sum(prod(fall(shape[j],a) for j,a in zip(I,alpha))
                 for I in permutations(range(len(shape)),len(alpha))),
             fall(n,sum(alpha)))

@lru_cache(None)
def assignment_poly(lam,alpha):
    # Sum all ordered injections, aggregating degree in the moment index r.
    if not alpha: return (1,)
    if len(lam)<len(alpha):return (0,)*(sum(alpha)+1)
    a=alpha[0];out=[0]*(sum(alpha)+1)
    for i,b in enumerate(lam):
        if i and b==lam[i-1]:continue
        weight=lam.count(b)
        q=assignment_poly(lam[:i]+lam[i+1:],alpha[1:])
        p=[comb(a,r)*fall(b,a-r)*rise(b,r) for r in range(a+1)]
        for r,v in enumerate(p):
            for j,u in enumerate(q):out[r+j]+=weight*v*u
    return tuple(out)

@lru_cache(None)
def coeff(typ,alpha):
    """P(x)=sum_r C_r (x-L)_r / L^rising_r, C_r includes law of lambda."""
    L=sum(typ);k=sum(alpha);c=[Q(0)]*(k+1)
    hist=histograms(L)[typ];total=sum(hist.values())
    for lam,weight in hist.items():
        for r,z in enumerate(assignment_poly(lam,alpha)):c[r]+=Q(weight*z,total)
    return tuple(x/rise(L,r) for r,x in enumerate(c))

@lru_cache(None)
def P(x,typ,alpha):
    return sum(c*fall(x-sum(typ),r) for r,c in enumerate(coeff(typ,alpha)))

def f(x,typ,alpha):
    return P(x,typ,alpha)/fall(x,sum(alpha))

def residue(h,typ,alpha):
    k=sum(alpha)
    return P(h,typ,alpha)*Q((-1)**(k-1-h),factorial(h)*factorial(k-1-h))

def f_partial(x,typ,alpha):
    k=sum(alpha);L=sum(typ)
    return coeff(typ,alpha)[-1]+sum(residue(h,typ,alpha)/(x-h) for h in range(1,min(k,L)))

def main():
    count=0;algebra=0;sharp=0
    for n in range(2,9):
        cnt=0
        for mu,hist in histograms(n).items():
            typ=tuple(x for x in mu if x>1)
            if not typ:continue
            L=sum(typ);total=sum(hist.values())
            for k in range(1,n+1):
                for alpha in partitions(k):
                    truth=sum(Q(count,total)*placement(n,lam,alpha) for lam,count in hist.items())
                    got=f(n,typ,alpha)
                    assert got==truth==f_partial(n,typ,alpha),(n,typ,alpha,got,truth)
                    cnt+=1
        count+=cnt
        print('n',n,'literal product-law comparisons',cnt,flush=True)
    for L in range(2,9):
        for typ in partitions(L,2):
            for k in range(1,11):
                for alpha in partitions(k):
                    assert P(0,typ,alpha)==0,(L,typ,alpha,'0')
                    assert all(P(h,typ,alpha)==0 for h in range(L,k)),(L,typ,alpha,'extra')
                    n=max(k,L)+5
                    assert f(n,typ,alpha)==f_partial(n,typ,alpha)
                    algebra+=1
        # All k,L >=2: exact universal denominator attained.
        for k in range(2,13):
            typ=(L,)
            if k<=L:
                alpha=(1,)*k
                hist=histograms(L)[typ];total=sum(hist.values())
                e=sum(Q(c,total)*sum(prod(lam[j] for j in I) for I in permutations(range(len(lam)),k))
                      for lam,c in hist.items())
                constant=e/rise(L,k)
            else:
                alpha=(1,)*(L-1)+(k-L+1,)
                constant=Q(factorial(L)*prod(factorial(a) for a in alpha),factorial(k+L-1))
            assert constant>0
            assert all(residue(h,typ,alpha)!=0 for h in range(1,min(L,k)))
            for n in (max(k,L),max(k,L)+1,max(k,L)+6):
                assert f(n,typ,alpha)==constant*prod(Q(n+h,n-h) for h in range(1,min(k,L)))
                sharp+=1
    print('PASS:',count,'literal product-law comparisons;',algebra,'exact numerator/reduced-form checks;',sharp,'sharpness formula checks')

if __name__=='__main__':main()
