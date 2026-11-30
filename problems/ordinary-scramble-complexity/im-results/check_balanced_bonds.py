"""Finite comparison of direct scramble search and bond-orientation criterion."""
from itertools import product
import networkx as nx

def verify(G):
    n=len(G); V=(1<<n)-1
    edges=[(1<<u,1<<v) for u,v in G.edges()]
    adj=[0]*n
    for a,b in edges:
        adj[a.bit_length()-1]|=b; adj[b.bit_length()-1]|=a
    def components(S):
        while S:
            C=S&-S; todo=C
            while todo:
                x=todo&-todo; todo^=x
                new=adj[x.bit_length()-1]&S&~C; C|=new; todo|=new
            yield C; S^=C
    es=[S for S in range(1,V+1) if next(components(S))==S]
    conn=set(es)
    cuts=[(S,V^S,sum(bool(S&a)!=bool(S&b) for a,b in edges)) for S in range(1,V) if not S&1]
    peak=0
    for k in range(1,n+1):
        cheap=[(A,B) for A,B,c in cuts if c<k]
        bonds=[(A,B) for A,B in cheap if A in conn and B in conn]
        Hs=[H for H in range(V+1) if H.bit_count()==k-1]
        # Independent search: choose one egg avoiding each H; enforce all
        # cheap cuts pairwise, without requiring that either shore be connected.
        # Any egg avoiding H can be enlarged to a component of G-H.
        choices=[tuple(components(V^H)) for H in Hs]
        eggs=sorted(set(E for opts in choices for E in opts))
        ids={E:i for i,E in enumerate(eggs)}
        allmask=(1<<len(eggs))-1
        cm=[allmask for _ in eggs]
        for A,B in cheap:
            left=sum(1<<i for i,E in enumerate(eggs) if E&A==E)
            right=sum(1<<i for i,E in enumerate(eggs) if E&B==E)
            for i,E in enumerate(eggs):
                if left>>i&1: cm[i]&=~right
                if right>>i&1: cm[i]&=~left
        options=[sum(1<<ids[E] for E in opts) for opts in choices]
        from functools import lru_cache
        @lru_cache(None)
        def search(allowed, remaining):
            if not remaining: return True
            target=min((i for i in range(len(options)) if remaining>>i&1),
                       key=lambda i:(options[i]&allowed).bit_count())
            cand=options[target]&allowed
            while cand:
                x=cand&-cand; cand^=x; i=x.bit_length()-1
                new=remaining
                for j,opts in enumerate(options):
                    if opts&x: new &= ~(1<<j)
                if search(allowed&cm[i],new): return True
            return False
        direct=search(allmask,(1<<len(options))-1)
        forced=[V^S for A,B in bonds for S in (A,B) if S.bit_count()<k]
        balanced=[(A,B) for A,B in bonds if min(A.bit_count(),B.bit_count())>=k]
        peak=max(peak,len(balanced))
        ch=[list(components(V^H)) for H in Hs]
        orient=any(all(any(all(E&R for R in forced+list(choice)) for E in comps) for comps in ch) for choice in product(*balanced))
        assert direct==orient,(G.edges(),k,direct,orient)
    return n,peak

if __name__=='__main__':
    counts={}; peak=0
    for G in nx.graph_atlas_g():
        if len(G)==0 or len(G)>7 or not nx.is_connected(G): continue
        n,p=verify(G); peak=max(peak,p); counts[n]=counts.get(n,0)+1
    print('connected unlabeled graphs by vertex count:',counts)
    print('total graphs:',sum(counts.values()))
    print('total threshold checks:',sum(n*g for n,g in counts.items()))
    print('maximum balanced cheap bonds:',peak)
    print('ALL ASSERTIONS PASSED')
