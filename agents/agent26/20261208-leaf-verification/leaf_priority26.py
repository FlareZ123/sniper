#!/usr/bin/env python3
"""Independent priority check for Bela-Favacchio-Tran, Example 5.3.
Graph edges transcribed from the published DOI HTML.  Feasibility by
vertex-list multicoloring (not pair-sum independent-set enumeration).
"""
from functools import lru_cache
from itertools import combinations
E=((1,2),(1,9),(1,12),(2,3),(2,6),(2,10),(3,4),(3,7),(3,11),(4,8),(4,9),(4,12),(5,6),(5,8),(5,9),(6,7),(6,10),(7,8),(7,11),(8,12),(9,10),(10,11),(11,12))
E=tuple((a-1,b-1) for a,b in E)
N=12
ADJ=[set() for _ in range(N)]
for a,b in E: ADJ[a].add(b); ADJ[b].add(a)

@lru_cache(None)
def colorable(s, d):
    """Assign exactly d_i of s colors to each vertex, disjoint on each edge."""
    if any(d[i]+d[j]>s for i,j in E): return False
    choices={k:tuple(sum(1<<c for c in C) for C in combinations(range(s),k)) for k in range(s+1)}
    used=[-1]*N
    full=(1<<s)-1
    def go(left, active):
        if not left: return True
        best=None
        # All colors not yet used are symmetric; only first unused colors needed.
        for i in left:
            blocked=0
            for j in ADJ[i]:
                if used[j]>=0: blocked |= used[j]
            avail=full^blocked
            opts=[]
            for m in choices[d[i]]:
                if m&blocked: continue
                new=m&~active
                unused=full&~active
                if new and new != sum(1<<c for c in [c for c in range(s) if (unused>>c)&1][:new.bit_count()]): continue
                opts.append(m)
            if not opts: return False
            key=(len(opts),-len(ADJ[i]),-d[i],i)
            if best is None or key<best[0]: best=(key,i,opts)
        _,i,opts=best
        rest=tuple(j for j in left if j!=i)
        for m in opts:
            used[i]=m
            if go(rest,active|m): used[i]=-1; return True
        used[i]=-1
        return False
    return go(tuple(range(N)),0)

# For a full maximal socle, all demands are positive and each proper edge
# inequality must hold: decreasing a coordinate outside the edge cannot fix it.
def positive_edge_feasible(s):
    d=[0]*N
    order=sorted(range(N),key=lambda i:(-len(ADJ[i]),i))
    def go(k):
        if k==N: yield tuple(d); return
        i=order[k]
        cap=min([s-1]+[s-d[j] for j in ADJ[i] if d[j]])
        for v in range(1,cap+1):
            d[i]=v
            yield from go(k+1)
        d[i]=0
    yield from go(0)

for s in range(1,5):
    tested=bad=0; socles=[]
    for d in positive_edge_feasible(s):
        tested+=1
        if colorable(s,d): continue
        bad+=1
        if all(colorable(s, d[:i]+(d[i]-1,)+d[i+1:]) for i in range(N)):
            socles.append(d)
    print('B',s,'tested',tested,'noncolorable',bad,'max-socles',len(socles),flush=True)
    assert not socles
print('PASS: no full maximal socle in B^1,...,B^4')
