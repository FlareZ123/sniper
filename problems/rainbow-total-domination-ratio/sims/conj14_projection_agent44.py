#!/usr/bin/env python3
"""Independent exact Conj.14 review and all-proper-subtable obstruction.

No dependency on author/other reviewers' code. Python 3.10+ standard library.
"""
from collections import Counter
from itertools import combinations

ROWS = (
    (0,3,7,15),(0,3,7,16),(0,3,8,15),(0,3,8,16),
    (0,4,9,16),(0,4,10,16),(0,4,11,15),(0,4,12,15),
    (0,5,8,17),(0,5,8,18),(0,6,8,14),
    (1,3,9,16),(1,3,10,16),(1,3,11,15),(1,3,12,15),
    (1,4,9,16),(1,4,10,16),(1,4,11,15),(1,4,12,15),
    (1,5,7,17),(1,5,7,18),(1,5,8,17),(1,5,8,18),
    (1,6,7,13),(1,6,7,14),(1,6,8,13),(1,6,8,14),
    (2,3,7,15),(2,3,7,16),(2,3,8,15),(2,3,8,16),
    (2,4,7,13),(2,4,7,14),(2,4,8,13),(2,4,8,14),
    (2,6,8,13),
)
COLORS = (range(3),range(3,7),range(7,13),range(13,19))
EDGES = ((0,1),(0,2),(3,4),(5,6),(7,8),(9,10),(11,12),
         (13,14),(15,16),(17,18))

def bits(xs):
    return sum(1<<x for x in xs)

T = tuple(bits(row) for row in ROWS)
C = tuple(bits(c) for c in COLORS)
ALL = (1<<19)-1
N = [1<<v for v in range(19)]
for u,v in EDGES:
    N[u] |= 1<<v
    N[v] |= 1<<u

# Closed-neighborhood unions on the full literal graph, used for the
# certificate check, independent of the projection filtering logic.
G = [1<<v for v in range(55)]
for u,v in EDGES+tuple((19+i,v) for i,t in enumerate(ROWS) for v in t):
    G[u] |= 1<<v
    G[v] |= 1<<u

def domination_mask(S,I):
    V = S | (I<<19)
    W = 0
    for v in range(55):
        if V>>v&1:
            W |= G[v]
    return W

def pair_lower(R,i,j):
    """Necessary row count for covering two colors, by bipartite matching."""
    A = [v for v in COLORS[i] if R>>v&1]
    B = [v for v in COLORS[j] if R>>v&1]
    nbr = {a:[b for b in B if any(t>>a&1 and t>>b&1 for t in T)] for a in A}
    match = {}
    def augment(a,seen):
        for b in nbr[a]:
            if b in seen:
                continue
            seen.add(b)
            if b not in match or augment(match[b],seen):
                match[b] = a
                return True
        return False
    for a in A:
        augment(a,set())
    return len(A)+len(B)-len(match)

def grouped_cover(R,r):
    """Every residual vertex in a largest color uses its own representative row."""
    g = max((tuple(v for v in c if R>>v&1) for c in COLORS),key=len)
    opts = [{t&R for t in T if t>>v&1} for v in g]
    opts += [{t&R for t in T}] * (r-len(g))
    states = {0}
    transitions = 0
    for a in opts:
        transitions += len(states)*len(a)
        states = {s|o for s in states for o in a}
    return R in states,transitions

def review():
    assert len(set(ROWS)) == len(ROWS) == 36
    assert all(len(t)==4 and all(v in c for v,c in zip(t,COLORS)) for t in ROWS)
    assert all(any(v in t for t in ROWS) for v in range(19))
    assert all((N[v] & C[i] & ~(1<<v)) for i,c in enumerate(COLORS) for v in c)
    assert sum((n.bit_count()-1) for n in G)//2==154
    assert domination_mask(bits((0,1,2,3,5,7,9,11,13,15,17)),0)==(1<<55)-1
    hist=Counter(); transitions=0; residual=Counter()
    for S in range(1<<19):
        n=S.bit_count()
        if n>10: continue
        budget=10-n
        U=[t for t in T if not t&S]
        if len(U)>budget:
            hist['forced count']+=1; continue
        W=0
        for t in U: W |= t
        for v in range(19):
            if S>>v&1: W |= N[v]
        R=ALL^W
        r=budget-len(U)
        if any((R&c).bit_count()>r for c in C):
            hist['one color']+=1; continue
        if any(pair_lower(R,i,j)>r for i,j in combinations(range(4),2)):
            hist['two colors']+=1; continue
        hist['grouped']+=1
        residual[(n,r)] += 1
        ok,k=grouped_cover(R,r)
        transitions+=k
        assert not ok, (S,R,r)
    assert hist=={'forced count':210000,'one color':140016,'two colors':4406,'grouped':100}
    assert residual=={(4,6):4,(5,5):16,(6,4):48,(8,2):32}
    assert transitions==32244
    print('independent review PASS',dict(hist),'grouped transitions',transitions)

# (deleted row index, selected support mask, selected retained-row mask).
# First 31 witnesses use only support. The last five use only earlier rows.
FORCING = (
    (0,340822,0),(1,314166,0),(2,215734,0),(3,314550,0),
    (4,314670,0),(5,314158,0),(6,340782,0),(7,215854,0),
    (11,308689,0),(12,314321,0),(13,340945,0),(14,216017,0),
    (15,322729,0),(16,314313,0),(17,340937,0),(18,216009,0),
    (19,314201,0),(20,248657,0),(21,340697,0),(22,240337,0),
    (23,248625,0),(24,340793,0),(26,240305,0),(27,340819,0),
    (28,314163,0),(29,340659,0),(30,314579,0),(31,314155,0),
    (32,340779,0),(33,215755,0),(34,340651,0),
    (8,363602,17188257792),(9,168538,17188257792),
    (10,275002,1073741825),(25,379044,4112),(35,150074,1073741825),
)

def deletion_certificate():
    mandatory=0
    full=(1<<55)-1
    for i,S,I in FORCING:
        assert 0<=S<=ALL and 0<=I<(1<<36)
        assert not (mandatory>>i&1)
        assert I&~mandatory==0
        assert S.bit_count()+I.bit_count()==10
        # All vertices other than i must be dominated. In particular
        # the same set remains a dominating set after any further deletion
        # that keeps its selected vertices.
        assert domination_mask(S,I)==full^(1<<(19+i))
        mandatory |= 1<<i
    assert mandatory==(1<<36)-1
    print('all-proper-subtable obstruction PASS: 31 support-only + 5 dependent certificates')

if __name__=='__main__':
    review()
    deletion_certificate()
