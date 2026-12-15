"""Exact local checks and seeded finite kernel-lift diagnostics for A81's rare law.
No numerical or random diagnostic is a premise of the asymptotic proof.
"""
from collections import Counter
from itertools import combinations, product
from math import comb, log1p
import random

def edge(u,v):
    return tuple(sorted((u,v)))

def tree_ball(radius=7):
    adj={0:set()}
    frontier=[0]
    for _ in range(radius):
        nxt=[]
        for v in frontier:
            for j in range(3-len(adj[v])):
                w=len(adj); adj[w]={v}; adj[v].add(w); nxt.append(w)
        frontier=nxt
    return adj

def conflicts(a,b,adj):
    return bool(set(a)&set(b) or any(v in adj[u] for u in a for v in b))

def local_counts():
    adj=tree_ball()
    edges=[edge(u,v) for u in adj for v in adj[u] if u<v]
    root=edge(0,1)
    near=[e for e in edges if e!=root and conflicts(e,root,adj)]
    assert len(near)==12
    adjacent=sum(conflicts(a,b,adj) for a,b in combinations(near,2))
    assert adjacent==26 and comb(12,2)-adjacent==40
    triples=set()
    for u in adj:
        if len(adj[u])!=3 or any(len(adj[v])!=3 for v in adj[u]):
            continue
        choices=[[edge(v,w) for w in adj[v] if w!=u] for v in adj[u]]
        patterns={tuple(sorted(t)) for t in product(*choices)}
        assert len(patterns)==8
        assert all(not conflicts(a,b,adj) for t in patterns for a,b in combinations(t,2))
        assert not triples.intersection(patterns)
        triples.update(patterns)
    print("local d=12, adjacent pairs=26, w=40, 8 unique compatible triples per interior vertex")

def pairings(items):
    if not items:
        yield (); return
    a=items[0]
    for j in range(1,len(items)):
        b=items[j]
        for rest in pairings(items[1:j]+items[j+1:]):
            yield tuple(sorted(((a,b),)+rest))

def erase(pairing,a,b):
    partners={u:v for x,y in pairing for u,v in ((x,y),(y,x))}
    x,y=partners[a],partners[b]
    keep=[p for p in pairing if a not in p and b not in p]
    if x!=b:
        keep.append(edge(x,y))
    return tuple(sorted(keep))

def erasure_counts():
    for m in (0,2,4,6,8):
        fibres=Counter(erase(p,m,m+1) for p in pairings(list(range(m+2))))
        assert set(fibres)==set(pairings(list(range(m))))
        assert set(fibres.values())=={m+1}
    print("uniform erasure: exhaustive 0,2,4,6,8 surviving stubs")

def log_i(n,r):
    return sum(log1p(-i/n)-log1p(-i/(3*n)) for i in range(2*r))+sum(
        log1p(-(6*r+j)/(3*n))-log1p(-(2*r+2*j+1)/(3*n)) for j in range(4*r))

def coefficient_checks():
    for n in (10000,100000,1000000):
        r=int(n**0.69)
        approx=-4*r*r/n-176*r**3/(27*n*n)
        err=abs(log_i(n,r)-approx)
        bound=20*(r/n+r*r/(n*n)+r**4/n**3)
        assert err<bound,(n,r,err,bound)
        print("annealed expansion",n,r,"absolute residual",round(err,7))
    # Exact disjoint-triple occupancy: coefficient of (1+3x+3x^2)^B.
    for B in (8,11,20):
        coeff=[1]
        for _ in range(B):
            nxt=[0]*(len(coeff)+2)
            for i,a in enumerate(coeff):
                for j,b in enumerate((1,3,3)): nxt[i+j]+=a*b
            coeff=nxt
        for k in range(min(9,2*B)+1):
            # Inclusion-exclusion over complete triples.
            num=sum((-1)**j*comb(B,j)*comb(3*(B-j),k-3*j)
                    for j in range(k//3+1))
            assert num==coeff[k]
    print("exact disjoint-triple coefficient agrees with inclusion-exclusion")

def sample(n,r,rng):
    # Fixed endpoint set and matching; conditional injection is uniform before
    # rejection for a triple hit.  Symmetry makes fixing these labels harmless.
    U=set(range(2*r))
    pairs=[((2*i,0),(2*i+1,0)) for i in range(r)]
    rest=[(v,j) for v in range(2*r,n) for j in range(3)]
    hit=rng.sample(rest,4*r)
    if max(Counter(v for v,j in hit).values(),default=0)>2:return None
    h=set(hit)
    ends=[(v,j) for v in sorted(U) for j in (1,2)]
    pairs+=list(zip(ends,hit))
    free=[z for z in rest if z not in h]
    rng.shuffle(free)
    pairs+=list(zip(free[::2],free[1::2]))
    adj={v:set() for v in range(n)}
    for ((u,_),(v,_)) in pairs:
        if u==v or v in adj[u]: return None
        adj[u].add(v); adj[v].add(u)
    assert all(len(a)==3 for a in adj.values())
    return adj,U,{edge(2*i,2*i+1) for i in range(r)}

def is_tree(adj,A):
    if not A:return False
    if sum(len(adj[v]&A) for v in A)!=2*(len(A)-1):return False
    seen={next(iter(A))}; todo=list(seen)
    while todo:
        for v in adj[todo.pop()]&A-seen:
            seen.add(v); todo.append(v)
    return seen==A

def reduce_and_lift(adj,U,F):
    K={v:adj[v]-U for v in adj if v not in U}
    orig_leaves=sorted(v for v in K if len(K[v])==1)
    terminals=set()
    def delete(v):
        for w in K[v]: K[w].remove(v)
        del K[v]
    for v in orig_leaves:
        if v not in K:return "abort"
        while len(K[v])==1:
            w=next(iter(K[v]))
            if len(K[w])==1 or w in terminals:return "abort"
            olddeg=len(K[w]); delete(v)
            if olddeg==3:
                terminals.add(w);break
            v=w
        else:return "abort"
    assert all(len(a) in (2,3) for a in K.values())
    for v in sorted(list(K)):
        if len(K[v])!=2:continue
        x,y=K[v]
        if x==y or y in K[x]:return "flag"
        delete(v);K[x].add(y);K[y].add(x)
    m=len(K)
    assert m==len(adj)-6*len(F)
    assert all(len(a)==3 for a in K.values())
    for js in combinations(K,(m+2)//4):
        J=set(js)
        if any(K[v]&J for v in J):continue
        if not is_tree(K,set(K)-J):continue
        # All deleted outside vertices are restored into A; only endpoints
        # and the independent reduced complement belong to J.
        J|=U; A=set(adj)-J
        assert is_tree(adj,A)
        assert {edge(v,w) for v in J for w in adj[v]&J}==F
        return "lift"
    return "bad_kernel"

def finite_diagnostics():
    rng=random.Random(8120261215)
    outcomes=Counter()
    for n,r in ((16,1),(24,1),(30,2),(36,3),(42,4)):
        assert (n-6*r)%4==2
        for _ in range(400):
            case=sample(n,r,rng)
            if case is None:continue
            outcomes[reduce_and_lift(*case)]+=1
    assert outcomes["lift"]>=50, outcomes
    print("seeded finite kernel diagnostics",dict(sorted(outcomes.items())))

if __name__=="__main__":
    local_counts();erasure_counts();coefficient_checks();finite_diagnostics()
    print("PASS rare-prescription diagnostics")
