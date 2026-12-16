#!/usr/bin/env python3
"""Independent compact degree-four audit; not the author's 5.4M graph census.
Python 3 + NetworkX (only for isomorphism witness discovery; explicit check).
All linear algebra is exact integer unit-pivot elimination.
"""
from itertools import combinations, combinations_with_replacement, product
from functools import lru_cache
from collections import Counter
import networkx as nx

@lru_cache(None)
def pairs(n): return tuple(combinations(range(n),2))
@lru_cache(None)
def index(n): return {e:i for i,e in enumerate(pairs(n))}
@lru_cache(None)
def full(n): return (1<<len(pairs(n)))-1

def mask(n, edges): return sum(1<<index(n)[tuple(sorted(e))] for e in set(edges))
def edges(n,g): return [e for i,e in enumerate(pairs(n)) if g>>i&1]
def rows(n,g):
    a=[0]*n
    for i,j in edges(n,g): a[i]|=1<<j; a[j]|=1<<i
    return a

def valid_comp(a):
    return all(x.bit_count()<=3 for x in a) and all((x&y).bit_count()<=2 for x,y in combinations(a,2))

def maximal_comp(a):
    for i,j in pairs(8):
        if a[i]>>j&1 or a[i].bit_count()==3 or a[j].bit_count()==3: continue
        a[i]^=1<<j;a[j]^=1<<i
        ok=valid_comp(a)
        a[i]^=1<<j;a[j]^=1<<i
        if ok: return False
    return True

def maximal_normalized():
    out=[]
    for typ in (0,1,3,7):
        fixed=[(0,j) for j in (1,2,3)]+[e for i,e in enumerate(combinations((1,2,3),2)) if typ>>i&1]
        for ms in combinations_with_replacement(range(8),4):
            es=fixed+[(j+1,i+4) for i,m in enumerate(ms) for j in range(3) if m>>j&1]
            h=mask(8,es)
            if not valid_comp(rows(8,h)): continue
            for t in range(64):
                g=h|mask(8,[e for i,e in enumerate(combinations(range(4,8),2)) if t>>i&1])
                a=rows(8,g)
                if valid_comp(a) and maximal_comp(a): out.append(full(8)^g)
    return out

def matching_rows(n,g,k=4):
    adj=rows(n,g)
    def walk(avail,need,terms):
        if need==0:
            yield terms;return
        if avail.bit_count()<2*need:return
        u=(avail&-avail).bit_length()-1
        avail^=1<<u
        yield from walk(avail,need,terms)
        nb=avail&adj[u]
        while nb:
            b=nb&-nb;nb^=b
            v=b.bit_length()-1
            new={s|1<<u:c for s,c in terms.items()}
            new.update({s|b:-c for s,c in terms.items()})
            yield from walk(avail^b,need-1,new)
    yield from walk((1<<n)-1,k,{0:1})

def unit_rank(n,g,stop=None):
    basis={}; pending=[]
    def reduce(r):
        for p,b in basis.items():
            c=r.get(p,0)
            if c:
                for j,v in b.items():
                    y=r.get(j,0)-c*v
                    if y:r[j]=y
                    else:r.pop(j,None)
        return r
    def try_add(r):
        if not r:return True
        p=next((i for i in sorted(r) if abs(r[i])==1),None)
        if p is None:return False
        s=r[p]
        basis[p]={j:v*s for j,v in r.items()};return True
    for row in matching_rows(n,g):
        r=reduce(row)
        if not try_add(r):pending.append(r)
        if stop is not None and len(basis)==stop:return len(basis)
    while pending:
        rem=[]; old=len(basis)
        for r in pending:
            if not try_add(reduce(r)):rem.append(r)
            if stop is not None and len(basis)==stop:return len(basis)
        if len(basis)==old:
            assert not rem, ('unit pivot failure',n,g,len(basis),rem[0])
        pending=rem
    return len(basis)

P=mask(8,[e for e in pairs(8) if e[0]//4==e[1]//4]+[(i,i+4) for i in range(4)])
Q=P|mask(8,[(0,5),(1,4)])
exceptions={P:11,P|mask(8,[(0,5)]):13,Q:13,Q^mask(8,[(0,1)]):13,Q^mask(8,[(0,1),(4,5)]):13}

def iso_witness(n,g,h):
    if g.bit_count()!=h.bit_count():return False
    G=nx.Graph();G.add_nodes_from(range(n));G.add_edges_from(edges(n,g))
    H=nx.Graph();H.add_nodes_from(range(n));H.add_edges_from(edges(n,h))
    it=nx.algorithms.isomorphism.GraphMatcher(G,H).isomorphisms_iter()
    m=next(it,None)
    if m is None:return False
    assert sorted(m)==sorted(m.values())==list(range(n))
    assert mask(n,[(m[i],m[j]) for i,j in edges(n,g)])==h
    return True

def order8():
    minima=maximal_normalized();assert len(minima)==94
    todo=set(minima);seen=set();deficient=Counter();ranks=Counter()
    while todo:
        g=todo.pop()
        if g in seen:continue
        seen.add(g);r=unit_rank(8,g,14);ranks[r]+=1
        if r==14:continue
        types=[h for h,z in exceptions.items() if z==r and iso_witness(8,g,h)]
        assert len(types)==1,(g,r,types)
        deficient[types[0]]+=1
        # All supergraphs of a saturated graph are saturated. Branch only at
        # a deficient node, independently of any precomputed templates.
        todo.update(g|(1<<i) for i in range(28) if not g>>i&1)
    assert set(deficient)==set(exceptions)
    print('order8 normalized minima',len(minima),'tested nodes',len(seen),'ranks',dict(sorted(ranks.items())),'deficient type counts',dict(sorted(deficient.items())),flush=True)
    for g,r in exceptions.items():assert unit_rank(8,g)==r

def splits(n,g):
    for v in range(n):
        ns=[j for j in range(n) if rows(n,g)[v]>>j&1]
        assert 3<=len(ns)<=6
        keep=[e for e in edges(n,g) if v not in e]+[(v,n)]
        triples=list(combinations(ns,3))
        for a,b in product(triples,repeat=2):
            if set(a)|set(b)!=set(ns):continue
            yield mask(n+1,keep+[(v,j) for j in a]+[(n,j) for j in b])

def main():
    order8()
    rook=mask(9,[(i,j) for i,j in pairs(9) if i//3==j//3 or i%3==j%3])
    assert unit_rank(9,rook)==38
    for n,bs,target in [(8,list(exceptions),42),(9,[rook],90)]:
        gs=[h for b in bs for h in splits(n,b)]
        uniq=sorted(set(gs))
        for g in uniq:assert unit_rank(n+1,g,target)==target,(n,g)
        print('split order',n+1,'ordered cases',len(gs),'distinct',len(uniq),'target',target,'all unit rank PASS',flush=True)
if __name__=='__main__':main()
