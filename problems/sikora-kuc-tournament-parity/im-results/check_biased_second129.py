"""Exact rational diagnostics for biased and rectangular cut-rank moments."""
from fractions import Fraction as F
from itertools import product, combinations
from math import comb, prod
from random import Random
from check_inverse_rank129 import df, matchings, cutrank, pair_matrix, tournament


def rank_moment(D,q,p):
    n=len(D)
    return sum((p**S.bit_count()*(1-p)**(n-S.bit_count())*F(1,2**(q*cutrank(D,S))) for S in range(1<<n)), F(0))


def mark_moment(D,q,p):
    n=len(D); d=1<<q
    return sum(((1-2*p)**sum(sum((u[i]&u[j]).bit_count()%2 for j in range(n) if D[i]>>j&1)%2 for i in range(n)) for u in product(range(d),repeat=n)),F(0))/d**n


def fall(n,k):
    return prod(range(n-k+1,n+1)) if n>=k else 0


def odd_factor(h,k,p):
    return sum((comb(h,l)*(2*p)**l*(1-2*p)**(h-l)*F(2**l*fall(k,l)*fall(2*h-k,l),fall(2*h,2*l)) for l in range(h+1)),F(0))


def odd_direct(h,k,p):
    return sum(((1-2*p)**sum((a<k)==(b<k) for a,b in P) for P in matchings(tuple(range(2*h)))),F(0))/df(2*h-1)


def R(n):
    return F(4**n,comb(2*n,n))


def gaussian(q,mmax,p):
    """Closed walks, Gaussian even powers, two weighted operator families."""
    from collections import defaultdict
    d=1<<q
    dp={(0,)*(2*d):1}
    for k in range(1,2*mmax+1):
        nxt=defaultdict(int)
        for e,w in dp.items():
            s=0
            for u in range(d):
                if e[u]&1:s^=u
                nex=e[:u]+(e[u]+1,)+e[u+1:]
                nxt[nex]+=w
            j=d+s
            nex=e[:j]+(e[j]+1,)+e[j+1:]
            nxt[nex]+=w
        dp=nxt
        if k%2==0:
            total=F(0)
            for e,w in dp.items():
                if any(v&1 for v in e):continue
                a=sum(e[:d])//2;b=sum(e[d:])//2
                total+=w*prod(df(v-1) for v in e)*p**a*((1-p)*d)**b
            m=k//2
            yield m,total/(df(2*m-1)*d**m)


def check():
    rng=Random(129123); ps=[F(0),F(1,8),F(1,4),F(3,8),F(1,2)]
    counts=[0]*4
    for n in range(1,6):
        for _ in range(5):
            D=[0]*n
            for i,j in combinations(range(n),2):
                if rng.randrange(2):D[i]|=1<<j;D[j]|=1<<i
            for q in (1,2,3) if n<=3 else (1,2):
                for p in ps:
                    assert rank_moment(D,q,p)==mark_moment(D,q,p)
                    counts[0]+=1
    for h in range(0,13):
        for k in range(2*h+1):
            for p in ps:
                x=odd_factor(h,k,p); y=odd_factor(h,h,p)
                assert x<=y<=R(h)*(1-p)**h
                assert R(h)**2>=2*h+1 and R(h)**2<=4*h+1
                if p<F(1,2):assert y*y<=F(2)*(1-p)/(1-2*p)*(1-p)**(2*h)
                if h<=4: assert x==odd_direct(h,k,p)
                counts[1]+=1
    for m in range(1,6):
        for _ in range(6):
            A=tournament(2*m,rng)
            Ds=[pair_matrix(A,P) for P in matchings(tuple(range(2*m)))]
            for p in ps:
                x=sum((rank_moment(D,2,p) for D in Ds),F(0))/len(Ds)
                B=1-3*p/4;C=2*m+1 if p==F(1,2) else min(2*m+1,2*(1-p)/(1-2*p))
                assert B**m<=x<=C/(1-p/(2*(1-p)))*B**m
                counts[2]+=1
    for q,lim in ((1,4),(2,4),(3,3)):
        for p in [F(1,8),F(1,4),F(1,2)]:
            for m,x in gaussian(q,lim,p):
                A=[[int(i<j) for j in range(2*m)] for i in range(2*m)]
                y=sum((rank_moment(pair_matrix(A,P),q,p) for P in matchings(tuple(range(2*m)))),F(0))/df(2*m-1)
                assert x==y,(q,m,p,x,y)
                counts[3]+=1
    print('PASS biased rank/mark=%d odd matching=%d pooled bounds=%d biased Gaussian=%d'%tuple(counts))

if __name__=='__main__':check()
