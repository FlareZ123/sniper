"""Diagnostics for the P2/P3 fixed-height-one dichotomy; proofs are analytic.
All graph edges are distinct physical objects. Only input digraph arcs may
be parallel. Canonical undirected orientations in gadgets are listed as arcs.
"""
from itertools import combinations, product
from collections import Counter, deque
from random import Random


def reach(n, edges, start, und=False):
    g=[[] for _ in range(n)]
    for u,v in edges:
        g[u].append(v)
        if und: g[v].append(u)
    seen={start}; todo=[start]
    for u in todo:
        for v in g[u]:
            if v not in seen: seen.add(v); todo.append(v)
    return len(seen)==n


def dag(n, arcs):
    g=[[] for _ in range(n)]; d=[0]*n
    for u,v in arcs: g[u].append(v); d[v]+=1
    todo=[v for v in range(n) if d[v]==0]
    for u in todo:
        for v in g[u]:
            d[v]-=1
            if not d[v]: todo.append(v)
    return len(todo)==n


def original(n,A,r):
    candidates=[[i for i,(_,v) in enumerate(A) if v==w] for w in range(n) if w!=r]
    for sel in product(*candidates):
        I=set(sel)
        if reach(n,[A[i] for i in I],r) and reach(n,[e for i,e in enumerate(A) if i not in I],r,True):
            return I
    return None


def brute(n,F,E,r):
    for flags in product((False,True),repeat=len(E)):
        A=F+[e if bit else e[::-1] for bit,e in zip(flags,E)]
        if dag(n,A) and original(n,A,r) is not None: return True
    return False


def common_independent(U, p, c):
    """Standard shortest augmenting-path matroid intersection."""
    U=set(U); I=set()
    if not c(I): return I
    while True:
        O=U-I; todo=deque(j for j in O if p(I|{j})); prev={j:None for j in todo}; end=None
        while todo:
            j=todo.popleft()
            if j in O and c(I|{j}): end=j; break
            if j in O: nxt=(i for i in I if c((I-{i})|{j}))
            else: nxt=(i for i in O if p((I-{j})|{i}))
            for i in nxt:
                if i not in prev: prev[i]=j; todo.append(i)
        if end is None: return I
        while end is not None:
            I.symmetric_difference_update({end}); end=prev[end]
        assert p(I) and c(I)


def matchable(J, heads):
    match={}
    def augment(e,seen):
        for v in heads[e]:
            if v in seen: continue
            seen.add(v)
            if v not in match or augment(match[v],seen):
                match[v]=e; return True
        return False
    return all(augment(e,set()) for e in J)


def matching_algo(n,F,E,r):
    S=set(range(n))-{v for _,v in F}
    if r not in S: return False
    if any(v!=r and not any(v in e for e in E) for v in S): return False
    heads=[(v,) for _,v in F]; forced=list(F)
    for u,v in E:
        nonroot={u,v}&(S-{r})
        if len(nonroot)==2: return False
        if nonroot:
            h=next(iter(nonroot)); tail=v if h==u else u
            heads.append((h,)); forced.append((tail,h))
        elif r in (u,v):
            h=v if u==r else u
            heads.append((h,)); forced.append((r,h))
        else: heads.append((u,v))
    if not dag(n,forced): return False
    A=F+E
    if not reach(n,A,r,True): return False
    I=common_independent(range(len(A)),lambda J:matchable(J,heads),
                         lambda J:reach(n,[e for i,e in enumerate(A) if i not in J],r,True))
    return len(I)==n-1


def matching_tests():
    total=0
    for n in range(1,5):
        pairs=list(combinations(range(n),2))
        for modes in product(range(4),repeat=len(pairs)):
            F=[]; E=[]
            for (u,v),m in zip(pairs,modes):
                if m==1: F.append((u,v))
                if m==2: F.append((v,u))
                if m==3: E.append((u,v))
            if {u for u,v in F}&{v for u,v in F}: continue
            if any(d>1 for d in Counter(x for e in E for x in e).values()): continue
            for r in range(n):
                assert brute(n,F,E,r)==matching_algo(n,F,E,r),(n,F,E,r)
                total+=1
    rng=Random(164036)
    larger=0
    for n in range(5,9):
        for _ in range(100):
            vs=list(range(n)); rng.shuffle(vs); k=rng.randrange(1,n)
            F=[(u,v) for u in vs[:k] for v in vs[k:] if rng.random()<.5]
            rng.shuffle(vs); E=[]
            for u,v in zip(vs[::2],vs[1::2]):
                if (u,v) not in F and (v,u) not in F and rng.random()<.7: E.append((u,v))
            r=rng.randrange(n)
            assert brute(n,F,E,r)==matching_algo(n,F,E,r),(n,F,E,r)
            larger+=1
    return total,larger

