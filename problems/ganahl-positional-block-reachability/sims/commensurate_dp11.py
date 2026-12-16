from itertools import product
from collections import deque

def neighbors(W,K):
    s=len(W)
    for r,w in enumerate(W):
        for i in range(len(w)-1):
            c,d=divmod(w[i]+w[i+1],K)
            v=w[:i]+((d,) if d else ())+w[i+2:]
            if not c:
                x=list(W);x[r]=v;yield tuple(x)
            elif s==1:
                x=list(W);x[r]=v[:i+bool(d)]+(1,)+v[i+bool(d):];yield tuple(x)
            else:
                r2=(r+1)%s
                for j in range(len(W[r2])+1):
                    x=list(W);x[r]=v;x[r2]=W[r2][:j]+(1,)+W[r2][j:];yield tuple(x)

def descendants(W,K):
    seen={W};q=deque([W])
    while q:
        for x in neighbors(q.popleft(),K):
            if x not in seen:seen.add(x);q.append(x)
    return seen

def compositions(n,s):
    if s==1:yield (n,);return
    for i in range(n+1):
        for t in compositions(n-i,s-1):yield (i,)+t

def states(K,s,L):
    for l in range(1,L+1):
        for comp in compositions(l,s):
            for ds in product(range(1,K),repeat=l):
                cuts=[0]
                for c in comp:cuts.append(cuts[-1]+c)
                yield tuple(ds[cuts[i]:cuts[i+1]] for i in range(s))

def cost(w,z,K):
    if not z:return (-sum(w))%K
    p=[0]
    for a in w:p.append(p[-1]+a)
    INF=(len(z)+1)*K
    dp=[0]+[INF]*len(w)
    for b in z:
        dp=[min(dp[h]+(b-p[i]+p[h])%K for h in range(i+1)) for i in range(len(w)+1)]
    return dp[-1]

def test(W,Z,K):
    s=len(W)
    d=[sum(a)-sum(b) for a,b in zip(W,Z)]
    F=[]
    for r in range(s):
        q,rem=divmod(sum(K**(s-1-j)*d[(r-j)%s] for j in range(s)),K**s-1)
        if rem or q<0:return False
        F.append(q)
    return all(cost(W[r],Z[r],K)<=F[(r-1)%s] for r in range(s))

if __name__=='__main__':
    from time import monotonic
    T=monotonic();checks=0
    for K,s,L in [(3,2,6),(3,3,5),(3,4,4),(4,2,5),(4,3,4),(5,2,4),(7,2,3)]:
        S=list(states(K,s,L));count=0
        for W in S:
            R=descendants(W,K)
            # target length never increases; use invariant to narrow comparisons
            sig=lambda w:sum(K**r*sum(w[r]) for r in range(s))%(K**s-1)
            t=sig(W)
            for Z in S:
                if sum(map(len,Z))>sum(map(len,W)) or sig(Z)!=t:continue
                a=test(W,Z,K);b=Z in R
                assert a==b,(K,s,W,Z,a,b)
                count+=1
            assert all(test(W,Z,K) for Z in R)
        checks+=count
        print(K,s,L,len(S),count,'PASS',round(monotonic()-T,3),flush=True)
    print('total',checks)
