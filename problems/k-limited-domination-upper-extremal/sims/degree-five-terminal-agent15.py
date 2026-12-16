"""Exact small-instance regression for Agent15's maximum-complement-degree-5 theorem.
Python 3 + networkx. No random inference is used in the theorem proof.
"""
import itertools as it
import random
import networkx as nx


def data(F):
    n = len(F)
    F = nx.convert_node_labels_to_integers(F)
    return n, [sum(1 << v for v in F[u]) for u in range(n)]


def subsets(n, s):
    if 0 <= s <= n:
        for a in it.combinations(range(n), s):
            yield sum(1 << u for u in a)


def verts(S):
    while S:
        l = S & -S
        yield l.bit_length() - 1
        S -= l


def ordinary_dom(n, A, k):
    return any(all(A[v] & W for v in verts(((1 << n) - 1) ^ W))
               for W in subsets(n, k + 1))


def feasible(n, A, W, t):
    R = ((1 << n) - 1) ^ W
    return bool(R) and all((A[v] & W).bit_count() >= t for v in verts(R)) and all(R & ~A[v] for v in verts(W))


def pair_pattern(n, A, k, W):
    if W.bit_count() != k + 2 or any(A[v] & W for v in verts(W)):
        return False
    R = ((1 << n) - 1) ^ W
    groups = {}
    for v in verts(R):
        mask = A[v] & W
        if mask.bit_count() not in (2, 3):
            return False
        groups[mask] = groups.get(mask, 0) + 1
    pairs = {m:b for m,b in groups.items() if m.bit_count()==2}
    triples = [m for m in groups if m.bit_count()==3]
    if any(not 2 <= b <= 5 for b in pairs.values()):
        return False
    used = 0
    for m in triples:
        if groups[m] != 1 or m & used:
            return False
        used |= m
        if any(pairs.get(p,0)!=2 for p in (m^(1<<u) for u in verts(m))):
            return False
        if any((p & m) and p & ~m for p in pairs):
            return False
    for u in verts(W):
        b = [m for m in pairs if m & (1<<u)]
        if len(b)>2 or sum(pairs[m] for m in b) + bool(used & (1<<u)) > 5:
            return False
    return bool(R) and all(R & ~A[u] for u in verts(W))


def special(n, A, k, W):
    if W.bit_count()!=k+3:
        return False
    if sum((A[u]&W).bit_count() for u in verts(W))>2:
        return False
    R=((1<<n)-1)^W
    groups={}
    for v in verts(R):
        m=A[v]&W
        if m.bit_count()!=3:
            return False
        groups[m]=groups.get(m,0)+1
    if sorted(groups.values())!=[2,2,3]:
        return False
    B,C=[m for m,b in groups.items() if b==2]
    D=next(m for m,b in groups.items() if b==3)
    return (B&C).bit_count()==2 and (D&B).bit_count()==1 and (D&C).bit_count()==1 and not (D&B&C) and (B|C|D).bit_count()==5


def check(F, counts):
    n,A=data(F)
    r=max(map(int.bit_count,A), default=0)
    assert r<=5
    for k in range(1,n-1-r):
        counts['instances']+=1
        d=ordinary_dom(n,A,k)
        strict=any(feasible(n,A,W,t) for t in range(1,r+1) for W in subsets(n,k+t))
        p=any(pair_pattern(n,A,k,W) for W in subsets(n,k+2))
        s=any(special(n,A,k,W) for W in subsets(n,k+3))
        assert strict == (d or p or s), (F.edges(),k,d,strict,p,s)
        if not d and strict:
            counts['genuine']+=1
            if p: counts['pair']+=1
            else: counts['special_only']+=1
        if r<=4: assert not s


def incidence(groups, nW):
    F=nx.empty_graph(nW)
    for T,b in groups:
        for _ in range(b):
            z=len(F)
            F.add_node(z)
            F.add_edges_from((z,u) for u in T)
    return F


def main():
    counts=dict(instances=0,genuine=0,pair=0,special_only=0)
    for F in nx.graph_atlas_g():
        if len(F)>1 and max(dict(F.degree()).values())<=5:
            check(F,counts)
    print('atlas',counts,flush=True)
    rng=random.Random(30112026)
    for _ in range(400):
        n=rng.randrange(8,14)
        F=nx.empty_graph(n)
        edges=list(it.combinations(range(n),2)); rng.shuffle(edges)
        p=rng.random()*0.7
        for u,v in edges:
            if F.degree(u)<5 and F.degree(v)<5 and rng.random()<p:
                F.add_edge(u,v)
        check(F,counts)
    print('random',counts,flush=True)
    for _ in range(100):
        choice=rng.randrange(4)
        if choice==0:
            F=incidence([((0,1,2),2),((0,1,3),2),((2,3,4),3)],5+rng.randrange(2)); nw=len(F)-7
            if rng.random()<0.5:
                es=[(u,v) for u,v in it.combinations(range(nw),2) if F.degree(u)<5 and F.degree(v)<5]
                if es: F.add_edge(*rng.choice(es))
        elif choice==1:
            F=incidence([((0,1),2),((1,2),2),((2,0),2),((0,1,2),1)],3+rng.randrange(3)); nw=len(F)-7
        else:
            l=rng.randrange(3,5); nw=l+1
            es=[((i,i+1),2) for i in range(l-1)]
            if choice==2: es[0]=((0,1),3)
            if choice==3: es.append(((l-1,0),2))
            F=incidence(es,nw)
        for u,v in it.combinations(range(nw,len(F)),2):
            if F.degree(u)<5 and F.degree(v)<5 and rng.random()<0.12:
                F.add_edge(u,v)
        check(F,counts)
    print('structured',counts,flush=True)
    F=incidence([((0,1,2),2),((0,1,3),2),((2,3,4),3)],5)
    n,A=data(F); k=2
    assert not ordinary_dom(n,A,k)
    assert not any(feasible(n,A,W,2) for W in subsets(n,4))
    assert feasible(n,A,31,3)
    print('sharp t=3 obstruction: n=12, k=2, gamma(F)=4, feasible W size=5, none size=3,4',flush=True)


if __name__=='__main__':
    main()
