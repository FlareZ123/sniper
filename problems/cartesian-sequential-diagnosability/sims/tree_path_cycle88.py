"""Exact precise sequential PMC diagnosis for trees, paths and cycles.

Threshold tau is the smallest positive t admitting two or more
consistent fault sets of size at most t with empty intersection.
The desired degree is delta=tau-1. See tree-path-cycle-agent88.md.
"""
import random
from math import isqrt
from functools import lru_cache

# quotient weighted tree, exact min over constrained vertex covers
# messages computed for both directions

def threshold(adj,w):
    n=len(w)
    if n==1:return w[0]
    @lru_cache(None)
    def p(i,j):return max(0,w[i]-sum(p(k,i) for k in adj[i] if k!=j))
    def mu(i,j):return min(w[i],sum(p(k,i) for k in adj[i] if k!=j))+sum(mu(k,i) for k in adj[i] if k!=j)
    m=mu(0,-1)
    B=max(0,max(sum(p(j,i) for j in adj[i])-w[i] for i in range(n)))
    return m+B

def pathth(w):
    n=len(w)
    if n==1:return w[0]
    l=[0]*n;r=[0]*n
    for i in range(n-1):l[i+1]=max(0,w[i]-l[i])
    for i in range(n-1,0,-1):r[i-1]=max(0,w[i]-r[i])
    return sum(min(a,b) for a,b in zip(w,l))+max(0,max(a+b-c for a,b,c in zip(l,r,w)))

def comps(n):
    if n==0:yield ()
    for k in range(1,n+1):
        for w in comps(n-k):yield (k,)+w

def exact_tree(adj):
    n=len(adj)
    def fixed(B):
        def solve(v,parent):
            # entries (open size, child-message sum, guessed signed deficit)
            dp={(1,0,d):0 for d in range(-B,n+1)}
            for u in adj[v]:
                if u==parent:continue
                sub=solve(u,v)
                ns={}
                def put(k,x):
                    if x<ns.get(k,n+1):ns[k]=x
                by_d={}
                sa=set()
                for (s,a,d),cost in sub.items():
                    by_d.setdefault(d,[]).append((s,a,cost));sa.add((s,a))
                # Merge: common final deficit. Cut: enforce child deficit.
                for (s,a,d),cost in dp.items():
                    for ss,aa,cc in by_d.get(d,()):
                        put((s+ss,a+aa,d),cost+cc)
                    for ss,aa in sa:
                        p=max(0,ss-aa);q=max(0,d+p);dd=ss-aa-q
                        cc=sub.get((ss,aa,dd))
                        if cc is not None:put((s,a+p,d),cost+cc+min(ss,aa))
                dp=ns
            return dp
        dp=solve(0,-1)
        return min((c+min(s,a) for (s,a,d),c in dp.items() if s<n and d==s-a),default=n+1)
    return min([n]+[B+fixed(B) for B in range(n+1)])

def brute_tree(adj):
    n=len(adj); edges=[(u,v) for u,nb in enumerate(adj) for v in nb if u<v]
    best=n
    for mask in range(1,1<<len(edges)):
        par=list(range(n))
        def root(v):
            while par[v]!=v:v=par[v]
            return v
        for i,(u,v) in enumerate(edges):
            if not (mask>>i)&1:par[root(u)]=root(v)
        roots={r:i for i,r in enumerate(sorted(set(root(v) for v in range(n))))}
        w=[0]*len(roots);q=[[] for _ in w]
        for v in range(n):w[roots[root(v)]]+=1
        for u,v in edges:
            a,b=roots[root(u)],roots[root(v)]
            if a!=b:q[a].append(b);q[b].append(a)
        best=min(best,threshold(q,w))
    return best

def literal_syndrome(adj):
    # all directed syndromes, actual consistent fault-set predicate
    n=len(adj);arcs=[(u,v) for u,nb in enumerate(adj) for v in nb]
    best=n
    for sig in range(1<<len(arcs)):
        mins=[n+1]*n;distinct=0
        for F in range(1<<n):
            cost=F.bit_count()
            if cost>=best:continue
            if all((F>>u)&1 or ((F>>v)&1)==((sig>>i)&1) for i,(u,v) in enumerate(arcs)):
                distinct+=1
                for v in range(n):
                    if not (F>>v)&1:mins[v]=min(mins[v],cost)
        if distinct>=2:best=min(best,max(mins))
    return best

def cycleth(w):
    n=len(w)
    if n==1:return w[0]
    if n==2:return max(w)
    # exclude a fixed vertex i, its two neighbors forced. DP along rest
    def excl(i):
        a,b=float('inf'),w[(i+1)%n]
        for k in range(2,n):
            v=w[(i+k)%n]
            a,b=b,min(a,b)+v
        return b
    return max(excl(i) for i in range(n))


def cover_brute(adj,w):
    n=len(w)
    if n==1:return w[0]
    edges=[(u,v) for u,nb in enumerate(adj) for v in nb if u<v]
    best=[sum(w)+1]*n
    for mask in range(1<<n):
        if any(not ((mask>>u)&1 or (mask>>v)&1) for u,v in edges):continue
        cost=sum(w[v] for v in range(n) if (mask>>v)&1)
        for v in range(n):
            if not (mask>>v)&1:best[v]=min(best[v],cost)
    return max(best)

def path_graph(n):
    return [[u for u in (v-1,v+1) if 0<=u<n] for v in range(n)]

def cycle_graph(n):
    return [[(v-1)%n,(v+1)%n] for v in range(n)]

def ceil_sqrt(x):return isqrt(x-1)+1

def path_formula(n):return ceil_sqrt(8*n+32)-6

def cycle_formula(n):return max(2,ceil_sqrt(8*n)-4)

def test():
    r=random.Random(88);checks=0
    for n in range(1,12):
        for _ in range(30):
            adj=[[] for i in range(n)]
            for v in range(1,n):
                u=r.randrange(v);adj[v].append(u);adj[u].append(v)
            b=brute_tree(adj);d=exact_tree(adj);assert b==d,(adj,b,d)
            w=[r.randrange(1,10) for _ in range(n)]
            assert threshold(adj,w)==cover_brute(adj,w),(adj,w)
            if n<=5:assert literal_syndrome(adj)==d,(adj,d,literal_syndrome(adj))
            checks+=1
    print(checks,'tree DP/partition and independently enumerated weighted-cover checks')
    for n in range(1,20):
        b=min(pathth(w) for w in comps(n))
        assert b==path_formula(n),(n,b,path_formula(n))
        if n<=5:assert b==literal_syndrome(path_graph(n))
    print('524287 path compositions, literal n<=5')
    for n in range(3,19):
        b=min(cycleth(w) for w in comps(n) if w==min(w[i:]+w[:i] for i in range(len(w))))
        assert b==cycle_formula(n),(n,b,cycle_formula(n))
        if n<=5:assert b==literal_syndrome(cycle_graph(n))
    print('cycles n=3..18, all cyclic compositions modulo rotation, literal n<=5')
    for n in range(3,12):
        for _ in range(30):
            w=[r.randrange(1,10) for _ in range(n)]
            assert cycleth(w)==cover_brute(cycle_graph(n),w),(w,cycleth(w))
    print('270 independent weighted-cycle cover checks')

if __name__=='__main__':test()
