"""Exact rank census for all trees having at most two branch vertices."""
from collections import Counter, defaultdict
from functools import lru_cache

@lru_cache(None)
def parts(n,lo=1):
    if n==0: return ((),)
    return tuple((a,)+p for a in range(lo,n+1) for p in parts(n-a,a))

def trees(n):
    yield (0,(n-1,),())  # path, special encoding
    for p in parts(n-1):
        if len(p)>=3: yield (0,p,())
    for h in range(1,n-4):
        S=n-h-1
        for i in range(2,S-1):
            for A in parts(i):
                if len(A)<2:continue
                for B in parts(S-i):
                    if len(B)>=2 and A<=B: yield(h,A,B)

def edges(T):
    h,A,B=T
    e=[(i,i+1) for i in range(h)]; n=h+1
    for v,L in [(0,A),(h,B)]:
        for a in L:
            parent=v
            for _ in range(a):e.append((parent,n));parent=n;n+=1
    return n,e

def forest(T,t):
    n,E=edges(T); adj=[[] for _ in range(n)]
    for a,b in E:adj[a].append(b);adj[b].append(a)
    def dp(v,parent):
        d={(1,(),0):1}
        for u in adj[v]:
            if u==parent:continue
            child=dp(u,v);e=Counter()
            for (r,P,j),a in d.items():
                for (s,Q,k),b in child.items():
                    if j+k<=t:
                        e[r,tuple(sorted(P+Q+(s,))),j+k]+=a*b
                    if j+k<t:
                        e[r+s,tuple(sorted(P+Q)),j+k+1]+=a*b
            d=e
        return d
    out=Counter()
    for (r,P,j),a in dp(0,-1).items():out[tuple(sorted(P+(r,)))]+=a
    from math import comb
    assert sum(out.values())==sum(comb(n-1,j) for j in range(t+1))
    return out

def check(n):
    t=0 if n<=3 else n//2+(n in (10,13))
    ts=list(trees(n));buckets=defaultdict(list);lower=defaultdict(list)
    for T in ts:
        P=forest(T,t)
        sig=tuple(sorted(P.items()))
        buckets[sig].append(T)
        lower[tuple((k,v) for k,v in sig if n-len(k)<t)].append(T)
    bad=[b for b in buckets.values() if len(b)>1]
    assert not bad,(n,bad[:10])
    assert t==0 or max(map(len,lower.values()))>1
    return len(ts),t,max(map(len,lower.values()))
if __name__=='__main__':
    import sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 17
    count=0
    for n in range(2,N+1):
        c,t,lo=check(n);count+=c;print(n,c,t,lo,flush=True)
    print('checked',count,flush=True)
