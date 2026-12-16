#!/usr/bin/env python3
"""Exact finite diagnostics for the stable-centroid recognition theorem.
Standard library only. All tree comparisons use canonical nested tuples, not hashes.
Run: python3 centroid_bearing_agent113.py
"""
from collections import Counter, deque
from itertools import product, combinations
import random


def graph(n, edges=()):
    g = [set() for _ in range(n)]
    for u, v in edges:
        assert u != v and v not in g[u]
        g[u].add(v)
        g[v].add(u)
    return g


def add(g, u, v):
    g[u].add(v); g[v].add(u)


def remove(g, u, v):
    g[u].remove(v); g[v].remove(u)


def copy(g):
    return [set(x) for x in g]


def bfs(g, r):
    n = len(g); d = [-1]*n; par = [-1]*n; ways = [0]*n
    d[r] = 0; ways[r] = 1; q = deque([r])
    while q:
        u = q.popleft()
        for v in g[u]:
            if d[v] < 0:
                d[v] = d[u]+1; par[v] = u; q.append(v)
            if d[v] == d[u]+1:
                ways[v] += ways[u]
    assert all(x == 1 for x in ways), (g, r, ways)
    return graph(n, ((i,p) for i,p in enumerate(par) if p>=0)), d, par


def code(t, u, parent=-1, marks=frozenset()):
    return (u in marks, tuple(sorted(code(t,v,u,marks) for v in t[u] if v!=parent)))


def root_data(t, r):
    n=len(t); par=[-2]*n; par[r]=-1; dep=[0]*n; order=[r]
    for u in order:
        for v in t[u]:
            if v!=par[u]:
                assert par[v]==-2
                par[v]=u; dep[v]=dep[u]+1; order.append(v)
    size=[1]*n
    for u in reversed(order[1:]): size[par[u]]+=size[u]
    return par,dep,size


def centroids(t):
    n=len(t); par,_,size=root_data(t,0)
    out=[]
    for u in range(n):
        parts=sorted(size[v] if par[v]==u else n-size[u] for v in t[u])
        if not parts or 2*max(parts)<=n:
            out.append((u,tuple(parts)))
    assert 1<=len(out)<=2
    return out


def comp(g, start, forbid_vertex=-1, forbid_edge=None):
    seen={start}; q=[start]
    for u in q:
        for v in g[u]:
            if v==forbid_vertex or (forbid_edge is not None and {u,v}==forbid_edge):continue
            if v not in seen:seen.add(v);q.append(v)
    return seen


def true_stable(g):
    n=len(g); bridges=[]; cyc=set()
    for u in range(n):
        for v in g[u]:
            if u>=v:continue
            s=comp(g,u,forbid_edge={u,v})
            if v not in s:bridges.append((u,v,len(s)))
            else:cyc.update((u,v))
    bal=[(u,v) for u,v,s in bridges if 2*s==n]
    strict=[]
    for u in range(n):
        if u in cyc:continue
        parts=[len(comp(g,v,forbid_vertex=u)) for v in g[u]]
        if not parts or 2*max(parts)<n:strict.append(u)
    assert len(bal)<=1 and len(strict)<=1 and not (bal and strict)
    return ('edge',bal[0]) if bal else ('vertex',strict[0]) if strict else ('none',None)


def subdivide(g, u, v):
    out=copy(g)+[set()]; p=len(g)
    remove(out,u,v); add(out,u,p); add(out,p,v)
    return out


def ordinary_deck(g):
    return Counter(code(bfs(g,r)[0],r) for r in range(len(g)))


def marked_deck(g,p):
    return Counter(code(bfs(g,r)[0],r,marks=frozenset({p})) for r in range(len(g)))


