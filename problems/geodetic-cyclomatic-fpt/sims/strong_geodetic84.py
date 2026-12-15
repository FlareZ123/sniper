"""Strong geodetic core projection with multiplicities and bounded witnesses."""
from itertools import combinations,product
from random import Random
from math import inf
from collections import defaultdict,Counter
from geodetic_core84 import distances,core,threads


def all_shortest(n,E):
    D=distances(n,E);A=[[] for _ in range(n)]
    for i,(u,v,w) in enumerate(E):A[u].append((v,w,i));A[v].append((u,w,i))
    P={}
    for s,t in combinations(range(n),2):
        paths=[]
        def dfs(u,mask):
            if u==t:paths.append(mask);return
            for v,w,i in A[u]:
                if D[s][u]+w==D[s][v] and D[s][v]+D[v][t]==D[s][t]:
                    dfs(v,mask|1<<i)
        dfs(s,0);P[s,t]=tuple(paths)
    return P


def vertexmask(E,mask):
    V=0
    for i,(u,v,w) in enumerate(E):
        if mask>>i&1:V|=(1<<u)|(1<<v)
    return V


def cover_dp(n,E,P,S,vertex):
    full=(1<<(n if vertex else len(E)))-1
    initial=sum(1<<s for s in set(S)) if vertex else 0
    options=[]
    for s,t in combinations(S,2):
        if s==t:continue
        q=P[tuple(sorted((s,t)))];masks={vertexmask(E,p) for p in q} if vertex else set(q)
        if len(masks)==1:initial|=next(iter(masks))
        else:options.append(masks)
    states={initial}
    for q in options:
        if full in states:return True
        states={z|p for z in states for p in q}
    return full in states


def bounded_witness(n,E,T,roots,assignment,P):
    """assignment maps distinct actual mark pairs to positive core edge masks.
    roots maps their actual labels to projected core vertices."""
    representatives={v:s for s,v in roots.items()};W={}
    old=0
    for q in assignment.values():old|=q
    def add(pair,mask):
        assert pair[0]!=pair[1]
        if pair in W:assert W[pair]==mask
        s,t=map(roots.__getitem__,pair)
        assert s!=t and mask in P[tuple(sorted((s,t)))]
        W[pair]=mask
    for path,ids,xs in T:
        L=xs[-1];bins=defaultdict(list)
        for i,v in enumerate(path):
            if v in representatives:bins[min(3,(4*xs[i])//L)].append(i)
        blocks=[]
        for j in sorted(bins):
            a,b=bins[j][0],bins[j][-1];blocks.append((a,b))
            if a==b:continue
            p=tuple(sorted((representatives[path[a]],representatives[path[b]])))
            mask=sum(1<<i for i in ids[a:b]);s,t=roots[p[0]],roots[p[1]]
            assert P[tuple(sorted((s,t)))]==(mask,)
            if p in assignment:assert assignment[p]==mask
            add(p,mask)
        end=0
        for a,b in blocks+[(len(ids),len(ids))]:
            gap=sum(1<<i for i in ids[end:a]);end=b
            if old&gap:
                assert old&gap==gap
                p,mask=next((p,q) for p,q in assignment.items() if q&gap==gap)
                add(p,mask)
    new=0
    for q in W.values():new|=q
    assert old&new==old and len(W)<=9*len(T)
    return W


def test(n,E,rng,C):
    if inf in distances(n,E)[0]:return
    Z=core(n,E)
    if Z is None:return
    V,H,root,leaves=Z;m=len(V);B,T,loc=threads(m,H)
    P=all_shortest(n,E);Q=all_shortest(m,H);L=set(leaves)
    optional=[v for v in range(n) if v not in L]
    subsets=[set(v for i,v in enumerate(optional) if mask>>i&1)|L for mask in range(1<<len(optional))] if n<=6 else [L|{v for v in optional if rng.random()<rng.random()} for _ in range(25)]
    for S in subsets:
        R={s:root[s] for s in S};roots=list(R.values());distinct=set(roots)
        assignment={tuple(sorted((s,t))):rng.choice(Q[tuple(sorted((R[s],R[t])))]) for s,t in combinations(sorted(S),2) if R[s]!=R[t]}
        W=bounded_witness(m,H,T,R,assignment,Q)
        C['witness_compressions']+=1;C['max_witness_paths']=max(C['max_witness_paths'],len(W))
        for vertex in (True,False):
            expected=cover_dp(n,E,P,sorted(S),vertex)
            actual=len(distinct)>=2 and cover_dp(m,H,Q,roots,vertex)
            assert expected==actual,(n,E,S,vertex,expected,actual)
            C['projection_checks']+=1
            # Labels may share a projected root, but distinct pair IDs remain available.
            counts=Counter(roots);relabels=[v for v,q in counts.items() for _ in range(q)]
            assert cover_dp(m,H,Q,relabels,vertex)==cover_dp(m,H,Q,roots,vertex)
            C['multiplicity_checks']+=1
    C['graphs']+=1


if __name__=='__main__':
    rng=Random(840507);C=defaultdict(int)
    for n in range(3,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            test(n,[(*p,1) for i,p in enumerate(pairs) if mask>>i&1],rng,C)
    for _ in range(400):
        n=rng.randrange(3,9);pairs=list(combinations(range(n),2));rng.shuffle(pairs)
        E=[(*p,rng.randrange(1,6)) for p in pairs[:rng.randrange(n-1,min(len(pairs),n+4)+1)]]
        test(n,E,rng,C)
    # Long subdivided cycles exercise quarter bins with multiple interior marks.
    for _ in range(100):
        n=rng.randrange(8,28);E=[(i,(i+1)%n,rng.randrange(1,5)) for i in range(n)]
        P=all_shortest(n,E);B,T,loc=threads(n,E)
        for _ in range(20):
            S={i:i for i in range(n) if rng.random()<.7}
            assignment={p:rng.choice(P[p]) for p in combinations(sorted(S),2)}
            W=bounded_witness(n,E,T,S,assignment,P)
            C['witness_compressions']+=1;C['max_witness_paths']=max(C['max_witness_paths'],len(W))
    print(dict(C));print('PASS: strong geodetic multiplicities, projection and bounded distinct-pair witnesses')
