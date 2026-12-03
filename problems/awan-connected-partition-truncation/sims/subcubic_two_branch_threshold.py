"""Exact threshold diagnostic for subcubic trees with two branch vertices."""
from collections import Counter, defaultdict

def trees(n):
    for h in range(1,n-4):
        A=n-h-1
        for a in range(1,A):
            for b in range(a,A):
                for c in range(1,A):
                    d=A-a-b-c
                    if d>=c and (a,b)<=(c,d):
                        yield h,a,b,c,d

def forest(T):
    h,*arms=T
    edges=[]; n=h+1
    for k in range(h): edges.append((k,k+1))
    for i,a in enumerate(arms):
        parent=0 if i<2 else h
        for _ in range(a):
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

if __name__=='__main__':
    count=0
    for n in range(6,23):
        ts=list(trees(n)); t=0 if n==6 else n//2+(n in (10,13))
        buckets=defaultdict(list); lower=defaultdict(int)
        for T in ts:
            P=forest(T)
            sig=tuple(sorted((k,v) for k,v in P.items() if n-len(k)<=t))
            buckets[sig].append(T)
            if t:
                lower[tuple((k,v) for k,v in sig if n-len(k)<t)]+=1
        assert all(len(v)==1 for v in buckets.values())
        assert t==0 or max(lower.values())>1
        count+=len(ts)
        print(n,len(ts),t,max(lower.values(),default=1),flush=True)
    print('checked',count)
