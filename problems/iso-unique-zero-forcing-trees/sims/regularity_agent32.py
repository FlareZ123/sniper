"""Literal regression: regularity iff trimmed interior and terminal-arm family."""
import networkx as nx
from diamond_reconfig_agent32 import minimum_sets,prescribed_cover
from itertools import product

def terminal_arms(g):
    br=[v for v in g if g.degree(v)>=3]
    if not br:return None
    if len(br)==1:
        v=br[0]; p=None
    else:
        v=p=None
        for w in br:
            core=[]
            for u in g[w]:
                prev=w;cur=u
                while g.degree(cur)==2:
                    prev,cur=cur,next(z for z in g[cur] if z!=prev)
                if g.degree(cur)>=3:core.append(u)
            if len(core)==1:v=w;p=core[0];break
        assert v is not None
    arms=[];remaining=set(g)-{v}
    for x in g[v]:
        if x==p:continue
        prev=v;cur=x;remaining.remove(cur)
        while g.degree(cur)==2:
            prev,cur=cur,next(z for z in g[cur] if z!=prev)
            remaining.remove(cur)
        assert g.degree(cur)==1
        arms.append((x,cur))
    return v,p,arms,g.subgraph(remaining).copy()

def terminal_family(g):
    info=terminal_arms(g)
    if info is None:return None
    v,p,arms,H=info
    if not H:
        core_sets=[frozenset()]; D=set(); Us=[]
    else:
        H2,B=minimum_sets(H)
        labels=list(H)
        core_sets=[frozenset(labels[i] for i in H2 if s>>i&1) for s in B]
        D=set()
        for S in core_sets:
            C=set(S)
            while True:
                force={next(iter(set(H[u])-C)) for u in C if u!=p and len(set(H[u])-C)==1}
                if not force:break
                C.update(force)
            if len(C)==len(H):D.add(S)
        Us=[S-{p} for S in core_sets if p in S]
    m=len(arms);out=set()
    for j in range(m):
        for a in product(*(set(arms[i]) for i in range(m) if i!=j)):
            L=any(t==arms[i][1] for i,t in zip((i for i in range(m) if i!=j),a))
            for S in core_sets if L else D:out.add(S|frozenset(a))
    for a in product(*(set(x) for x in arms)):
        if any(t==arms[i][1] for i,t in enumerate(a)):
            for U in Us:out.add(U|frozenset(a))
    return out

def check(limit=13):
    count=0;nsets=0;regular=0;decomp=0
    for n in range(1,limit+1):
        for g in ([nx.empty_graph(1)] if n==1 else nx.nonisomorphic_trees(n)):
            g,B=minimum_sets(g);nsets+=len(B);lookup=set(B)
            ds=set()
            for s in B:
                d=sum(s^(1<<i)^(1<<j) in lookup for i in range(n) if s>>i&1 for j in range(n) if not s>>j&1)
                ds.add(d)
            inter=prescribed_cover(g) is not None
            assert (len(ds)==1)==inter,(list(g.edges()),B,ds)
            regular+=inter
            fam=terminal_family(g)
            if fam is not None:
                oracle={frozenset(i for i in range(n) if s>>i&1) for s in B}
                assert fam==oracle,(list(g.edges()),fam-oracle,oracle-fam)
                decomp+=1
            count+=1
        print(n,count,nsets,regular,decomp,flush=True)
    print('PASS',count,'trees;',nsets,'minimum sets;',regular,'regular;',decomp,'exact terminal-arm family comparisons')
if __name__=='__main__':
    import sys
    check(int(sys.argv[1]) if len(sys.argv)>1 else 13)
