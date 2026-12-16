"""Exact finite checks for the balanced binary uniform-scramble companion.
Run: python3 restricted-cuts-and-uniform-orders-agent9.py
Only the standard library is needed.
"""
from itertools import combinations
import random

def subspaces(n, k):
    # unique RREF basis, pivots in increasing order; each nonzero vector
    # represented by a bit at its binary coordinate label
    for piv in combinations(range(n), k):
        free = [(i,j) for i,p in enumerate(piv)
                for j in range(p+1,n) if j not in piv]
        for x in range(1 << len(free)):
            rows = [1 << p for p in piv]
            for i,(r,j) in enumerate(free):
                if (x >> i) & 1:
                    rows[r] |= 1 << j
            span = [0]
            for row in rows:
                span += [v ^ row for v in span]
            yield sum(1 << v for v in span if v)

def bits(x):
    while x:
        a = x & -x
        yield a.bit_length()-1
        x ^= a

def graph(A):
    return [sum(1 << j for j,y in enumerate(A) if not x & y) for x in A]

def component_sizes(mask, adj):
    out=[]
    while mask:
        q=mask & -mask
        seen=q
        mask ^= q
        while q:
            v=(q & -q).bit_length()-1
            q ^= 1 << v
            new=adj[v] & mask
            q |= new
            seen |= new
            mask ^= new
        out.append(seen.bit_count())
    return sorted(out,reverse=True)

def coordinate_pair(k):
    return (sum(1 << i for i in range(1,1 << k)),
            sum(1 << i for i in range(1 << k,1 << (2*k),1 << k)))

def check_k3():
    A=list(subspaces(6,3))
    assert len(A)==len(set(A))==1395
    U,V=coordinate_pair(3)
    C=[x for x in A if x & U and x & V]
    assert len(C)==539
    adj=graph(C)
    rng=random.Random(0)
    left=(1 << len(C))-1
    cl=[]
    while left:
        v=min(bits(left),key=lambda j:((adj[j]&left).bit_count(),rng.random()))
        group=[v]
        left ^= 1 << v
        cand=adj[v] & left
        while cand:
            v=max(bits(cand),key=lambda j:((adj[j]&cand).bit_count(),rng.random()))
            group.append(v)
            left ^= 1 << v
            cand &= adj[v]
        cl.append(group)
    assert sorted(j for g in cl for j in g)==list(range(len(C)))
    assert all(not C[i]&C[j] for g in cl for i,j in combinations(g,2))
    assert len(cl)==113
    print("k=3 cover:",len(cl),"cliques; size distribution",
          {s:sum(len(g)==s for g in cl) for s in range(1,8)})

def check_k2():
    A=list(subspaces(4,2))
    assert len(A)==len(set(A))==35
    adj=graph(A)
    U,V=coordinate_pair(2)
    ii,jj=A.index(U),A.index(V)
    allmask=(1<<len(A))-1
    fixed=(1<<ii)|(1<<jj)
    assert (allmask & ~(adj[ii]|adj[jj]|fixed)).bit_count()==9
    # Each connected component containing the fixed edge occurs by
    # successive adjacent-vertex extension. Only its common nonneighbors
    # may remain, and all their subsets are exhausted.
    comps={fixed}
    levels={}
    for l in range(2,7):
        levels[l]=comps
        if l<6:
            nextcomps=set()
            for comp in comps:
                nb=0
                for v in bits(comp):
                    nb |= adj[v]
                for v in bits(nb & ~comp):
                    nextcomps.add(comp|(1<<v))
            comps=nextcomps
    assert [len(levels[l]) for l in range(2,7)]==[1,24,384,4364,35766]
    for s,target in [(2,7),(3,7),(4,9),(5,9),(6,9)]:
        best=7
        witness=None
        for l in range(2,s+1):
            for comp in levels[l]:
                nb=0
                for v in bits(comp):
                    nb |= adj[v]
                rem=allmask & ~(comp|nb)
                x=rem
                while True:
                    if l+x.bit_count()>best and (
                        not x or max(component_sizes(x,adj))<=s
                    ):
                        best=l+x.bit_count()
                        witness=comp|x
                    if not x:
                        break
                    x=(x-1)&rem
        assert best==target
        if witness is not None:
            assert witness.bit_count()==best
            assert max(component_sizes(witness,adj))<=s
        print("k=2 component cap",s,"maximum",best,
              "witness indices",list(bits(witness)) if witness else "7-point star")

if __name__=="__main__":
    check_k3()
    check_k2()
