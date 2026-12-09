"""Independent diagnostic for palette-specific grouped overlap decomposition.
Standard library; no external data. Anchors 0,...,n-1; normalized integer ends.
"""
from itertools import product, permutations
from collections import defaultdict
import random


def heights_boxes(n, A, S):
    S = sorted(S)
    L = {i:max([i]+[j for j in S if (i,j) in A]) for i in S}
    succ = {i:set() for i in S}; indeg = {i:0 for i in S}
    for i in S:
        for j in S:
            if i<j<=L[i]:
                a,b=(i,j) if (i,j) in A else (j,i)
                succ[a].add(b); indeg[b]+=1
    h = {}
    for t in range(len(S)):
        avail=[i for i in S if i not in h and indeg[i]==0]
        if not avail: raise ValueError('not representable in this order')
        i=max(avail); h[i]=t
        for j in succ[i]: indeg[j]-=1
    U={i:min([n-1]+[j-1 for j in S if i<j and h[i]<h[j] and (i,j) not in A]) for i in S}
    return L,U,h


def grouped_components(n, e):
    p=list(range(n))
    def root(i):
        while p[i]!=i: i=p[i]
        return i
    by=defaultdict(list)
    for (i,c),r in e.items(): by[i].append(r)
    for i in range(n):
        for j in range(i+1,n):
            if any(j<=u<v for u in by[i] for v in by[j]): p[root(j)]=root(i)
    d=defaultdict(list)
    for i in range(n): d[root(i)].append(i)
    return tuple(sorted(tuple(v) for v in d.values()))


def canonical(n, L, U):
    by=defaultdict(list)
    for i,c in L: by[i].append(c)
    C=[]; e={}
    for i in range(n-1,-1,-1):
        merge=set()
        for c in by[i]:
            l,u=L[i,c],U[i,c]
            e[i,c]=max([l]+[b for _,a,b in C if a<=l and b<=u])
            merge.update(t for t in C if t[1]<=l and t[2]>u)
        V=tuple(sorted([i]+[j for W,_,_ in merge for j in W]))
        E=max([i]+[e[i,c] for c in by[i]]+[b for _,_,b in merge])
        C=[t for t in C if t not in merge]+[(V,i,E)]
    return e,tuple(sorted(C))


def minimum_ends(n,L,U,C):
    e={}; ids={i:v for v,_,_ in C for i in v}
    for V,a,E in C:
        good=set(range(a,E+1))
        for W,b,F in C:
            if a<b and F<=E: good.difference_update(range(b,F))
        for i in V:
            assert i in good
        for t,l in L.items():
            if ids[t[0]]==V:
                e[t]=min(x for x in good if x>=l)
                assert e[t]<=U[t]
    return e


def make(n,A,lists):
    k=max(c for row in lists for c in row)+1
    L,U,h={},{},{}
    for c in range(k):
        S=[i for i in range(n) if c in lists[i]]
        l,u,hh=heights_boxes(n,A,S)
        for i in S: L[i,c],U[i,c],h[i,c]=l[i],u[i],hh[i]
    old,C=canonical(n,L,U)
    e=minimum_ends(n,L,U,C)
    assert grouped_components(n,e)==tuple(v for v,_,_ in C)
    for c in range(k):
        S=[i for i in range(n) if c in lists[i]]
        assert all(((i,j) in A)==(j<=e[i,c] and h[i,c]<h[j,c]) for i in S for j in S if i<j)
    ranks={}; q={}
    for V,_,_ in C:
        for c in range(k):
            S=[i for i in V if c in lists[i]]
            for i in S:
                prev=[]
                for j in S:
                    if j>=i: break
                    F=(j,i) not in A and any((j,z) in A and (i,z) not in A for z in range(i+1,n) if c in lists[z])
                    P=h[j,c]>h[i,c] and e[j,c]>e[i,c]
                    assert F==P
                    assert F==(h[j,c]>h[i,c] and L[j,c]>L[i,c])
                    if F:prev.append(ranks[j,c])
                ranks[i,c]=max(prev,default=0)+1
            q[V,c]=max([ranks[i,c] for i in S],default=0)
    return k,L,U,h,e,C,ranks,q


def weighted_count(n,A,lists,weights):
    k,L,U,h,e,C,rank,q=make(n,A,lists)
    # Each child lies in a single gap of its parent component's anchors.
    parent={}; data={V:(a,E) for V,a,E in C}
    for V,a,E in C:
        anc=[(b,W) for W,b,F in C if b<a and E<=F]
        parent[V]=max(anc)[1] if anc else None
    children=defaultdict(list)
    for V,p in parent.items():children[p].append(V)
    from functools import lru_cache
    INF=n
    @lru_cache(None)
    def count(V,alpha):
        slots=[(c,t) for c in range(k) for t in range(1,q[V,c]+1)]
        ix={s:j for j,s in enumerate(slots)}
        dp={(-1,)*len(slots):1}
        events=sorted([(i,0,i) for i in V]+[(data[W][0],1,W) for W in children[V]])
        for x,kind,item in events:
            nd=defaultdict(int)
            for state,ways in dp.items():
                beta=list(alpha)
                for i,(c,t) in zip(state,slots):
                    if i>=0 and x<=e[i,c]: beta[c]=min(beta[c],h[i,c])
                if kind: nd[state]+=ways*count(item,tuple(beta))
                else:
                    for c in lists[x]:
                        if h[x,c]<beta[c]:
                            s=list(state);s[ix[c,rank[x,c]]]=x
                            nd[tuple(s)]+=ways*weights[x,c]
            dp=nd
        return sum(dp.values())
    z=1
    for V in children[None]:z*=count(V,(INF,)*k)
    return z


