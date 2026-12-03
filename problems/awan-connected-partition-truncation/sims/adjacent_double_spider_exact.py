"""Exact adjacent-centre double-spider diagnostics (standard-library Python)."""
from collections import Counter, defaultdict
from itertools import combinations

def trees(n):
    S = n+2
    for a in range(2,S):
        for b in range(a,S):
            for c in range(2,S):
                d=S-a-b-c
                if d>=c and (a,b)<=(c,d):
                    yield (a,b,c,d)

def prediction(T,U):
    d=Counter(T); d.subtract(U)
    ds={k:v for k,v in d.items() if v}
    p=Counter([T[0]+T[1],T[2]+T[3]])
    p.subtract([U[0]+U[1],U[2]+U[3]])
    dp={k:v for k,v in p.items() if v}
    m=min(ds,default=10**9); q=min(dp,default=10**9)
    if q!=m+1: return min(q,m+1)
    a=ds[m]; b=dp[q]
    if a!=b: return q
    return q+1 if dp.get(q+1,0)-ds.get(m+1,0)-2*a else q+2

def profile(T):
    edges=[(0,1)]; n=2
    for i,a in enumerate(T):
        parent=i//2
        for k in range(a-1):
            edges.append((parent,n)); parent=n; n+=1
    adj=[[] for _ in range(n)]
    for a,b in edges:
        adj[a].append(b); adj[b].append(a)
    def dp(v,parent):
        d={(1,()):1}
        for u in adj[v]:
            if u==parent: continue
            child=dp(u,v); e=Counter()
            for (r,P),a in d.items():
                for (s,Q),b in child.items():
                    e[r+s,tuple(sorted(P+Q))]+=a*b
                    e[r,tuple(sorted(P+Q+(s,)))]+=a*b
            d=e
        return d
    out=Counter()
    for (r,P),a in dp(0,-1).items():
        out[tuple(sorted(P+(r,)))]+=a
    assert sum(out.values())==2**(n-1)
    return out

def subtree(T):
    # Normalized numerator; fixed-order additive constant is omitted.
    E={0:1}
    for a in T:
        Z=Counter(E)
        for i,k in E.items(): Z[i+a]-=k
        E={i:k for i,k in Z.items() if k}
    H=Counter({i+1:v for i,v in E.items()})
    for u in (T[0]+T[1],T[2]+T[3]):
        H[u]+=1; H[u+1]-=2; H[u+2]+=1
    return tuple(sorted((i,v) for i,v in H.items() if v))

def canon(a,b,c,d):
    return sum(sorted([tuple(sorted((a,b))),tuple(sorted((c,d)))]),())

def expected_collisions(n):
    if (n-4)%3: return set()
    s=(n-4)//3
    return {frozenset([canon(a+1,s-a+1,s+1,s+3),
                       canon(a+1,s+2,s-a+1,s+2)]) for a in range(1,s)}

if __name__=='__main__':
    count=0
    for n in range(6,21):
        ts=list(trees(n)); ps={T:profile(T) for T in ts}; mx=0
        for T,U in combinations(ts,2):
            P,Q=ps[T],ps[U]
            rank=min(n-len(k) for k in P.keys()|Q.keys() if P[k]!=Q[k])
            pr=prediction(T,U)
            assert rank==pr,(n,T,U,rank,pr)
            mx=max(mx,rank); count+=1
        expected=0 if n<8 else n//2+(n in (10,13))
        assert mx==expected,(n,mx,expected)
        print(n,len(ts),mx,flush=True)
    print('full-rank pair checks',count)
    count=0; coll=0
    for n in range(6,61):
        buckets=defaultdict(list)
        for T in trees(n):
            buckets[subtree(T)].append(T); count+=1
        got={frozenset([T,U]) for v in buckets.values() for T,U in combinations(v,2)}
        assert got==expected_collisions(n),(n,got,expected_collisions(n))
        coll+=len(got)
    print('subtree-profile classification checks',count,'collision pairs',coll)