def check_stable(g):
    cards=[bfs(g,r)[0] for r in range(len(g))]
    cs=[centroids(t) for t in cards]
    kind,p=true_stable(g)
    edge=all(len(c)==2 for c in cs)
    vert=(all(len(c)==1 for c in cs)
          and len({c[0][1] for c in cs})==1
          and sum(r==c[0][0] for r,c in enumerate(cs))==1)
    assert edge==(kind=='edge') and vert==(kind=='vertex'),(g,kind,cs)
    if vert:
        assert all(c[0][0]==p for c in cs)
        d=Counter(code(t,r,marks=frozenset({c[0][0]})) for r,(t,c) in enumerate(zip(cards,cs)))
        assert d==marked_deck(g,p)
    if edge:
        assert all({u for u,_ in c}==set(p) for c in cs)
        m=len(g); aug=subdivide(g,*p)
        d=Counter()
        extra=[]
        for r,(t,c) in enumerate(zip(cards,cs)):
            u,v=(u for u,_ in c); s=subdivide(t,u,v)
            d[code(s,r,marks=frozenset({m}))]+=1
            if r in (u,v):extra.append(code(s,m,marks=frozenset({m})))
        assert len(extra)==2 and extra[0]==extra[1]
        d[extra[0]]+=1
        assert d==marked_deck(aug,m)
    return kind


def weighted_cycles():
    total=constant=balanced=0
    for L,lim in [(3,9),(5,6),(7,4),(9,3)]:
        h=L//2
        for a in product(range(1,lim+1),repeat=L):
            n=sum(a)
            if 2*max(a)>n:continue  # central-cycle regime
            total+=1; profiles=[]; roots=0; ishalf=[]
            for i in range(L):
                left=0
                for j in range(-h,h+1):
                    v=(i+j)%L; right=n-left-a[v]
                    if 2*(left+a[v])==n:
                        ishalf.append(True);break
                    if 2*left<n and 2*right<n:
                        ishalf.append(False)
                        profiles.append(tuple(sorted(x for x in (left,right,a[v]-1) if x)))
                        roots+=j==0;break
                    left+=a[v]
                else:raise AssertionError(a)
            assert not all(ishalf),a
            balanced+=any(ishalf)
            if not any(ishalf) and len(set(profiles))==1:
                constant+=1
                assert len(set(a))==1 and roots==L,(a,profiles,roots)
    print('weighted central cycles:',total,'some bicentroid:',balanced,'constant:',constant,'PASS',flush=True)


def random_cactus(rng,n,subcubic):
    g=graph(1)
    while len(g)<n:
        options=[u for u in range(len(g)) if not subcubic or len(g[u])<3]
        coptions=[u for u in options if not subcubic or len(g[u])<=1]
        sizes=[s for s in (3,5,7,9) if s-1<=n-len(g)]
        if coptions and sizes and rng.random()<0.45:
            u=rng.choice(coptions); L=rng.choice(sizes)
            path=[u]+list(range(len(g),len(g)+L-1));g.extend(set() for _ in range(L-1))
            for v,w in zip(path,path[1:]+path[:1]):add(g,v,w)
        else:
            u=rng.choice(options);v=len(g);g.append(set());add(g,u,v)
    return g


def random_unicyclic(rng,n,subcubic):
    L=rng.choice(list(range(3,n+1,2)))
    g=graph(L,((i,(i+1)%L) for i in range(L)))
    while len(g)<n:
        u=rng.choice([v for v in range(len(g)) if not subcubic or len(g[v])<3])
        v=len(g);g.append(set());add(g,u,v)
    return g


