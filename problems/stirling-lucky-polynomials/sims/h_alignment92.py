"""Coarse exterior-anchor alignment and oriented standardized skeleton codec.
All ternary entry states.  Agent 92, issue #4168.  Stdlib only.
"""
from collections import defaultdict, Counter
from functools import lru_cache
from itertools import product
from math import comb, factorial
from random import Random
import argparse
from mask_bound92 import carries, histories, moves


def canonical_reduce(w, E, protected=(), keep_later=True, return_mask=False):
    """Relaxed exterior-pair elimination, not a legality test for parking.

    E is a fixed set of even-displacement exterior-only anchors; protected
    are mixed openings and inherited exterior singletons.  Remove E in
    increasing H=d+i.  Any adjacent unprotected odd mate of equal H may
    be used; all choices give the same reduced symbolic list.  Left-mate
    greedy keeps componentwise latest retained times, right-mate earliest.
    """
    E=set(E); protected=set(protected); H=[d+i for i,d in enumerate(w)]
    if E&protected or any(w[i]<=0 or w[i]%2 for i in E):return None
    I=list(range(len(w))); removed=set()
    for r in sorted(E,key=lambda i:(H[i],i)):
        k=I.index(r); cand=[]
        for l in (k-1,k+1):
            if 0<=l<len(I):
                j=I[l]
                if j not in protected and w[j]%2 and H[j]==H[r]:cand.append(l)
        if not cand:return None
        l=cand[0] if keep_later else cand[-1]
        removed|={r,I[l]}
        for j in sorted((k,l),reverse=True):I.pop(j)
    symbol=tuple((H[i],w[i]%2,i if w[i]%2==0 or i in protected else -1) for i in I)
    return (symbol,tuple(I),frozenset(removed)) if return_mask else symbol


def exterior_labels(c,w,mask,E,protected):
    n=len(c);e=carries(c)[n-1] if n else 0; rank=0; M={}
    for i,d in enumerate(w):
        if i in mask or i in protected:
            if i in E or i in protected:M[i]=n+e-1-rank-d
            rank+=1
    return M


def descriptors(c,h):
    n=len(c);times=defaultdict(list);e=carries(c)[n-1] if n else 0
    for i,(j,d,b) in enumerate(h):times[j].append(i)
    w=tuple(d for j,d,b in h)
    X={j for j,I in times.items() if c[j]==2 and all(h[i][2]>=n for i in I)}
    M={j for j,I in times.items() if c[j]==2 and h[I[0]][2]>=n and h[I[1]][2]<n}
    S={j for j,I in times.items() if c[j]==1 and h[I[0]][2]>=n}
    T=sorted(j for j,I in times.items() if c[j]==2 and all(h[i][2]<n for i in I))
    A=tuple(sorted(times[j][0] for j in M)); U=tuple(sorted(times[j][0] for j in S))
    E=tuple(i for i,(j,d,b) in enumerate(h) if j in X and d%2==0)
    protected=frozenset(A+U);em=frozenset(i for j in X for i in times[j]);I=tuple(i for i in range(len(h)) if i not in em)
    q={j:k for k,j in enumerate(T)};proj={i:k for k,i in enumerate(I)}
    symbol=tuple((w[i]+i,w[i]%2,i if w[i]%2==0 or i in protected else -1) for i in I)
    ranks=tuple(sum(jj<j for jj in T) for j in sorted(set(M)|{j for j,I0 in times.items() if c[j]==1}))
    sig=[]
    for pi in range(2):
        sig.append(tuple((proj[i],q[j],i==times[j][0]) for i,(j,d,b) in enumerate(h) if j in q and d%2==pi))
    labels={i:h[i][0] for i in E+tuple(protected)}
    for i in protected:
        r=sum(t<i for t in protected)+2*sum(t<i for t in E)
        assert labels[i]==n+e-1-r-w[i],(c,w,i,labels,r)
    return (A,U,E),symbol,I,em,ranks,tuple(sig),labels,T


def audit_history(c,h):
    w=tuple(d for j,d,b in h)
    G,symbol,I,em,ranks,sig,labels,T=descriptors(c,h);A,U,E=G;P=set(A+U)
    low=canonical_reduce(w,E,P,False,True);high=canonical_reduce(w,E,P,True,True)
    assert low is not None and high is not None,(c,w,G)
    assert low[0]==high[0]==symbol,(c,w,G,low,high,symbol)
    assert all(a<=b<=d for a,b,d in zip(low[1],I,high[1])),(c,w,G,low,I,high)
    assert all(max(a,b)<min(d,f) for a,b,d,f in zip(low[1],high[1],low[1][1:],high[1][1:])),(c,w,G,low,high)
    L=exterior_labels(c,w,low[2],E,P);H=exterior_labels(c,w,high[2],E,P)
    assert all(L[i]-H[i] in (0,1) for i in E),(c,w,G,L,H)
    assert all(H[i]<=labels[i]<=L[i] for i in E),(c,w,G,L,labels,H)
    # All actual values at protected anchors fixed.  Extremal relaxed mask
    # might use an invalid initial label, but count arithmetic still holds.
    assert all(L[i]==H[i]==labels[i] for i in P)
    return G,symbol,ranks,sig,labels,T


