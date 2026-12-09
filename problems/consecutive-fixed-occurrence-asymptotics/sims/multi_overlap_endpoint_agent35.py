#!/usr/bin/env python3
"""Exact marked-cluster replay for the four length-4 minimal-shift-two classes.
No asymptotic premise is computational. Python 3 standard library only.
Default: exhaustive permutations through n=9 and exact finite identities.
Use --asymptotic for short ratios, --frontier for larger 2413 ratios.
"""
from functools import lru_cache
from itertools import permutations
from math import comb, factorial, sqrt, pi, log, exp
import argparse
import time
V = ('1324', '1423', '2143', '2413')
def C(n, k):
    return comb(n, k) if 0 <= k <= n else 0
def cat(k):
    return comb(2*k, k)//(k+1)
@lru_cache(None)
def run_joint(v,k):
    """(rank of first vertex, rank of last vertex, number of extensions), 0 based."""
    assert k >= 1
    if v == '1324': return ((0,2*k+1,cat(k)),)
    if v == '1423': return ((0,k+1,1),)
    if v == '2143': return ((1,2*k,1),)
    assert v == '2413'
    # Primitive Dyck path. Initial A-run a, terminal B-run b.
    out = [(k,k+1,1)]  # all As then all Bs
    for a in range(2,k+1):
        for b in range(2,k+1):
            N = 2*k-a-b
            mult = C(N,k-a)-C(N,k-1)
            if mult:
                assert mult > 0
                out.append((2*k+1-b,a,mult))
    assert sum(w for _,_,w in out) == cat(k)
    return tuple(out)
@lru_cache(None)
def run_start(v,k):
    out = [0]*(2*k+2)
    for c,d,w in run_joint(v,k): out[c] += w
    return tuple((a,w) for a,w in enumerate(out) if w)
@lru_cache(None)
def cluster_end(v,L,k):
    """Distribution of last vertex rank, aggregating all L-run compositions.
    The prefix poset and the next run intersect in one vertex. For each pair
    of linear extensions, count lower and upper shuffles separately, fixing
    the number of prefix vertices before the new end.
    """
    n = 2*k+L+1
    out = [0]*n
    if k < L or L < 1: return ()
    if L == 1:
        for c,d,w in run_joint(v,k): out[d] += w
        return tuple((a,w) for a,w in enumerate(out) if w)
    for k2 in range(1,k-L+2):
        k1 = k-k2
        n1,n2 = 2*k1+L, 2*k2+2
        for a,w1 in cluster_end(v,L-1,k1):
            b = n1-1-a
            for c,d,w2 in run_joint(v,k2):
                mult = w1*w2
                if d < c:
                    mult *= comb(b+n2-c-1,b)
                    for p in range(a+1):
                        out[d+p] += mult*comb(d+p,p)*comb(a-p+c-d-1,a-p)
                else:
                    assert d>c
                    mult *= comb(a+c,a)
                    for p in range(b+1):
                        out[a+d+p] += mult*comb(p+d-c-1,p)*comb(b-p+n2-d-1,b-p)
    return tuple((a,w) for a,w in enumerate(out) if w)
@lru_cache(None)
def cluster(v,L,k):
    if L < 1 or k < L: return 0
    if L==1: return cat(k) if v in ('1324','2413') else 1
    if v == '1324':
        z = L*comb(2*k,k-L)
        assert z%k==0
        return z//k
    if v == '1423' and L==2:
        return sum(comb(2*k-i+1,i) for i in range(1,k))
    if v == '2143' and L==2:
        return (k-1)*(2*k*k+8*k+3)//3
    out=0
    for k2 in range(1,k-L+2):
        k1 = k-k2
        n1,n2 = 2*k1+L,2*k2+2
        for a,w1 in cluster_end(v,L-1,k1):
            b = n1-1-a
            for c,w2 in run_start(v,k2):
                out += w1*w2*comb(a+c,a)*comb(b+n2-c-1,b)
    return out
@lru_cache(None)
def marked(v,n,r):
    if n < 0 or r < 0: return 0
    if r==0: return factorial(n)
    m=n-2*r
    if m<2: return 0
    out=n*marked(v,n-1,r)
    for L in range(1,m):
        for k in range(L,r+1):
            N=2*k+L+1
            if N<=n:
                rem=marked(v,n-N,r-k)
                if rem: out+=comb(n,N)*cluster(v,L,k)*rem
    return out
