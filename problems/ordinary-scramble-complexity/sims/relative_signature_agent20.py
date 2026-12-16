#!/usr/bin/env python3
"""Finite diagnostics for the relative implicit-2SAT theorem. Stdlib only."""
from itertools import combinations, product
from random import Random
from math import comb

rng = Random(20261204)

def reach(rows):
    n = len(rows)
    rows = [r | (1 << i) for i, r in enumerate(rows)]
    depth = 0
    while True:
        nxt = []
        for r in rows:
            u = r
            while u:
                x = u & -u; u ^= x
                r |= rows[x.bit_length()-1]
            nxt.append(r)
        if nxt == rows:
            return rows, depth
        rows = nxt; depth += 1

def majority(x,y,z): return (x&y)|(x&z)|(y&z)

def abstract_checks():
    ext_checks = triple_checks = overwrite_checks = projection_checks = unsat = 0
    for trial in range(500):
        n = rng.randrange(1,5); L = 2*n; rows = [0]*L
        for _ in range(rng.randrange(0, 3*n+1)):
            u,v = rng.randrange(L),rng.randrange(L)
            rows[u] |= 1<<v; rows[v^1] |= 1<<(u^1)
        assignments = [sum(1<<(2*i+((a>>i)&1)) for i in range(n)) for a in range(1<<n)]
        A = [a for a in assignments if all(not (a>>i&1) or rows[i]&~a == 0 for i in range(L))]
        R,depth = reach(rows)
        assert bool(A) == all(not (R[i]>>(i^1)&1 and R[i^1]>>i&1) for i in range(L))
        if not A: unsat += 1; continue
        def closure(t):
            c=0
            for i in range(L):
                if t>>i&1:c|=R[i]
            return c
        def possible(t):
            return all(not (t>>i&1 and t>>j&1 and R[i]>>(j^1)&1) for i in range(L) for j in range(L))
        for t in range(1<<L):
            assert possible(t)==any(a&t==t for a in A);ext_checks+=1
        semantic=[sum(1<<j for j in range(L) if R[i]>>j&1 or R[i]>>(i^1)&1 or R[j^1]>>j&1) for i in range(L)]
        for i,j in product(range(L),repeat=2):
            assert bool(semantic[i]>>j&1)==all(not(a>>i&1) or a>>j&1 for a in A)
        assert reach(semantic)[1]==0
        terms=[]
        for _ in range(rng.randrange(1,9)):
            t=sum((0 if v==2 else 1<<(2*i+v)) for i,v in enumerate(rng.choices(range(3),k=n)))
            if t not in terms and possible(t):terms.append(t)
        supports={t:[a for a in A if a&t==t] for t in terms}
        for t in terms:
            c=closure(t)
            for y in A:
                x=y
                for i in range(L):
                    if c>>i&1:x=(x&~(1<<(i^1)))|(1<<i)
                assert x in supports[t]
                assert all((a^y)&(x^y)==(x^y) for a in supports[t]);overwrite_checks+=1
        union=set(a for t in terms for a in supports[t]);bad=False
        for t,u,v in combinations(terms,3):
            M=majority(closure(t),closure(u),closure(v))
            expected={a for a in A if a&M==M}
            actual={majority(x,y,z) for x,y,z in product(supports[t],supports[u],supports[v])}
            assert actual==expected;triple_checks+=1
            if expected-union:
                bad=True
                # The same triple survives arbitrary removal of other terms.
                assert expected-set(supports[t]+supports[u]+supports[v])
        closed=all(majority(x,y,z) in union for x,y,z in product(union,repeat=3))
        assert closed==not_bool(bad)
        projections={(i,j) for i,j in product(range(L),repeat=2) if any(a>>i&1 and a>>j&1 for a in union)}
        reconstructed={a for a in A if all((i,j) in projections for i,j in product(range(L),repeat=2) if a>>i&1 and a>>j&1)}
        assert (reconstructed==union)==closed;projection_checks+=1
    print('abstract',ext_checks,'extension tests;',overwrite_checks,'overwrites;',triple_checks,'triple images;',projection_checks,'projection tests;',unsat,'unsatisfiable ambients')

def not_bool(x):return not x