def falling(n,k):return factorial(n)//factorial(n-k) if 0<=k<=n else 0


def binom(n,k):return comb(n,k) if 0<=k<=n else 0


def orientation_tail(t,b):return sum(comb(t,i) for i in range(min(t,b)+1)) if b>=0 else 0


def scalar_full(n,k,x):
    """Full-state N_x bound with mixed opening and exterior even anchors.
    x parity = n.  Uses the cheaper recorded internal parity, orientation
    count bounded by positive-even nonroot budget. Exact integers.
    """
    if not 0<=x<=n or (n-x)%2:return 0
    T=(n-x)//2;h=n//2
    if k<T:return 0
    b=min(T,k-T)
    # A has x mixed openings, a even.  E has T exterior-only even anchors.
    # Given A,E, their labels and rank placement fixed; remaining internal
    # parity has T+min(a,x-a) slots.
    total=0
    for a in range(x+1):
        if a>k or x-a>n or k-a<T:continue
        P=k-a-T # positive even internal slots (including mixed closes)
        u0=x-a;u1=a;u=min(u0,u1)
        # For even parity use the exact weighted selection count of T slots.
        z=n-k
        ev=factorial(T)*sum(binom(z,T-j)*binom(P,j)*2**j for j in range(min(T,P)+1))
        od=falling(T+u1,T)*orientation_tail(T,min(T,P))
        cap=min(ev,od,falling(T+u,T)*orientation_tail(T,b))
        total+=binom(k,a)*binom(n,x-a)*binom(k-a,T)*cap
    return total


def central_bound(n,k,x=None):
    """Integer central-regime bound, before the exponential estimate.

    For k>=floor(n/2), upper bound the entire fiber (or its x-mixed
    class) by the coarser analytic sum. No floating-point arithmetic.
    """
    m=n//2; eps=n%2; delta=k-m
    if not 0<=delta<=n-m:raise ValueError("requires m <= k <= n")
    B=orientation_tail(m,delta)
    def term(s):
        return binom(2*n,2*s+eps)*binom(k,m-s)*(factorial(m)//factorial(s))*B*2**s
    if x is None:return sum(term(s) for s in range(m+1))
    if not 0<=x<=n or (x-eps)%2:return 0
    return term((x-eps)//2)


def audit_scalar(N):
    for n in range(1,N+1):
        for k in range(n//2,n+1):
            for x in range(n%2,n+1,2):
                assert scalar_full(n,k,x)<=central_bound(n,k,x),(n,k,x)


def audit(N,wide):
    counts=Counter();examples=[]
    for n in range(1,N+1):
        for c in product(range(3),repeat=n):
            if not any(c) or c[0]==0 or c[-1]==0:continue
            q=carries(c)
            if any(x==0 and (i==0 or q[i-1]==0) for i,x in enumerate(c)):continue
            sigtab=[{},{}]; groups={}; actual=defaultdict(Counter)
            for h in histories(c):
                w=tuple(d for j,d,b in h)
                G,S,R,sig,L,T=audit_history(c,h);key=(w,G)
                if key in groups:
                    S0,R0,L0,T0=groups[key]
                    assert (S,R)==(S0,R0),(c,w,G,R,R0)
                    assert all(abs(L[i]-L0[i])<=1 for i in G[2])
                    # Spatial ordered alignment: sorted internal-only labels.
                    spans=[(min(a,b),max(a,b)) for a,b in zip(T,T0)]
                    assert all(a[1]<b[0] for a,b in zip(spans,spans[1:])),(c,w,G,T,T0)
                    counts['coarse collisions checked']+=1
                else:groups[key]=(S,R,L,T)
                for pi in range(2):
                    K=(key,sig[pi]);assert K not in sigtab[pi],(c,w,G,pi,sig[pi],sigtab[pi].get(K),h)
                    sigtab[pi][K]=h
                counts['histories']+=1
                if all(x==2 for x in c):actual[w][len(G[0])]+=1
            for w,C in actual.items():
                k=n-w.count(0)
                for x,m in C.items():assert m<=scalar_full(n,k,x),(c,w,x,m,scalar_full(n,k,x))
            counts['coarse classes']+=len(groups);counts['states']+=1
        print('n',n,dict(counts),flush=True)
    rng=Random(9204169)
    for _ in range(wide):
        n=rng.randrange(2,61);c=tuple(rng.randrange(3) for _ in range(n));nc=c;h=[]
        while any(nc):
            j,d,b,nc=rng.choice(moves(nc));h.append((j,d,b))
        audit_history(c,h);counts['wide']+=1
    print('PASS',dict(counts),flush=True)


if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--n',type=int,default=6);p.add_argument('--wide',type=int,default=1000)
    a=p.parse_args();audit_scalar(40);audit(a.n,a.wide)
