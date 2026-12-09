"""Independent exact enumeration of canonical leaf completions and deletion profiles."""
from itertools import combinations
import random
import networkx as nx


def cert_min(g):
    n = len(g); vs = list(g); pos = {v:i for i,v in enumerate(vs)}
    adj = [sum(1 << pos[w] for w in g[v]) for v in vs]
    allv = (1 << n)-1
    for k in range(n+1):
        sols=[]
        for inds in combinations(range(n), k):
            x=sum(1<<i for i in inds); y=allv^x
            if all((adj[i]&y).bit_count()!=1 if x>>i&1 else adj[i]&x for i in range(n)):
                sols.append(frozenset(vs[i] for i in inds))
        if sols: return k, set(sols)
    raise AssertionError('no certificate')


def decorate(g):
    # Partition graph into core and private leaves, including K2 components.
    leaves={v for v in g if g.degree(v)==1 and (g.degree(next(iter(g[v])))!=1 or v>next(iter(g[v])))}
    core=set(g)-leaves
    return g.subgraph(core), {c:set(g[c])&leaves for c in core}


def decorated_min(core, leaves, alive):
    livecore=set(core)&alive; isolated=set().union(*(leaves[c]&alive for c in core if c not in alive))
    best=len(alive)+1; sols=set()
    cs=list(livecore)
    for mask in range(1<<len(cs)):
        x={c for i,c in enumerate(cs) if mask>>i&1}; selected=set(x)|isolated
        for c in cs:
            lc=leaves[c]&alive; outside=(set(core[c])&livecore)-x
            if c not in x:
                if lc or not (set(core[c])&x): break
            elif not lc:
                if len(outside)==1: break
            elif len(lc)==1 and not outside: selected|=lc
        else:
            k=len(selected)
            if k<best: best=k; sols=set()
            if k==best: sols.add(frozenset(selected))
    return best, sols


def profile_component(g):
    if len(g)<3: return len(g),{v:len(g)-1 for v in g}
    L={v for v in g if g.degree(v)==1}; S={next(iter(g[v])) for v in L}; W={s for s in S if len(set(g[s])&L)==1}
    R=set(g)-L-S; U={v for v in R if not set(g[v])&S}
    rs=list(R); F={s:set(g[s])&R for s in S}; P={s:{v for v in R if set(g[v])&S=={s}} for s in S}
    best=len(g)+1; profile={v:best for v in g}
    for mask in range(1<<len(rs)):
        x={v for i,v in enumerate(rs) if mask>>i&1}; p={s for s in W if F[s]<=x}; f=len(x)+len(p)
        miss={v for v in R-x if not set(g[v])&x}
        if miss&U: continue
        b0={v for v in x if not set(g[v])&(R-x)}
        b1={v for v in x if len(set(g[v])&(R-x))==1}
        if not b1:
            best=min(best,len(S)+f)
            for s in S:
                if not P[s]&miss: profile[s]=min(profile[s],len(S)-1+len(set(g[s])&L)+f-(s in p))
                ls=set(g[s])&L
                for l in ls:
                    if len(ls)>=2: profile[l]=min(profile[l],len(S)+f+(len(ls)==2 and F[s]<=x))
                    elif len(F[s]-x)!=1: profile[l]=min(profile[l],len(S)+f-(s in p))
        # Lift the deleted residual vertex into x, with defects permitted only at it.
        sole={next(iter(set(g[u])&x)) for u in U-x if len(set(g[u])&x)==1}
        for v in x-sole:
            if b1<={v}: profile[v]=min(profile[v],len(S)+f-1)
        # Weak leaf deletion, support omitted.
        for s in W:
            if P[s]&miss or not ((set(g[s])&S) or F[s]&x): continue
            if not b1<=F[s] or b0&F[s]: continue
            l=next(iter(set(g[s])&L)); q=len(set(g[s])&p)
            profile[l]=min(profile[l],len(S)-1+f-(s in p)-q)
    return best,profile


def profile(g):
    parts=[profile_component(g.subgraph(c)) for c in nx.connected_components(g)]
    total=sum(b for b,_ in parts)
    return total,{v:total-b+a for b,p in parts for v,a in p.items()}


def main():
    rng=random.Random(88); ngraph=ndel=nmulti=0
    for g in nx.graph_atlas_g():
        core,leaves=decorate(g); alive=set(g)
        direct=cert_min(g)
        assert direct==decorated_min(core,leaves,alive),(g.edges(),'normal')
        base,p=profile(g); assert base==direct[0]
        ngraph+=1
        for v in g:
            d=cert_min(g.subgraph(alive-{v}))
            assert p[v]==d[0],(g.edges(),v,p[v],d)
            assert d==decorated_min(core,leaves,alive-{v}),(g.edges(),v,'deletion')
            ndel+=1
        for _ in range(3):
            a={v for v in g if rng.randrange(2)}
            assert cert_min(g.subgraph(a))==decorated_min(core,leaves,a),(g.edges(),a,'multi')
            nmulti+=1
    for i in range(150):
        g=nx.gnp_random_graph(rng.randrange(1,13),rng.random(),seed=rng.randrange(2**32))
        core,leaves=decorate(g); base,p=profile(g); assert base==cert_min(g)[0]
        for v in g:
            a=set(g)-{v}; d=cert_min(g.subgraph(a))
            assert p[v]==d[0] and d==decorated_min(core,leaves,a)
            ndel+=1
        ngraph+=1
    print(f'PASS graphs={ngraph} single_deletions={ndel} multi_deletions={nmulti}; exact minimum-set bijection and numeric profiles')

if __name__=='__main__': main()
