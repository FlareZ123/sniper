from functools import lru_cache
from collections import Counter
from hashlib import sha256
# Independently transcribed from the 55-vertex manuscript's table.
ROWS = (
(0,3,7,15),(0,3,7,16),(0,3,8,15),(0,3,8,16),
(0,4,9,16),(0,4,10,16),(0,4,11,15),(0,4,12,15),
(0,5,8,17),(0,5,8,18),(0,6,8,14),
(1,3,9,16),(1,3,10,16),(1,3,11,15),(1,3,12,15),
(1,4,9,16),(1,4,10,16),(1,4,11,15),(1,4,12,15),
(1,5,7,17),(1,5,7,18),(1,5,8,17),(1,5,8,18),
(1,6,7,13),(1,6,7,14),(1,6,8,13),(1,6,8,14),
(2,3,7,15),(2,3,7,16),(2,3,8,15),(2,3,8,16),
(2,4,7,13),(2,4,7,14),(2,4,8,13),(2,4,8,14),(2,6,8,13))
SUPPORT_EDGES=((0,1),(0,2),(3,4),(5,6),(7,8),(9,10),(11,12),(13,14),(15,16),(17,18))
N=19+len(ROWS)
EDGES=tuple(sorted(SUPPORT_EDGES+tuple((u,19+i) for i,t in enumerate(ROWS) for u in t)))
assert N==55 and len(EDGES)==len(set(EDGES))==154
assert len(set(ROWS))==36
assert all(0<=a<b<N for a,b in EDGES)
ALL=(1<<N)-1
closed=[1<<i for i in range(N)]
for a,b in EDGES:
    closed[a]|=1<<b
    closed[b]|=1<<a

def bits(x):
    while x:
        l=x&-x
        yield l.bit_length()-1
        x^=l

def cover(s):
    ret=0
    for v in s: ret|=closed[v]
    return ret

# Direct ordinary domination, not a split into support/independent sets.
# Cover all vertices by closed neighborhoods with at most k picks.
# Branch on an uncovered vertex, using every possible closed-neighborhood
# center. A dominated vertex can still be selected as a center.
# Disjoint-center-set packing gives a rigorous lower bound.
stat=Counter()
@lru_cache(None)
def search(uncovered,k):
    stat['states']+=1
    if not uncovered: return ()
    if k==0: return None
    # Maximum possible new coverage by any center.
    maxgain=max((uncovered&c).bit_count() for c in closed)
    if uncovered.bit_count()>k*maxgain:
        stat['count_bound']+=1; return None
    # Greedy packing of undominated vertices with pairwise disjoint sets
    # of potential centers. Every chosen center covers at most one member.
    us=sorted(bits(uncovered),key=lambda v:closed[v].bit_count())
    used=0; pack=0
    for v in us:
        if not (closed[v]&used):
            used|=closed[v];pack+=1
    if pack>k:
        stat['packing_bound']+=1;return None
    # Choose the smallest candidate domain after removing dominated choices.
    # If two centers cover nested subsets of the *current* uncovered set,
    # the larger choice suffices (the same unit cost).
    best=None
    for v in us:
        options=[]
        for a in bits(closed[v]):
            gain=closed[a]&uncovered
            if any(gain&~g==0 for _,g in options):continue
            options=[(b,g) for b,g in options if g&~gain]
            options.append((a,gain))
        if best is None or len(options)<len(best):
            best=options
        if len(best)==1:break
    for a,gain in sorted(best,key=lambda t:t[1].bit_count(),reverse=True):
        stat['branches']+=1
        result=search(uncovered&~gain,k-1)
        if result is not None:return (a,)+result
    return None

if __name__=='__main__':
    assert cover([0,1,2,3,5,7,9,11,13,15,17])==ALL
    colors=[1]*3+[2]*4+[3]*6+[4]*6+[0]*36
    for v,c in enumerate(colors):
        nbr=list(bits(closed[v]&~(1<<v)))
        if c: assert any(colors[u]==c for u in nbr)
        else: assert set(colors[u] for u in nbr)=={1,2,3,4}
    seen=1
    while True:
        new=cover(bits(seen))
        if new==seen:break
        seen=new
    assert seen==ALL
    assert search(ALL,10) is None
    print('graph',N,len(EDGES), 'label weight',sum(bool(c) for c in colors))
    print('edge_sha256',sha256(repr(EDGES).encode()).hexdigest())
    print('no 10-cover',dict(stat),search.cache_info())