def brute(n,A,lists,w):
    z=0
    for x in product(*lists):
        if any(x[i]==x[j] for i,j in A):continue
        t=1
        for i,c in enumerate(x):t*=w[i,c]
        z+=t
    return z


def check_arbitrary_boxes():
    # For arbitrary grouped interval boxes: exhaustive comparison against all
    # endpoint vectors on small anchor sets, incl. absent palette copies.
    rng=random.Random(550401)
    tests=0;vectors=0
    for _ in range(1600):
        n=rng.randrange(1,7); L={};U={}
        for i in range(n):
            for c in range(rng.randrange(1,4)):
                l=rng.randrange(i,n);u=rng.randrange(l,n);L[i,c]=l;U[i,c]=u
        _,C=canonical(n,L,U); ep=minimum_ends(n,L,U,C)
        V=tuple(v for v,_,_ in C)
        assert grouped_components(n,ep)==V
        keys=list(L)
        for ends in product(*(range(L[t],U[t]+1) for t in keys)):
            e=dict(zip(keys,ends));P=grouped_components(n,e)
            owner={i:w for w in P for i in w}
            assert all(len({owner[i] for i in v})==1 for v in V)
            if P==V:assert all(ep[t]<=e[t] for t in keys)
            vectors+=1
        tests+=1
    print('arbitrary-box tests',tests,'endpoint vectors',vectors,flush=True)


def check_counts():
    rng=random.Random(550402)
    count=0
    for _ in range(3000):
        n=rng.randrange(1,11)
        h=list(range(n));rng.shuffle(h);e=[rng.randrange(i,n) for i in range(n)]
        A={(i,j) for i in range(n) for j in range(i+1,e[i]+1) if h[i]<h[j]}
        lists=[tuple(c for c in range(3) if rng.random()<.7) or (rng.randrange(3),) for i in range(n)]
        w={(i,c):rng.randrange(1,5) for i in range(n) for c in lists[i]}
        assert weighted_count(n,A,lists,w)==brute(n,A,lists,w)
        count+=1
    # Full ordered crossing matching fails representability, but each palette succeeds.
    A={(0,2),(1,3)}; lists=[(0,1),(0,1),(0,2),(1,2)]
    try:heights_boxes(4,A,range(4));raise AssertionError('crossing matching represented')
    except ValueError:pass
    w={(i,c):1 for i in range(4) for c in lists[i]}
    assert weighted_count(4,A,lists,w)==brute(4,A,lists,w)
    print('weighted counts',count+1,flush=True)


def separation(m,s,full=True):
    # A, U_m,...,U_1, B, V_1,T_1,...,V_m,T_m; all nonempty blocks size s.
    n=0
    def block():
        nonlocal n
        v=tuple(range(n,n+s));n+=s;return v
    A=block();U={i:block() for i in range(m,0,-1)};B=block()
    V={};T={}
    for i in range(1,m+1):
        V[i]=block()
        if full:T[i]=block()
    E=set()
    def join(X,Y):E.update(tuple(sorted((x,y))) for x in X for y in Y)
    for i in U:
        join(A,U[i]);join(B,U[i]);join(U[i],V[i])
        if full:join(V[i],T[i])
    lists=[None]*n
    for x in A:lists[x]=(1,2)
    for x in B:lists[x]=(0,2)
    for i in U:
        for x in U[i]:lists[x]=(0,1)
        for x in V[i]:lists[x]=(0,2)
        for x in T.get(i,()):lists[x]=(0,1,2)
    assert all(set(lists[x])&set(lists[y]) for x,y in E)
    L0,U0,h0=heights_boxes(n,E,range(n))
    _,C0=canonical(n,{(i,0):l for i,l in L0.items()},{(i,0):u for i,u in U0.items()})
    assert any(all(U[i][0] in W for i in U) for W,_,_ in C0)
    k,L,H,h,e,C,rank,q=make(n,E,lists)
    assert max(q.values())<=1
    assert (not full and all(len(W)==1 for W,_,_ in C)) or full
    # Literal feasible coloring: A,B color 2, U color 1, V color 0, T color 2.
    x=[None]*n
    for j in A+B:x[j]=2
    for i in U:
        for j in U[i]:x[j]=1
        for j in V[i]:x[j]=0
        for j in T.get(i,()):x[j]=2
    assert all(x[j] in lists[j] for j in range(n)) and all(x[i]!=x[j] for i,j in E)
    # m-element actual color-0 defect chain.
    for i in range(1,m+1):
        for j in range(i+1,m+1):
            assert U[j][0]<U[i][0]<V[j][0]
            assert (U[j][0],U[i][0]) not in E and (U[j][0],V[j][0]) in E and (U[i][0],V[j][0]) not in E
    return n,len(C0),len(C),max(q.values())

if __name__=='__main__':
    check_arbitrary_boxes();check_counts()
    for m in (2,3,7,15):
        for s in (1,3,6):
            for full in (False,True):
                print('separation',m,s,full,separation(m,s,full),flush=True)
