#!/usr/bin/env python3
"""Independent exhaustive classification, Python 3 standard library only.

Enumerates sorted A-to-B rows (no B symmetry reduction), excludes any
alternative 3-colouring by covering all alternatives with C-neighbourhoods,
then identifies isomorphisms by a degree-pruned general graph bijection.
"""
from itertools import combinations_with_replacement, product


def neighbours(rows, a, b, ns):
    n = a + b + len(ns)
    g = [set() for _ in range(n)]
    def add(i, j):
        g[i].add(j)
        g[j].add(i)
    for i, row in enumerate(rows):
        for j in range(b):
            if row >> j & 1:
                add(i, a + j)
    for i, mask in enumerate(ns, a+b):
        for j in range(a+b):
            if mask >> j & 1:
                add(i, j)
    return g


def connected(g):
    seen = {0}
    todo = [0]
    while todo:
        for v in g[todo.pop()] - seen:
            seen.add(v)
            todo.append(v)
    return len(seen) == len(g)


def isomorphic(g, h):
    # No assumption that the colour class labels are preserved.
    if len(g) != len(h):
        return False
    def signatures(G):
        return [(len(ns), tuple(sorted(len(G[v]) for v in ns))) for ns in G]
    sg, sh = signatures(g), signatures(h)
    if sorted(sg) != sorted(sh):
        return False
    targets = [[j for j in range(len(h)) if sh[j] == s] for s in sg]
    order = sorted(range(len(g)), key=lambda i: (len(targets[i]), -len(g[i])))
    assigned = {}
    used = set()
    def search(k):
        if k == len(g):
            return True
        i = order[k]
        for j in targets[i]:
            if j in used or any((u in g[i]) != (v in h[j]) for u,v in assigned.items()):
                continue
            assigned[i] = j
            used.add(j)
            if search(k+1):
                return True
            used.remove(j)
            del assigned[i]
        return False
    return search(0)


def classify(a,b,c):
    base_count = candidate_count = 0
    representatives = []
    allA = (1 << a)-1
    allB = (1 << b)-1
    full = (1 << (a+b))-1
    # Every A,B vertex must have a neighbour on the opposite side and C.
    # A full row/column makes a triangle with any such C neighbour.
    for rows in combinations_with_replacement(range(1, allB), a):
        cols = [sum((1<<i) for i in range(a) if rows[i]>>j&1) for j in range(b)]
        if any(col in (0,allA) for col in cols):
            continue
        if not connected(neighbours(rows,a,b,())):
            continue
        base_count += 1
        # All assignments of A with first colour fixed to 0; all compatible
        # assignments of B. Two original bipartite assignments are omitted.
        alternatives = []
        for ca_tail in product(range(3), repeat=a-1):
            ca = (0,) + ca_tail
            choices = [tuple(k for k in range(3) if all(ca[i] != k for i in range(a) if col>>i&1)) for col in cols]
            for cb in product(*choices):
                if ca == (0,)*a and (cb == (1,)*b or cb == (2,)*b):
                    continue
                colour_sets = tuple(sum(1<<i for i,col in enumerate(ca+cb) if col==k) for k in range(3))
                alternatives.append(colour_sets)
        target = (1<<len(alternatives))-1
        # Each independent neighbourhood has a nonempty A and B part.
        types = []
        blocked = []
        for x in range(1,allA+1):
            for y in range(1,allB+1):
                if any(rows[i]&y for i in range(a) if x>>i&1):
                    continue
                mask = x | (y<<a)
                types.append(mask)
                blocked.append(sum(1<<i for i,cs in enumerate(alternatives) if all(mask&s for s in cs)))
        suffix = [0]*(len(types)+1)
        suffix_vertex = [0]*(len(types)+1)
        for i in range(len(types)-1,-1,-1):
            suffix[i] = suffix[i+1] | blocked[i]
            suffix_vertex[i] = suffix_vertex[i+1] | types[i]
        def search(start, chosen, ruled_out, covered):
            nonlocal candidate_count
            if len(chosen)==c:
                if ruled_out==target and covered==full:
                    candidate_count += 1
                    g = neighbours(rows,a,b,chosen)
                    if not any(isomorphic(g,h) for h,_,_ in representatives):
                        representatives.append((g,rows,tuple(chosen)))
                return
            if (ruled_out | suffix[start]) != target or (covered | suffix_vertex[start]) != full:
                return
            for i in range(start,len(types)):
                search(i,chosen+(types[i],),ruled_out|blocked[i],covered|types[i])
        search(0,(),0,0)
    print((a,b,c),'bases',base_count,'unique representatives before iso',candidate_count,'classes',len(representatives),flush=True)
    for g,rows,ns in representatives:
        print(' edges',sum(map(len,g))//2,'rows',rows,'C masks',ns,flush=True)
    return representatives


if __name__ == '__main__':
    import sys
    if len(sys.argv)>1:
        classify(*map(int,sys.argv[1:]))
    else:
        for n in range(9,13):
            for a in range(3,n//3+1):
                for b in range(a,(n-a)//2+1):
                    result = classify(a,b,n-a-b)
                    assert len(result) == (3 if (a,b,n-a-b)==(4,4,4) else 0)
        # Figure 1 of arXiv:2001.08801v2, page 5. Top row 0..3;
        # inner upper pair 4,5, inner lower pair 6,7; bottom row 8..11.
        solid = [(0,1),(1,2),(2,3),(8,9),(9,10),(10,11),(0,3),(8,11),
                 (0,8),(4,6),(5,7),(8,4),(4,1),(6,9),(9,2),(2,5),(5,11),
                 (7,3),(7,10),(1,10),(4,7),(6,5)]
        images = []
        for extra in [[],[(0,6)],[(6,3)]]:
            g = [set() for _ in range(12)]
            for u,v in solid+extra:
                g[u].add(v)
                g[v].add(u)
            matches = [i for i,(h,_,_) in enumerate(result) if isomorphic(g,h)]
            assert len(matches)==1
            images.extend(matches)
            print('Figure 1',extra,'class index',matches[0],flush=True)
        assert len(set(images))==3