def actual(v,n,r):
    return sum((-1)**(s-r)*comb(s,r)*marked(v,n,s)
               for s in range(r,max(r,(n-2)//2)+1))
def patt(a):
    return ''.join(str(1+sum(y<x for y in a)) for x in a)
def brute(n):
    ans={v:[0]*(n+1) for v in V}
    for p in permutations(range(n)):
        counts={v:0 for v in V}
        for i in range(n-3):
            v=patt(p[i:i+4])
            if v in counts: counts[v]+=1
        for v,r in counts.items(): ans[v][r]+=1
    return ans
def fib(n):
    a,b=0,1
    for _ in range(n): a,b=b,a+b
    return a
def endpoint3(v,r):
    n=2*r+3
    if v=='1324': return 2*n*cat(r)+2*C(2*r,r-2)//r
    if v=='1423': return fib(2*r+2)+3*r+4
    if v=='2143': return 2*n+(r-1)*(2*r*r+8*r+3)//3
    return None
def log_equiv(v,r,m):
    q,e=divmod(m,2)
    if v=='1324':
        logA=log(comb(q+e,e))+(m+1-3*q)*log(2)-q/2*log(pi)+7*q/2*log(q)
        return logA+2*r*log(2*q)+(e-1.5*q)*log(r)
    if v=='2143':
        if e==0: return (1-q)*log(2)+2*q*log(q)+2*r*log(q)
        return (2-q)*log(2)-log(3)+(2*q-1)*log(q)+2*r*log(q)+3*log(r)
    if v=='1423':
        T=[0.0]
        for _ in range(3): T.append((T[-1]+sqrt(T[-1]**2+4))/2)
        a,b=divmod(m,3)
        Ls=([2]*a if b==0 else [2]*(a-1)+[3] if b==1 else [2]*a+[1])
        mult=1 if b==0 else a if b==1 else a+1
        base=sum(T[L] for L in Ls)
        logA=log(2*mult)+m*log(base)
        for L in Ls:
            logA-=log(T[L])+sum(.5*log(T[j]**2+4) for j in range(L))
        return logA+2*r*log(base)
    assert v=='2413'
    if e==0:
        return m*log(m)-log(4)-.5*log(pi)+2*r*log(m)-1.5*log(r)
    return (m*log(2)+q*log(q)+(q-1)*log(q+1)-.5*log(pi)
            +2*log((q+1)/(2*q+1))+r*log(4*q*(q+1))-.5*log(r))
def ratio(v,r,m):
    t=time.monotonic()
    g=actual(v,2*r+m,r)
    print(v,'m',m,'r',r,'ratio',format(exp(log(g)-log_equiv(v,r,m)),'.8f'),
          'seconds',format(time.monotonic()-t,'.3f'),flush=True)
def main():
    ap=argparse.ArgumentParser()
    ap.add_argument('--brute',type=int,default=9)
    ap.add_argument('--rmax',type=int,default=28)
    ap.add_argument('--mmax',type=int,default=5)
    ap.add_argument('--asymptotic',action='store_true')
    ap.add_argument('--frontier',action='store_true')
    args=ap.parse_args()
    checks=0
    for n in range(args.brute+1):
        a=brute(n)
        for v in V:
            for r,w in enumerate(a[v]):
                assert actual(v,n,r)==w,(v,n,r,actual(v,n,r),w)
                checks+=1
    print('direct brute count checks',checks,'PASS',flush=True)
    checks=0
    for v in V:
        for k in range(1,10):
            assert sum(w for _,w in cluster_end(v,1,k))==cluster(v,1,k)
            checks+=1
            for L in range(2,min(k,4)+1):
                assert sum(w for _,w in cluster_end(v,L,k))==cluster(v,L,k),(v,L,k)
                checks+=1
    print('independent endpoint-distribution / cluster-total checks',checks,'PASS',flush=True)
    checks=0
    for v in V[:3]:
        for r in range(1,51):
            assert actual(v,2*r+3,r)==endpoint3(v,r),(v,r)
            checks+=1
    print('closed maximum-density one-spare-position formula checks',checks,'PASS',flush=True)
    if args.asymptotic:
        for m in range(2,args.mmax+1):
            for r in sorted(set([5,10,20,args.rmax])):
                if r>args.rmax: continue
                for v in V:
                    if v=='2413' and m>=5 and r>12: continue
                    ratio(v,r,m)
    if args.frontier:
        for m,rs in [(3,[50,100,200]),(4,[40,55])]:
            for r in rs: ratio('2413',r,m)
if __name__=='__main__': main()
