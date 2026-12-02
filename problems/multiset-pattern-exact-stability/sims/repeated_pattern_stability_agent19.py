"""Finite diagnostics for the symbolic repeated-letter theorem.
Enumerate equal-multiplicity patterns and classify every overlap.
No finite-range assumption in the proof.
"""
from collections import Counter
from itertools import combinations


def standard(w):
    m={x:i for i,x in enumerate(sorted(set(w)))}
    return tuple(m[x] for x in w)


def overlap_type(p,d,q):
    if standard(p[d:]) != standard(p[:-d]): return None
    c=Counter(p[d:])
    if all(v==q for v in c.values()): return 'F'
    if len(c)==len(set(p)) and len(set(c.values()))==1: return 'P'
    return 'N'


def pair_word(p,d):
    m=len(set(p)); k=len(p)
    # Merge rank classes in the common positions, other classes stay distinct.
    a=list(range(m)); b=list(range(m,2*m))
    for i in range(k-d): b[p[i]]=a[p[d+i]]
    nodes=set(a+b); adj={v:set() for v in nodes}
    for chain in (a,b):
        for u,v in zip(chain,chain[1:]): adj[u].add(v)
    shared=set(a)&set(b)
    ranks={}
    while adj:
        v=min(set(adj)-set().union(*adj.values()))
        ranks[v]=len(ranks); adj.pop(v)
    w=tuple(ranks[a[v]] for v in p)+tuple(ranks[b[v]] for v in p[k-d:])
    return w,{ranks[v] for v in shared}


def patterns(m,q):
    k=m*q; p=[-1]*k
    def fill(a,left):
        if a==m-1:
            for i in left:p[i]=a
            yield tuple(p);return
        for chosen in combinations(left,q):
            for i in chosen:p[i]=a
            yield from fill(a+1,tuple(i for i in left if i not in chosen))
    return fill(0,tuple(range(k)))


def main():
    total=0
    for m,q in [(2,2),(2,3),(2,4),(2,5),(2,6),(3,2),(3,3),(3,4),(4,2),(5,2)]:
        n=0
        for p in patterns(m,q):
            k=len(p); types={d:overlap_type(p,d,q) for d in range(1,k)}
            assert not ('F' in types.values() and 'P' in types.values())
            d=min(d for d,t in types.items() if t=='N')
            assert not any(types[a] is not None and types[d-a] is not None for a in range(1,d))
            w,shared=pair_word(p,d)
            occ=[i for i in range(d+1) if standard(w[i:i+k])==p]
            assert occ==[0,d]
            weights=Counter(w); assert len(set(weights.values()))>1
            assert any(weights[i]>q and any(weights[j]!=weights[i] for j in weights) for i in shared)
            n+=1
        total+=n; print('m,q',m,q,'checked',n,flush=True)
    print('PASS',total,'equal-multiplicity patterns')


if __name__=='__main__':main()