def graph_components(adj,H):
    unseen=((1<<len(adj))-1)^H
    while unseen:
        q=unseen&-unseen;unseen^=q;C=0
        while q:
            x=q&-q;q^=x;C|=x
            z=adj[x.bit_length()-1]&unseen;unseen^=z;q|=z
        yield C

def family(d,m,L):
    r=3*d; bags=[];edges=[];adj=[];qedges=[];modules=[]
    def bag(size,clique=False):
        vs=list(range(len(adj),len(adj)+size));adj.extend([0]*size)
        for i,j in (combinations(vs,2) if clique else ((vs[0],x) for x in vs[1:])):edge(i,j,r)
        bags.append(vs);return len(bags)-1
    def edge(i,j,w):
        edges.append((i,j,w));adj[i]|=1<<j;adj[j]|=1<<i
    def seam(i,j,links):
        qedges.append((i,j,sum(w for x,y,w in links)))
        for x,y,w in links:edge(bags[i][x],bags[j][y],w)
    for i in range(5):bag(2*d,True)
    for i in range(5):seam(i,(i+1)%5,[(d+j,j,1) for j in range(d)])
    for _ in range(m):
        a=bag(4);seam(0,a,[(0,0,2*d)])
        branches=[];centers=[bags[a][0]]
        for j in range(3):
            b=bag(2*d);c=bag(2*d);branches.append((b,c));centers.append(bags[b][0])
            ports=[k+1 for k,p in enumerate([(0,1),(0,2),(1,2)]) if j in p]
            seam(a,b,[(p,k+1,d) for k,p in enumerate(ports)])
            seam(b,c,[(0,0,2*d)])
        modules.append((a,branches,centers))
    for _ in range(L):
        z=bag(1);seam(0,z,[(0,0,1)])
    bm=[sum(1<<i for i in b) for b in bags];full=(1<<len(adj))-1;Q=(1<<len(bags))-1;K=(1<<(10*d))-1
    # The compressed cheap-catalogue description, checked by direct quotient enumeration for small cases.
    baseq=len(bags)-L;base=(1<<baseq)-1
    module_masks=[sum(1<<i for i in [a]+[x for p in br for x in p]) for a,br,_ in modules]
    pendant=[p for p in module_masks]
    for a,br,_ in modules:
        for b,c in br:pendant.extend([(1<<b)|(1<<c),1<<c])
    splits={0:0,base:0}
    for i in range(5):
        for length in range(1,5):
            S=sum(1<<((i+j)%5) for j in range(length))
            if S&1:S|=base^31
            splits[S]=2*d
    for S in pendant:splits[S]=splits[base^S]=2*d
    qcuts=set()
    for S,cost in splits.items():
        original=S|((Q^base) if S&1 else 0)
        for k in range(min(L,r-1-cost)+1):
            for xs in combinations(range(baseq,len(bags)),k):qcuts.add(original^sum(1<<x for x in xs))
    if len(bags)<=15:
        brute={S for S in range(Q+1) if sum(w for u,v,w in qedges if ((S>>u)^(S>>v))&1)<r}
        assert qcuts==brute
    cuts={sum(bm[i] for i in range(len(bags)) if S>>i&1) for S in qcuts}
    F={S for S in cuts if S.bit_count()<r};free=cuts-F-{full^S for S in F}
    assert len(cuts)>=2*sum(comb(L,j) for j in range(min(L,r-1)+1))
    assert all(S&K in (0,K) or (S&K).bit_count()%(2*d)==0 for S in cuts)
    # Actual planted deletion domains, including all leaf-cut variants.
    seen=set()
    for (a,br,centers),mq in zip(modules,module_masks):
        H=sum(1<<i for i in centers);cs=list(graph_components(adj,H))
        terms={C:frozenset(S for S in free if C&S==C) for C in cs if not any(C&S==C for S in F)}
        minimal=set(t for t in terms.values() if not any(u<t for u in terms.values()))
        triple=[terms[next(C for C in cs if C>>bags[a][j]&1)] for j in (1,2,3)]
        assert len(set(triple))==3 and all(t in minimal for t in triple)
        M=(triple[0]&triple[1])|(triple[0]&triple[2])|(triple[1]&triple[2])
        assert not any(t<=M for t in minimal)
        req=set(M)
        for b,c in br:
            positive=bm[b]|bm[c];assert positive in free;req.add(positive)
        assert not any(full^S in req for S in req)
        y=set(req)
        for S in free:
            if S not in y and full^S not in y:y.add(S)
        assert all(not t<=y for t in minimal)
        assert not seen.intersection(triple);seen.update(triple)
    # Ambient implication depth on projected supports, including complement units.
    C=sorted(cuts);rows=[];index={S:i for i,S in enumerate(C)}
    for S in C:
        p=S&K;row=sum(1<<i for i,T in enumerate(C) if p&(T&K)==p)
        if p.bit_count()<r:row|=1<<index[full^S]
        rows.append(row)
    _,depth=reach(rows);assert depth<=2
    return len(adj),len(cuts)//2-1,len(seen),depth,adj[:10*d]

