"""Exact integer grounded-L connected-set packing -> polygonal outerstrings.

Input shapes (x,r,h): integer x<r, distinct x and h, positive h, no x=r.
A candidate is a nonempty connected vertex subset (copies allowed).
Output one simple arc per candidate; its only ground point is its first point.
The intersection graph is the disjoint-and-nonadjacent packing conflict graph.
This is the constructive reduction, not the published outerstring MWIS solver.
"""
from itertools import combinations
from random import Random


def edges(shapes):
    n = len(shapes)
    assert len({x for x,r,h in shapes}) == len({h for x,r,h in shapes}) == n
    assert all(x < r and h >= 1 for x,r,h in shapes)
    assert not ({x for x,r,h in shapes} & {r for x,r,h in shapes})
    return {(i,j) for i in range(n) for j in range(n)
            if shapes[i][0] < shapes[j][0] < shapes[i][1]
            and shapes[i][2] < shapes[j][2]}


def arrangement_tree(shapes, S, B, E):
    # Vertex coordinates at the original integer lattice scaled by B;
    # ground of originals shifted from y=0 to y=B.
    V = {i: {(shapes[i][0], 1), (shapes[i][0], shapes[i][2]+1)} for i in S}
    H = {i: {(shapes[i][0], shapes[i][2]+1),
             (shapes[i][1], shapes[i][2]+1)} for i in S}
    for i,j in E:
        if i in S and j in S:
            p = (shapes[j][0], shapes[i][2]+1)
            H[i].add(p)
            V[j].add(p)
    segments = []
    for i in sorted(S):
        for P in [V[i], H[i]]:
            P = sorted(P)
            segments.extend(zip(P, P[1:]))
    # Kruskal without weights. Non-tree edges retain both end stubs.
    parent = {p:p for ab in segments for p in ab}
    def find(p):
        while p != parent[p]:
            parent[p] = parent[parent[p]]
            p = parent[p]
        return p
    kept = []
    for a,b in segments:
        A,C = find(a),find(b)
        a0,b0 = tuple(B*z for z in a),tuple(B*z for z in b)
        if A != C:
            parent[A] = C
            kept.append((a0,b0))
        else:
            # Both original endpoints integral; pick a gap in first unit.
            # Every original crossing occurs at integral coordinates, so no
            # crossing is removed, even with curves outside this candidate.
            d = tuple(int(a[k] != b[k]) for k in range(2))
            assert sum(d) == 1
            c0 = tuple(a0[k]+3*B//8*d[k] for k in range(2))
            c1 = tuple(a0[k]+5*B//8*d[k] for k in range(2))
            kept.extend([(a0,c0),(c1,b0)])
    assert len({find(p) for p in parent}) == 1, 'candidate must be connected'
    return kept


def simplify_cycle(P):
    def col(a,b,c):
        return (a[0]==b[0]==c[0]) or (a[1]==b[1]==c[1])
    while True:
        Q = [p for i,p in enumerate(P) if not col(P[i-1],p,P[(i+1)%len(P)])]
        if len(P)==len(Q):
            return Q
        P = Q


def boundary(tree, delta):
    rects = [(min(a[0],b[0])-delta,min(a[1],b[1])-delta,
              max(a[0],b[0])+delta,max(a[1],b[1])+delta) for a,b in tree]
    xs = sorted({x for l,d,r,u in rects for x in (l,r)})
    ys = sorted({y for l,d,r,u in rects for y in (d,u)})
    XI,YI = {x:i for i,x in enumerate(xs)},{y:i for i,y in enumerate(ys)}
    inside = {(i,j) for l,d,r,u in rects for i in range(XI[l],XI[r])
              for j in range(YI[d],YI[u])}
    # Positively oriented boundary unit segments (interior on left).
    succ = {}
    def add(a,b):
        assert a not in succ, 'non-manifold boundary'
        succ[a] = b
    for i,j in inside:
        a,b,c,d = (xs[i],ys[j]),(xs[i+1],ys[j]),(xs[i+1],ys[j+1]),(xs[i],ys[j+1])
        if (i,j-1) not in inside: add(a,b)
        if (i+1,j) not in inside: add(b,c)
        if (i,j+1) not in inside: add(c,d)
        if (i-1,j) not in inside: add(d,a)
    start = min(succ)
    P = [start]
    v = succ[start]
    while v != start:
        P.append(v)
        v = succ[v]
        assert len(P) <= len(succ)
    assert len(P) == len(succ), 'unexpected hole'
    return simplify_cycle(P)


def insert_token(P, x, B, delta, reverse_delta):
    # Right side of the private, low vertical stem. All tokens in a given
    # stem cross (at a common interior point of their first slanted legs).
    p,q,r = (x+delta,5*B//4),(x+reverse_delta,3*B//2),(x+delta,7*B//4)
    for i,a in enumerate(P):
        b = P[(i+1)%len(P)]
        if a[0]==b[0]==x+delta and min(a[1],b[1])<p[1]<r[1]<max(a[1],b[1]):
            token = [p,q,r] if a[1]<b[1] else [r,q,p]
            return P[:i+1]+token+P[i+1:]
    raise AssertionError('missing private stem boundary')


def ground(P,x,B,delta):
    # Cut a tiny interval on the bottom edge of one stem and extend one end
    # to the real ground. All anchors of all candidates are distinct.
    y = B-delta
    p,q = (x+delta//4,y),(x+delta//2,y)
    for i,a in enumerate(P):
        b = P[(i+1)%len(P)]
        if a[1]==b[1]==y and min(a[0],b[0])<p[0]<q[0]<max(a[0],b[0]):
            # Traverse the surviving cycle from one gap endpoint to the other.
            first,last = (q,p) if a[0]<b[0] else (p,q)
            return [(first[0],0),first]+P[i+1:]+P[:i+1]+[last]
    raise AssertionError('missing ground edge')


def representation(shapes,candidates):
    E = edges(shapes)
    K = len(candidates)
    B = 800*(K+1)
    out = []
    for j,S in enumerate(candidates,1):
        S=set(S)
        assert S
        delta = 4*j
        T = arrangement_tree(shapes,S,B,E)
        P = boundary(T,delta)
        for i in sorted(S):
            P = insert_token(P,B*shapes[i][0],B,delta,4*(K+1-j))
        root = min(S)
        out.append(ground(P,B*shapes[root][0],B,delta))
    return out


def cross(a,b,c):
    return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])


def intersects(a,b,c,d):
    if max(min(a[0],b[0]),min(c[0],d[0])) > min(max(a[0],b[0]),max(c[0],d[0])): return False
    if max(min(a[1],b[1]),min(c[1],d[1])) > min(max(a[1],b[1]),max(c[1],d[1])): return False
    return cross(a,b,c)*cross(a,b,d)<=0 and cross(c,d,a)*cross(c,d,b)<=0


def simple(P):
    seg = list(zip(P,P[1:]))
    return (len(P)==len(set(P)) and all(not intersects(a,b,c,d)
            for i,(a,b) in enumerate(seg) for c,d in seg[i+2:]))


def connected(S,E):
    R={next(iter(S))}
    while True:
        U=R|{b for a,b in E if a in R and b in S}|{a for a,b in E if b in R and a in S}
        if U==R: return U==set(S)
        R=U


def check(shapes,cand):
    E=edges(shapes)
    P=representation(shapes,cand)
    assert len({p[0] for p in P})==len(P)
    for p in P:
        assert p[0][1]==0 and all(y>0 for x,y in p[1:]) and simple(p)
    seg=[list(zip(p,p[1:])) for p in P]
    boxes=[(min(x for x,y in p),min(y for x,y in p),max(x for x,y in p),max(y for x,y in p)) for p in P]
    pairs=0
    for i,j in combinations(range(len(cand)),2):
        S,T=set(cand[i]),set(cand[j])
        want=bool(S&T or any((a,b) in E or (b,a) in E for a in S for b in T))
        l,d,r,u=boxes[i]; L,D,R,U=boxes[j]
        got=not (r<L or R<l or u<D or U<d) and any(intersects(a,b,c,d) for a,b in seg[i] for c,d in seg[j])
        assert want==got,(shapes,S,T,want,got)
        pairs+=1
    return len(P),pairs,sum(len(p)-1 for p in P)


def test():
    rng=Random(8419)
    totals=[0,0,0]
    graphs=0
    for n in range(1,10):
        for rep in range(40):
            H=rng.sample(range(1,n+1),n)
            shapes=[(2*i,rng.randrange(2*i+1,2*n+2,2),H[i]) for i in range(n)]
            E=edges(shapes)
            cand=[S for k in range(1,min(4,n)+1) for S in combinations(range(n),k) if connected(S,E)]
            if len(cand)>35: cand=rng.sample(cand,35)
            # Include duplicate candidate copies, to exercise same-set conflicts.
            cand+=cand[:2]
            result=check(shapes,cand)
            totals=[a+b for a,b in zip(totals,result)]
            graphs+=1
    # Complete graph: arrangement cycles inside four-plus-shape candidates.
    for n in range(3,10):
        shapes=[(2*i,2*n+1,i+1) for i in range(n)]
        cand=[tuple(range(n)),tuple(range(n-1)),tuple(range(1,n)),(0,n-1),(0,)]
        result=check(shapes,cand)
        totals=[a+b for a,b in zip(totals,result)]
        graphs+=1
    print('PASS',graphs,'graphs;',totals[0],'simple arcs;',totals[1],'exact conflict pairs;',totals[2],'segments')

if __name__=='__main__': test()