def marked_inverse(g,p,rng):
    """Use inactive orbit subtraction + the two nearest active cards.
    Cards are independently relabeled before parsing. Enumerate possible chord
    endpoints in the identified port orbits; test just two neighbor-card types.
    """
    n=len(g); raw=[]
    for r in range(n):
        t=bfs(g,r)[0]; perm=list(range(n));rng.shuffle(perm)
        u=graph(n,((perm[v],perm[w]) for v in range(n) for w in t[v] if v<w))
        raw.append((u,perm[r],perm[p]))
    rng.shuffle(raw)
    H,_,qmark=next((t,r,m) for t,r,m in raw if r==m)
    hcode=code(H,qmark); par,dep,_=root_data(H,qmark)
    orbit=[code(H,qmark,marks=frozenset({v})) for v in range(n)]
    count=Counter(orbit); active=[]
    for t,r,m in raw:
        if code(t,m)==hcode:count[code(t,m,marks=frozenset({r}))]-=1
        else:
            _,d,_=root_data(t,m);active.append((d[r],t,r,m))
    assert all(v>=0 for v in count.values())
    D=min(d for d,*_ in active); nn=[(t,r,m) for d,t,r,m in active if d==D]
    assert len(nn)==2
    hists=Counter(dep); other=Counter(root_data(nn[0][0],nn[0][2])[1]); k=min(j for j in set(hists)|set(other) if hists[j]!=other[j])
    h=k-D+1; assert h>=1
    portcounts=Counter({o:c for o,c in count.items() if c and dep[orbit.index(o)]==D})
    assert sum(portcounts.values())==2
    expected=Counter(code(t,m,marks=frozenset({r})) for t,r,m in nn)
    def descendants(v):
        out=[v]
        for u in out:out.extend(w for w in H[u] if par[w]==u)
        return out
    accepted=set();tested=0
    for q in range(n):
        if dep[q]!=D-1:continue
        for a,b in combinations([v for v in H[q] if par[v]==q],2):
            if Counter([orbit[a],orbit[b]])!=portcounts:continue
            for x in descendants(a):
                if dep[x]!=k:continue
                for y in descendants(b):
                    if dep[y]!=k:continue
                    tested+=1; u=copy(H);add(u,x,y)
                    obs=Counter(code(bfs(u,r)[0],qmark,marks=frozenset({r})) for r in (a,b))
                    if obs==expected:accepted.add(code(H,qmark,marks=frozenset({x,y})))
    assert len(accepted)==1,(g,p,D,h,tested,accepted)
    T=bfs(g,p)[0]; chord=[(v,w) for v in range(n) for w in g[v]-T[v] if v<w]
    assert len(chord)==1 and accepted=={code(T,p,marks=frozenset(chord[0]))}
    return tested


def sharp_graph(f,n,lca):
    # Full binary tree with sites at depth f and two private leaves per site.
    n0=4*(2**f)-1; site0=2**f-1; site1=2**(f+1)-1
    H=graph(n0,((v,(v-1)//2) for v in range(1,n0)))
    # Select site 0 and site whose f-bit address first differs at lca.
    i=site0;j=site0+2**(f-lca-1)
    assert site0<=i<j<site1
    add(H,2*i+1,2*i+2);add(H,2*j+1,2*j+2)
    if n==n0-1:
        remove(H,0,1);remove(H,0,2);add(H,1,2)
        return graph(n,((u-1,v-1) for u in range(1,n0) for v in H[u] if u<v))
    assert n0<=n<2*n0
    for v in range(n0,n):H.append(set());add(H,0 if v==n0 else v-1,v)
    return H


def main():
    weighted_cycles();rng=random.Random(11320261213)
    kinds=Counter(); tests=0
    for subcubic in (True,False):
        for _ in range(300):
            n=rng.randrange(3,64);g=random_cactus(rng,n,subcubic)
            kinds[check_stable(g)]+=1
        for _ in range(180):
            n=rng.randrange(3,40);g=random_unicyclic(rng,n,subcubic)
            kinds[check_stable(g)]+=1
            tests+=marked_inverse(g,rng.randrange(n),rng)
    print('random cactus and unicyclic tests:',dict(kinds),'marked chord candidates:',tests,'PASS',flush=True)
    count=0
    for f in range(1,5):
        n0=4*2**f-1
        for n in sorted({n0-1,n0,n0+1,2*n0-1,2*n0-2}):
            if n>=2*n0:continue
            gs=[sharp_graph(f,n,k) for k in range(f)]
            ds=[ordinary_deck(g) for g in gs]
            assert all(d==ds[0] for d in ds)
            for g in gs:assert check_stable(g)!='none'
            # Canonical graph code after restoring the marker if needed, using
            # the marker-bearing tree and color 1 on all four chord endpoints.
            sig=[]
            for g in gs:
                kind,p=true_stable(g)
                if kind=='edge':g=subdivide(g,*p);p=len(g)-1
                t=bfs(g,p)[0];ends=frozenset(v for v in range(len(g)) if g[v]-t[v])
                sig.append(code(t,p,marks=ends))
            assert len(set(sig))==f
            count+=len(gs)
    print('sharp stable-centroid rank-two constructions:',count,'PASS',flush=True)


if __name__=='__main__':main()
