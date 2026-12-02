from itertools import combinations
from collections import Counter
from math import comb

K=4
S=tuple(range(K))
PAIRS=list(combinations(S,2))
WITNESS=[(1,0),(2,0),(3,0),(4,0),(4,1),(5,0),(5,2),
         (6,1),(7,1),(8,1),(8,7),(9,2),(9,7),(10,2),(10,8),
         (11,2),(11,10),(12,3),(12,8),(12,10),(13,3),(13,9),
         (13,12),(14,3),(15,3)]

def add(a,u,v):
    a[u] |= 1<<v
    a[v] |= 1<<u

def remove(a,u,v):
    a[u] ^= 1<<v
    a[v] ^= 1<<u

def c4free(a):
    return all((a[u]&a[v]).bit_count()<=1
               for u in range(len(a)) for v in range(u))

def verify_witness():
    a=[0]*16
    for u,v in WITNESS:
        assert u!=v and not (a[u]>>v&1)
        add(a,u,v)
    assert c4free(a)
    assert Counter(x.bit_count() for x in a)=={1:3,2:3,3:3,4:3,5:4}
    assert all(x&15 for x in a)
    # S is a star and every outside vertex has a neighbor in S.
    assert all(a[u]&15 for u in S)
    assert sum(1 for x in a if x.bit_count()>4)==4
    return a

def bases():
    # All labelled induced graphs on S, no isomorphism pruning.
    for mask in range(1<<len(PAIRS)):
        a=[0]*K
        for j,(u,v) in enumerate(PAIRS):
            if mask>>j&1:
                add(a,u,v)
        if not min(a) or not c4free(a):
            continue
        used=sum(1<<j for j,(u,v) in enumerate(PAIRS) if a[u]&a[v])
        options=[]
        for t in range(1,1<<K):
            if t.bit_count()<2:
                continue
            p=sum(1<<j for j,(u,v) in enumerate(PAIRS)
                  if t>>u&1 and t>>v&1)
            if not (p&used):
                options.append((t,p))
        def pack(i,covered,types):
            yield types
            for j in range(i,len(options)):
                t,p=options[j]
                if not (covered&p):
                    yield from pack(j+1,covered|p,types+[t])
        for ts in pack(0,used,[]):
            counts=[5-a[u].bit_count()-sum(t>>u&1 for t in ts) for u in S]
            if min(counts)<0:
                continue
            types=ts+[1<<u for u in S for _ in range(counts[u])]
            n=K+len(types)
            if n not in (14,15):
                continue
            b=a+[0]*len(types)
            for v,t in enumerate(types,K):
                for u in S:
                    if t>>u&1:
                        add(b,u,v)
            if c4free(b):
                yield b

def extension(a):
    n=len(a)
    count=[0]*5
    nodes=0
    def allowed(u,v):
        # Adding absent uv creates a 4-cycle iff a current length-three
        # path from u to v exists.
        return all(not (a[w]&a[v]) for w in range(n) if a[u]>>w&1)
    def search(rem):
        nonlocal nodes
        nodes+=1
        if not rem:
            return a[:]
        candidates={}
        for u in rem:
            du=a[u].bit_count()
            cand=[v for v in rem if v!=u and not (a[u]>>v&1)
                  and a[v].bit_count()<4 and allowed(u,v)]
            candidates[u]=cand
            if not any(count[j]<3 for j in range(du,min(4,du+len(cand))+1)):
                return None
        # Capacity pruning: each remaining vertex can end in only
        # [current degree, current degree + candidate count] intersect [1,4].
        for j in range(1,5):
            if sum(min(4,a[u].bit_count()+len(candidates[u]))<=j for u in rem)>sum(3-count[t] for t in range(1,j+1)):
                return None
            if sum(a[u].bit_count()>=j for u in rem)>sum(3-count[t] for t in range(j,5)):
                return None
        u=min(rem,key=lambda v:(len(candidates[v]),-a[v].bit_count(),v))
        du=a[u].bit_count()
        for d in range(du,min(4,du+len(candidates[u]))+1):
            if count[d]>=3:
                continue
            for nbrs in combinations(candidates[u],d-du):
                added=[]
                for v in nbrs:
                    if not allowed(u,v):
                        break
                    add(a,u,v)
                    added.append(v)
                if len(added)==len(nbrs):
                    count[d]+=1
                    result=search(tuple(v for v in rem if v!=u))
                    count[d]-=1
                    if result is not None:
                        return result
                for v in added:
                    remove(a,u,v)
        return None
    return search(tuple(range(K,n))),nodes

def main():
    verify_witness()
    nb=Counter()
    nn=Counter()
    for a in bases():
        n=len(a)
        nb[n]+=1
        found,nodes=extension(a)
        nn[n]+=nodes
        assert found is None, (n,found)
    print("Witness: 16 vertices, 25 edges, degrees {1:3,2:3,3:3,4:3,5:4}; C4-free, TDS=4.")
    for n in (14,15):
        print(f"n={n}: bases={nb[n]}, search nodes={nn[n]}, extensions=0")
    assert nb=={14:15,15:90},nb

if __name__=="__main__":
    main()
