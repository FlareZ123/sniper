"""Exact combinatorial diagnostics for the safe one-way dependency families."""
from itertools import combinations


def construct(k, compact=False, vertical=True):
    assert k >= (4 if compact else 3)
    p = k
    a, b = 0, lambda i: i+1
    start = k+1 if compact else k+2
    pairs = {ij: start+j for j, ij in enumerate(combinations(range(k+1), 2))}
    singles = [(a,p)] + [(b(i), i if i else p) for i in range(k)]
    singles += [(r,c) for ij,r in pairs.items() for c in ij]
    doubles = [((a,i),(b(i),(i+1)%k)) for i in range(k)]
    if compact:
        d = pairs[(2,3) if vertical else (0,2)]
    else:
        d = k+1
        singles += [(d, 2 if vertical else 0)]
    doubles += [((b(0),0),(d,0 if vertical else (3 if compact else 2)))]
    return start+len(pairs), k+1, singles, doubles


def deg(e):
    (r,c),(s,d) = e
    return r==s or c==d


def cross(e):
    (r,c),(s,d) = e
    return (r,d),(s,c)


def verify(k,compact,vertical):
    m,n,singles,doubles=construct(k,compact,vertical)
    edges=[(s,) for s in singles]+doubles
    owner={c:i for i,e in enumerate(edges) for c in e}
    assert len(owner)==len(singles)+2*len(doubles)
    assert all(0<=r<m and 0<=c<n for r,c in owner)
    single=set(singles)
    seen=set()
    for r in range(m):
        cols=[c for c in range(n) if (r,c) in single]
        for pair in combinations(cols,2):
            assert pair not in seen
            seen.add(pair)
    assert len(single)==m+n*(n-1)//2
    ns=len(singles)
    # W2' and dependency digraph on nondegenerate edges.
    arcs=set()
    for i,e in enumerate(doubles):
        if deg(e): continue
        x,y=cross(e)
        assert not(x in single and y in single)
        if x in owner and y in owner:
            for z in (x,y):
                j=owner[z]-ns
                if j>=0 and not deg(doubles[j]):
                    arcs.add((i,j))
    expected={(i,(i+1)%k) for i in range(k)}
    if not vertical: expected.add((0,k))
    assert arcs==expected,(k,compact,vertical,arcs^expected)
    # W3: a vertex-disjoint pair has a vacant crossing.
    for i,e in enumerate(edges):
        if i<ns: continue
        er={r for r,c in e}; ec={c for r,c in e}
        for j,f in enumerate(edges):
            if i==j: continue
            fr={r for r,c in f}; fc={c for r,c in f}
            if er&fr or ec&fc: continue
            assert any((r,c) not in owner for r in er for c in fc) or any((r,c) not in owner for r in fr for c in ec),(k,compact,vertical,e,f)
    # Gram-resolution closure. Singletons are already fixed.
    solved=set(range(ns))
    def zero(a,b):
        (r,c),(s,d)=a,b
        return r==s or c==d or (r,d) not in owner or (s,c) not in owner
    while True:
        prev=len(solved)
        for i,e in enumerate(edges[ns:],ns):
            if i in solved: continue
            x,y=cross(e)
            if deg(e) or x not in owner or y not in owner:
                solved.add(i); continue
            ox,oy=owner[x],owner[y]
            if ox==oy:
                # Complementary nondegenerate pairs: both must have equal halves.
                solved.update((i,ox)); continue
            rx=edges[ox] if ox in solved else (x,)
            ry=edges[oy] if oy in solved else (y,)
            if any(zero(u,v) for u in rx for v in ry): solved.add(i)
        if len(solved)==prev: break
    assert len(solved)==len(edges),(k,compact,vertical)
    return len(edges)

if __name__=='__main__':
    tests=0
    for k in range(3,41):
        for compact in (False,True):
            if compact and k==3: continue
            for vertical in (False,True):
                verify(k,compact,vertical);tests+=1
    print(f'{tests} exact combinatorial certificates passed (k=3..40)')
    for k in (3,4,10,40):
        print(k,verify(k,k>=4,True))
