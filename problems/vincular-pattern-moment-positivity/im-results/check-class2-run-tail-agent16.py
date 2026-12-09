from collections import Counter
from fractions import Fraction as F
from itertools import permutations, combinations
from math import comb

def runs(pi):
    out=[]
    start=0
    for i in range(1,len(pi)):
        if pi[i-1]<pi[i]:
            out.append(i-start); start=i
    if pi: out.append(len(pi)-start)
    return tuple(out)

def stat(pi):
    return sum(sum(pi[i]<pi[j+1] for i in range(j))
               for j in range(len(pi)-1) if pi[j]>pi[j+1])

def max_stat(ls):
    return sum(sum(ls[:i])*(l-1) for i,l in enumerate(ls))

def c_weight(ls):
    return sum(comb(l,2)+(len(ls)-1-i)*l for i,l in enumerate(ls))

def lu(p,l,t):
    low=F(0); up=F(0)
    for subset in combinations(range(1,p+l+1),l):
        g=[p+i+1-s for i,s in enumerate(subset)]
        val=t**sum(g[:-1]);up+=val
        if g[-1]==0:low+=val
    product=F(1)
    for i in range(1,l):product*= (1-t**(p+i))/(1-t**i)
    assert product==low
    if l>=2:
        full=F(1)
        for i in range(1,l):full/=1-t**i
        assert up<=full/(1-t**(l-1))
    else: assert up==p+1
    return low,up

def exact_ranks(q,N):
    v=[F(1)]; P=[F(1),F(1)]
    for n in range(2,N+1):
        pref=[F(0)]
        for x in v:pref.append(pref[-1]+x)
        v=[pref[k-1]+q**(k-1)*(pref[-1]-pref[k-1]) for k in range(1,n+1)]
        P.append(sum(v))
    return P

def check(N=8):
    hist={():Counter({0:1})}
    ps=[Counter({0:1})]
    for n in range(1,N+1):
        H=Counter()
        for pi in permutations(range(1,n+1)):
            ls=runs(pi);s=stat(pi);d=max_stat(ls)-s
            assert d>=0
            assert comb(n,2)-max_stat(ls)==c_weight(ls)
            if ls not in hist:hist[ls]=Counter()
            hist[ls][d]+=1;H[s]+=1
        ps.append(H)
    checks=0
    for t in (F(1,3),F(1,2),F(2,3),F(9,10)):
        def ev(h):return sum(c*t**d for d,c in h.items())
        LU={(p,l):lu(p,l,t) for l in range(1,N+1) for p in range(N+1-l)}
        for ls,H in hist.items():
            if not ls:continue
            p=sum(ls[:-1]);l=ls[-1]
            lo,hi=LU[p,l];r=ev(H);base=ev(hist[ls[:-1]])
            assert lo*base<=r<=hi*base
            checks+=1
        P=exact_ranks(1/t,N)
        for n in range(N+1):
            total=sum(t**c_weight(ls)*ev(H) for ls,H in hist.items() if sum(ls)==n)
            assert total==t**comb(n,2)*P[n]
            assert P[n]==sum(c*t**(-s) for s,c in ps[n].items())
    print('exact run extensions:',checks,'; exact rank and run identities:',4*(N+1))

def floating_ratios(q,N):
    # Optional numerical corroboration only, not a proof.
    import math
    import numpy as np
    z=math.log(q)
    a=np.array([0.0])
    logs=[None,0.0]
    for n in range(2,N+1):
        pref=np.r_[-np.inf,np.logaddexp.accumulate(a)]
        suff=np.r_[np.logaddexp.accumulate(a[::-1])[::-1],-np.inf]
        v=np.logaddexp(pref-(n-1)*z, suff-z*np.arange(n-1,-1,-1))
        b=np.logaddexp.reduce(v)
        a=v-b
        logs.append(b)
    return np.array([math.exp(z+logs[n+1]-logs[n]) for n in range(1,N)])

if __name__=='__main__':
    import sys
    check()
    if '--floating' in sys.argv:
        for q in (1.01,1.05,1.1,1.2,1.5,2,3,10,100):
            R=floating_ratios(q,3001)
            print(q,'min',R.min(),'argmin',1+R.argmin(),
                  'n=2900..2999',R[2899:2999].min(),R[2899:2999].max())
