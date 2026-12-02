"""Exact order-only union-bound certificate for the noncentral involution lemma.
Uses integer arithmetic and rational probabilities, no finite-group data.
"""
from math import comb, isqrt
from functools import lru_cache
from fractions import Fraction


def mul(p,q,k):
    r=[0]*min(len(p)+len(q)-1,k+1)
    for i,a in enumerate(p):
        for j,b in enumerate(q[:k+1-i]):
            r[i+j]+=a*b
    return tuple(r)


@lru_cache(None)
def power(p,e,k):
    if e==0: return (1,)
    if e==1: return p[:k+1]
    h=power(p,e//2,k)
    h=mul(h,h,k)
    return mul(h,p,k) if e%2 else h


@lru_cache(None)
def cycle(L,compatible):
    # tr(M^L), M=[[1,2z],[1,z]]; then correct the full-occupancy term.
    a=(2,)
    b=(1,1)
    for l in range(2,L+1):
        c=list(mul(b,(1,1),l))
        for i,v in enumerate(a):
            c[i+1]+=v  # det(M)=-z
        a,b=b,tuple(c)
    p=list(b)
    p[-1]+=1 if compatible else -1
    return tuple(p)


@lru_cache(None)
def fail(N,k,d,F):
    # F = number of short cosets, either 0 or fixed by h^(d/2).
    assert (N-F)%d==0
    p=power(cycle(d,d%2==0),(N-F)//d,k)
    if F:
        assert d%2==0 and F%(d//2)==0
        p=mul(p,power(cycle(d//2,d//2%2==1),F//(d//2),k),k)
    return Fraction(p[k] if k<len(p) else 0,comb(N,k)*2**k)


def involution_bound(n):
    # Count identity together with involutions. If p is an odd prime
    # divisor, a coset of an order-p subgroup contains at most one
    # involution unless it is an inverting coset of its normalizer.
    odds=[p for p in range(3,n+1,2) if n%p==0 and
          all(p%d for d in range(2,isqrt(p)+1))]
    if odds:
        p=max(odds)
        return n*(p+1)//(2*p)
    return 3*n//4  # nonabelian group: standard 3/4 involution bound


def ub(n,c):
    N=n//2
    k=n//3+1
    F=N//c
    assert N%c==0 and (N-F)%2==0
    ct=c*fail(N,k,2,F)
    p2=fail(N,k,2,0) if N%2==0 else Fraction(0)
    possibilities=[]
    for d in range(3,n+1):
        if n%d: continue
        if N%d==0:
            possibilities.append(fail(N,k,d,0)/2)
        if d%2==0 and F%(d//2)==0 and (N-F)%d==0:
            possibilities.append(fail(N,k,d,F)/2)
    p=max(possibilities,default=Fraction(0))
    smax=min(n-1-c,involution_bound(n)-1-c)
    if smax<0: return Fraction(0)  # impossible class size
    return ct+(n-1-c)*p+smax*max(Fraction(0),p2-p)


def verify():
    assert cycle(1,True)==(1,2)
    assert cycle(2,True)==(1,4,2)
    assert cycle(3,False)==(1,6,6,0)
    assert cycle(3,True)==(1,6,6,2)
    # Brute-force small cycle polynomials against their direct definition.
    from itertools import product
    for L in range(1,8):
        for monodromy in (0,1):
            cnt=[0]*(L+1)
            for x in product((0,1,2),repeat=L):
                good=True
                for i in range(L):
                    if not x[i] or not x[(i+1)%L]: continue
                    source=x[i]
                    if i==L-1 and monodromy: source=3-source
                    if source==x[(i+1)%L]: good=False; break
                if good: cnt[sum(v!=0 for v in x)]+=1
            assert tuple(cnt)==cycle(L,(L+monodromy)%2==0)
    worst=(Fraction(0),0,0)
    cases=0
    for n in range(42,168,2):
        N=n//2
        for c in range(2,N+1):
            if N%c or (N-N//c)%2: continue
            u=ub(n,c)
            assert u<1,(n,c,u)
            worst=max(worst,(u,n,c));cases+=1
    # n>=168: n in [8m,8m+6], (n-1)(7/9)^m <=(8m+5)(7/9)^m.
    # The RHS is decreasing for m>=21; base exact rational check.
    assert 173*7**21<9**21
    assert 181*7<173*9
    print('finite class cases',cases,'worst',worst,'decimal',float(worst[0]))
    print('all exact checks PASS')


if __name__=='__main__':
    verify()