SEED_F=[(0,1),(0,3),(2,3),(2,5),(2,6),(2,7),(2,8),(4,5),(4,6),(4,7),(4,8)]
SEED_E=[(1,2),(1,5),(3,4),(3,6),(7,8)]
SEED_T=[(0,1),(1,2),(2,3),(3,4),(2,5),(4,6),(2,7),(4,8)]
EXT_F=[(0,2),(1,2),(0,4),(3,4),(3,6),(5,6),(3,7),(5,7)]
EXT_E=[(2,3),(2,6),(4,5),(4,7)]
EXT_T=[(0,2),(2,3),(3,4),(4,5),(5,6),(3,7)]


def block(q):
    """u=0, q output ports. Root can receive two external interfaces."""
    N=9; F=SEED_F.copy(); E=SEED_E.copy(); T=SEED_T.copy(); ports=[]; pairs=[]
    p,s=0,4
    for _ in range(q+1 if q else 0):
        ids=[p,s]+list(range(N,N+6)); N+=6
        for A,B in [(F,EXT_F),(E,EXT_E),(T,EXT_T)]: A.extend((ids[u],ids[v]) for u,v in B)
        p,s=ids[5],ids[3]; pairs.append((p,s))
    for p,s in pairs[:q]:
        x=N; N+=1; F.extend([(p,x),(s,x)]); T.append((p,x)); ports.append(x)
    return N,F,E,T,ports


def check_restrictions(n,F,E):
    A=F+E
    assert len({tuple(sorted(e)) for e in A})==len(A) and all(u!=v for u,v in A)
    assert not ({u for u,v in F}&{v for u,v in F})
    assert max(Counter(v for _,v in F).values(),default=0)<=2
    assert max(Counter(x for e in A for x in e).values(),default=0)<=6
    adj=[[] for _ in range(n)]
    for u,v in E: adj[u].append(v); adj[v].append(u)
    seen=set()
    for r in range(n):
        if r in seen: continue
        todo=[r]; seen.add(r)
        for u in todo:
            for v in adj[u]:
                if v not in seen: seen.add(v); todo.append(v)
        assert len(todo)<=3 and sum(len(adj[v]) for v in todo)==2*(len(todo)-1)


def lift(n,A):
    incoming=Counter(v for _,v in A); assert max(incoming.values(),default=0)<=2
    F=[]; E=[]; T=[]; X={}; N=n
    for u in range(n):
        out=[i for i,(v,w) in enumerate(A) if v==u]
        m,FF,EE,TT,ports=block(len(out)); ids=[u]+list(range(N,N+m-1)); N+=m-1
        for C,B in [(F,FF),(E,EE),(T,TT)]: C.extend((ids[v],ids[w]) for v,w in B)
        for i,x in zip(out,ports): X[i]=ids[x]
    interfaces=[(X[i],v) for i,(u,v) in enumerate(A)]
    return N,F,E,T,interfaces


def hardness_tests():
    for q in range(101):
        n,F,E,T,ports=block(q); A=F+E
        check_restrictions(n,F,E)
        assert len(ports)==q and len(T)==n-1 and dag(n,A)
        assert reach(n,T,0) and reach(n,[e for e in A if e not in set(T)],0,True)
        deg=Counter(x for e in A for x in e)
        assert deg[0]+2<=6
        for x in ports: assert deg[x]==2 and all(u!=x for u,v in A)
    total=positive=0
    for n in range(1,4):
        allA=[(u,v) for u in range(n) for v in range(n) if u!=v]
        for mask in range(1<<len(allA)):
            A=[e for i,e in enumerate(allA) if mask>>i&1]
            m,F,E,T,I=lift(n,A); check_restrictions(m,F,E+I)
            for r in range(n):
                total+=1; W=original(n,A,r)
                if W is None: continue
                C=F+E+[e if i in W else e[::-1] for i,e in enumerate(I)]
                B=T+[I[i] for i in W]
                assert len(B)==m-1 and dag(m,C) and reach(m,B,r)
                assert reach(m,[e for e in C if e not in set(B)],r,True)
                positive+=1
    return 101,total,positive

if __name__=='__main__':
    print('MATCHING',matching_tests(),'exhaustive and seeded random rooted comparisons PASS')
    print('HARDNESS',hardness_tests(),'port blocks, rooted input restriction checks, positive canonical lifts PASS')