def core_check(d,adj,exhaustive):
    h=3*d;n=len(adj);mask=(1<<n)-1;adj=[x&mask for x in adj]
    bags=[((1<<(2*d))-1)<<(2*d*i) for i in range(5)]
    # Every singleton direction is fixed. There are five remaining complementary pairs.
    pair=[bags[i]|bags[(i+1)%5] for i in range(5)]
    A=[]
    for a in range(32):
        P=[mask^b for b in bags]+[s if a>>j&1 else mask^s for j,s in enumerate(pair)]
        if all(x&y for x,y in combinations(P,2)):A.append(P)
    assert A
    if exhaustive:Hs=(sum(1<<i for i in t) for k in range(h) for t in combinations(range(n),k))
    else:
        Hs=(sum(1<<i for i in rng.sample(range(n),rng.randrange(h))) for _ in range(5000))
    checks=0
    for H in Hs:
        cs=list(graph_components(adj,H))
        for P in A:assert any(all(C&S for S in P) for C in cs)
        checks+=1
    return checks,len(A)

def c4_nonunary():
    # Mode 1 of the original robust C4: two links per seam, alternating groups.
    d=2;h=6;n=17;full=(1<<n)-1;adj=[0]*n
    def edge(i,j):adj[i]|=1<<j;adj[j]|=1<<i
    for i in range(4):
        for j in range(1,4):edge(4*i,4*i+j)
        b=2*(i%2)
        for j in range(2):edge(4*i+b+j,4*((i+1)%4)+b+j)
    edge(0,16);B=[15<<(4*i) for i in range(4)];core=(1<<16)-1
    cuts={0,full,1<<16,core}
    for i in range(4):
        for k in range(1,4):
            S=sum(B[(i+j)%4] for j in range(k));cuts.update((S,S|(1<<16)))
    F={S for S in cuts if S.bit_count()<h};free=cuts-F-{full^S for S in F}
    assert len(free)==8
    H=sum(1<<(4*i) for i in range(4));cs=list(graph_components(adj,H))
    terms=[frozenset(S for S in free if C&S==C) for C in cs if not any(C&S==C for S in F)]
    D=set(t for t in terms if not any(u<t for u in terms))
    assert len(D)==4 and all(len(t)==2 for t in D)
    # The four terms require both copies of a logical literal; independent copies create majority failure.
    reps=sorted(S for S in free if S<full^S);assert len(reps)==4
    cube=[{s if a>>i&1 else full^s for i,s in enumerate(reps)} for a in range(16)]
    R={a for a,P in enumerate(cube) if any(t<=P for t in D)}
    bad=next((x,y,z,majority(x,y,z)) for x,y,z in combinations(R,3) if majority(x,y,z) not in R)
    A=[a for a,P in enumerate(cube) if all((S in P)==(T in P) for S,T in combinations(free,2) if S&core==T&core)]
    assert len(A)==4 and set(A)<=R
    assert all(any(S in cube[a] for a in A) and any(S not in cube[a] for a in A) for S in free)
    print('C4 nonunary strictness: four terms,',len(R),'absolute models,',len(A),'ambient models, majority witness',bad)

if __name__=='__main__':
    abstract_checks();c4_nonunary()
    for d,m,L in [(2,1,3),(2,2,2),(2,4,0),(3,2,3),(4,1,2)]:
        n,N,witness,depth,adj=family(d,m,L)
        checks,models=core_check(d,adj,d==2 and m==1)
        print('family',d,m,L,'vertices',n,'cheap splits',N,'distinct bad types',witness,'depth',depth,'core deletion checks',checks,'ambient models',models)
    print('PASS')
