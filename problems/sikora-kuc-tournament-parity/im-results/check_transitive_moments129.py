"""Exact Gaussian/Wick check of inverse rank moments for transitive tournaments."""
from collections import defaultdict
from fractions import Fraction
from math import prod
from itertools import product
import sys


def df(k):
    z = 1
    for a in range(k, 0, -2):
        z *= a
    return z


def matchings(v):
    if not v:
        yield ()
    else:
        for j in range(1,len(v)):
            for rem in matchings(v[1:j]+v[j+1:]):
                yield ((v[0],v[j]),)+rem


def gf_rank(rows):
    base = {}
    for x in rows:
        while x:
            p = x.bit_length()-1
            if p in base:
                x ^= base[p]
            else:
                base[p]=x
                break
    return len(base)


def direct(m,q):
    num = 0
    for P in matchings(tuple(range(2*m))):
        D = [sum(((sum(x<y for x in a for y in b)&1) << j) for j,b in enumerate(P) if i!=j) for i,a in enumerate(P)]
        for S in range(1<<m):
            r=gf_rank([D[i]&(~S) for i in range(m) if S>>i&1])
            num+=1<<(q*(m-r))
    return Fraction(num,df(2*m-1)*(1<<(m*(q+1))))


def gaussian_series(q, mmax):
    """H = sum g_u X_u + sqrt(d) diag(h_a), independent standard Gaussians.
    Count closed walks in H^k by monomial exponents; even Gaussian moments
    absorb sqrt(d) exactly. State is determined by shift exponent parities.
    """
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
            total=sum(w * prod(df(v-1) for v in e) * d**(sum(e[d:])//2) for e,w in dp.items() if not any(v&1 for v in e))
            m=k//2
            yield m,Fraction(total,df(2*m-1)*(2*d)**m)


def main():
    checks=0
    for q,lim in [(1,5),(2,5),(3,3)]:
        for m,v in gaussian_series(q,lim):
            w=direct(m,q)
            assert v==w,(q,m,v,w)
            checks+=1
    print('PASS exact direct matching / Gaussian polynomial identities:',checks)
    if '--extended' in sys.argv:
        for m,v in gaussian_series(2,10):
            print('q=2 m=%d normalized ratio=%s' % (m, float(v/Fraction(5,8)**m)),flush=True)


if __name__=='__main__':
    main()
