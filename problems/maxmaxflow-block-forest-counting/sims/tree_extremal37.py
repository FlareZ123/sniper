#!/usr/bin/env python3
"""Independent exact hull census for 3/4-root tree extrema (stdlib only).

Enumerates every partition induced by cutting a spanning tree, then deduplicates
terminal partitions and counts minimal-hull edge length from cut bitsets. Also
independently tests direct terminal-label enumeration and hull intersection on
small examples. The analytic proof establishes the unbounded parameter range.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations, product
from math import isqrt


def compositions(n, k):
    if k == 1:
        yield (n,)
    else:
        for a in range(n + 1):
            for b in compositions(n - a, k - 1):
                yield (a,) + b


def make_tree(r, core_edges, arm_marks, marked_junctions=()):
    # Roots are vertices 0..r-1; the listed core has all vertices at its ends.
    edges, marks = [], list(marked_junctions)
    n = 1 + max(max(e) for e in core_edges)
    for (u, v), k in zip(core_edges, arm_marks):
        for _ in range(k):
            edges.append((u, n))
            u = n
            marks.append(n)
            n += 1
        edges.append((u, v))
    return n, edges, tuple(range(r)), tuple(marks)


def tree_data(tree):
    n, edges, roots, marks = tree
    adj = [[] for _ in range(n)]
    for i, (u, v) in enumerate(edges):
        adj[u].append((v, i)); adj[v].append((u, i))
    terminals = roots + marks
    t = len(terminals)
    term_bit = {v: 1 << i for i, v in enumerate(terminals)}
    side = [0] * len(edges)
    def dfs(v, parent):
        mask = term_bit.get(v, 0)
        for u, i in adj[v]:
            if u != parent:
                sub = dfs(u, v)
                side[i] = sub
                mask |= sub
        return mask
    assert dfs(0, -1) == (1 << t) - 1
    return adj, terminals, side


def census(tree):
    """For each number j of root groups, count feasible partitions by hull size."""
    _, edges, roots, marks = tree
    _, terminals, side = tree_data(tree)
    r, t = len(roots), len(terminals)
    full = (1 << t) - 1
    rootmask = (1 << r) - 1
    answer = []
    for j in range(1, r + 1):
        partitions = set()
        for cuts in combinations(side, j - 1):
            blocks = [full]
            for cut in cuts:
                blocks = [part for b in blocks for part in (b & cut, b & ~cut) if part]
            if len(blocks) != j or any(not (b & rootmask) for b in blocks):
                continue
            partitions.add(tuple(sorted(blocks)))
        hist = Counter()
        for blocks in partitions:
            h = sum(any(b & a and b & ~a for b in blocks) for a in side)
            hist[h] += 1
        answer.append(hist)
    return answer


def set_partitions(xs):
    if not xs:
        yield ()
    else:
        a, *tail = xs
        for p in set_partitions(tail):
            yield ((a,),) + p
            for i in range(len(p)):
                yield p[:i] + ((a,) + p[i],) + p[i+1:]


def direct_census(tree):
    """Independent direct mark labels and explicit vertex-path hulls."""
    n, edges, roots, marks = tree
    adj, _, _ = tree_data(tree)
    paths = {}
    def walk(v, parent, mask, u):
        mask |= 1 << v
        paths[u, v] = mask
        for w, _ in adj[v]:
            if w != parent:
                walk(w, v, mask, u)
    for u in roots + marks:
        walk(u, -1, 0, u)
    out = [Counter() for _ in roots]
    for rp in set_partitions(list(roots)):
        j = len(rp)
        for labels in product(range(j), repeat=len(marks)):
            groups = [list(g) for g in rp]
            for v, label in zip(marks, labels):
                groups[label].append(v)
            seen = 0
            for g in groups:
                hull = 0
                for v in g:
                    hull |= paths[g[0], v]
                if seen & hull:
                    break
                seen |= hull
            else:
                out[j-1][seen.bit_count() - j] += 1
    return out


def tripod(n):
    a,b,c = n
    N = a+b+c
    return 2*N+a*b+a*c+b*c


def four_formula(n):
    a,b,c,d,e = n
    s,t = a+b,c+d
    U,V = s+2,t+2
    exact = (e+3)*U*V-3*(U+V)+U*c*d+V*a*b+(e==0)
    three = 2+4*e+2*(s+t)+e*(s+t)+a*b+c*d+U*V
    two = sum(n)+5
    return (1,two,three,exact)


def balanced_four(x, e):
    N=x-e;s=N//2;t=N-s
    return (s//2,s-s//2,t//2,t-t//2,e)


def f4(x,e,star):
    z=four_formula(balanced_four(x,e))
    return sum(z) if star else z[-1]


def root_candidates(x, j, star):
    # For e>=1, use forward difference of the cubic in k, N=4k+j.
    # Derive it from four exact evaluations, rather than a stored coefficient table.
    K=(x-1-j)//4
    if K<0:return []
    def F(k):
        return f4(x,x-(4*k+j),star)
    if K<3:return list(range(K+1))
    d0=F(1)-F(0);d1=F(2)-F(1);d2=F(3)-F(2)
    A=(d2-2*d1+d0)//2;B=d1-d0-A;C=d0
    assert A==-36
    # Delta quadratic concave; evaluate endpoint and near rightmost root.
    # integer sqrt of discriminant gives candidate within 1 of root.
    disc=B*B-4*A*C
    ks={0,K}
    if disc>=0:
        approx=(B+isqrt(disc))//(-2*A)
        for q in range(approx-1,approx+4):
            ks.add(max(0,min(K,q)))
    return sorted(ks)


def best4(x,star):
    candidates={0} # e=0 exceptional delta
    for j in range(4):
        for k in root_candidates(x,j,star):
            candidates.add(x-4*k-j)
    return max(f4(x,e,star) for e in candidates)


def hvalue(hist,b):
    return sum(Fraction(c)*b**l for l,c in hist.items())


def weighted3(x,b,star):
    A=1+2*x+x*x//3
    U=1+b*(A-1)
    if star:U+=(x+3)*b*b+b**3
    if x:
        M=1+2*x+(x-1)**2//3
        if star:M+=(x+2)*b+b*b
    else:
        M=1+2*b+b*b if star else 1
    return b**x*max(U,M)


def main():
    trip=((0,3),(1,3),(2,3))
    path=((0,1),(1,2))
    quartet=((0,4),(1,4),(2,5),(3,5),(4,5))
    qs=(Fraction(1,9),Fraction(1,2),Fraction(3,4),Fraction(9,10),Fraction(1))
    tripcases=directcases=quadc=0
    # Exact weighted histogram checks for all normal 3-root types.
    for x in range(10):
        hs=[]
        for n in compositions(x,3):
            tree=make_tree(3,trip,n)
            h=census(tree)
            assert h[0]=={x+3:1}
            assert h[1]=={x+2:x+3}
            assert h[2]==Counter({x:1,x+1:tripod(n)})
            hs.append(h);tripcases+=1
            if x<=4:assert h==direct_census(tree);directcases+=1
        if x:
            for n in compositions(x-1,3):
                tree=make_tree(3,trip,n,(3,))
                h=census(tree)
                assert h==[Counter({x+2:1}),Counter({x+1:x+2}),Counter({x:3+tripod(n)})]
                hs.append(h);tripcases+=1
                if x<=4:assert h==direct_census(tree);directcases+=1
        for n in compositions(x,2):
            tree=make_tree(3,path,n)
            h=census(tree)
            assert h==[Counter({x+2:1}),Counter({x+1:x+2}),Counter({x:(n[0]+1)*(n[1]+1)})]
            hs.append(h);tripcases+=1
            if x<=4:assert h==direct_census(tree);directcases+=1
        for b in qs:
            for star in (False,True):
                maximum=max(sum(hvalue(hj,b) for hj in (h if star else h[-1:])) for h in hs)
                assert maximum==weighted3(x,b,star),(x,b,star,maximum,weighted3(x,b,star))
    # Unmarked quartet formula and complete finite small critical maxima,
    # including every assignment of the two junctions as marked/unmarked.
    for x in range(9):
        maxbf=maxstar=0
        for m in ((),(4,),(5,),(4,5)):
            if len(m)>x:continue
            for n in compositions(x-len(m),5):
                tree=make_tree(4,quartet,n,m)
                h=census(tree)
                cnt=tuple(sum(hj.values()) for hj in h)
                if not m:assert cnt==four_formula(n),(n,cnt,four_formula(n))
                if x<=3:assert h==direct_census(tree);directcases+=1
                maxbf=max(maxbf,cnt[-1]);maxstar=max(maxstar,sum(cnt));quadc+=1
        assert maxbf==best4(x,False),(x,maxbf,best4(x,False))
        assert maxstar==best4(x,True),(x,maxstar,best4(x,True))
        print('r4',x,maxbf,maxstar)
    # Independently scan every central-arm length through x=1000, and compare
    # the constant-sized candidate procedure. No role in the all-x proof.
    for x in range(1001):
        for star in (False,True):
            assert best4(x,star)==max(f4(x,e,star) for e in range(x+1))
    print('PASS',tripcases,'three-root trees;',quadc,'quartet trees;',directcases,'direct label crosschecks; 2002 exact integer central-length comparisons')

if __name__=='__main__':main()
