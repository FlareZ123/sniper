#!/usr/bin/env python3
"""Exact checks for the independent-variables and fixed-tree-degree theorem.

The infinite proof is analytic; these are finite cross-checks, not its basis.
Run with Python 3 and SymPy (for exact Sturm counts), from this directory.
"""
from collections import defaultdict
from functools import lru_cache
from itertools import permutations, product
from random import Random
import sympy as sp
from four_runs_verify import add, trim


def times_t(p):
    return [0]+p if p != [0] else [0]


def scale(p,c):
    return trim([c*x for x in p])


def total(polys):
    ans = [0]
    for p in polys:
        ans = add(ans,p)
    return ans


def compare_rows(A,D,cuts):
    """For a cut c, prior indices [0,c) lie below the new value."""
    C = [add(a,d) for a,d in zip(A,D)]
    E = [add(times_t(a),d) for a,d in zip(A,D)]
    pref = [[0]]
    for p in C: pref.append(add(pref[-1],p))
    suff = [[0]]
    for p in reversed(E): suff.append(add(suff[-1],p))
    return [(pref[c],suff[len(E)-c]) for c in cuts]


def independent_pol(supports):
    """Each support is sorted [(distinct rational/integer value, positive weight)].
    Adjacent supports are disjoint, as required for strict comparisons.
    Outputs count internal peaks and internal peaks plus a terminal ascent.
    """
    prev = supports[0]
    A = [[0] for _ in prev]; D = [[w] for x,w in prev]
    for cur in supports[1:]:
        assert not ({x for x,w in prev} & {x for x,w in cur})
        cuts = [sum(y<x for y,w in prev) for x,v in cur]
        rows = compare_rows(A,D,cuts)
        A = [scale(a,w) for (a,d),(x,w) in zip(rows,cur)]
        D = [scale(d,w) for (a,d),(x,w) in zip(rows,cur)]
        prev = cur
    return total([add(a,d) for a,d in zip(A,D)]), total([add(times_t(a),d) for a,d in zip(A,D)])


def brute_independent(supports):
    p,q = [0],[0]
    for row in product(*supports):
        xs = [x for x,w in row]; wt=1
        for x,w in row: wt *= w
        k = sum(xs[i-1]<xs[i]>xs[i+1] for i in range(1,len(xs)-1))
        r = k+int(len(xs)>1 and xs[-2]<xs[-1])
        p = add(p,[0]*k+[wt]); q = add(q,[0]*r+[wt])
    return p,q


@lru_cache(None)
def paths(n,h=1):
    if n==0: return ((),) if h==0 else ()
    if h==0 or h>n: return ()
    return tuple((j,)+p for j in (0,1,2) for p in paths(n-1,h+j-1))


def offsets(j):
    return ((0,) if j==0 else (0,1) if j==1 else (1,))


def tree_path_pol(path,left=None,right=None):
    """Degree sequence in descending label order; optional boundary insertion times."""
    def permitted(r,h,i,j,d):
        if left is not None:
            if r<left and i==0 and d==0: return False
            if r==left and (i!=0 or d!=0): return False
        if right is not None:
            if r<right and i==h-1 and j-d==0: return False
            if r==right and (i!=h-1 or j-d!=0): return False
        return True
    j=path[0]; h=j
    A=[[0] for _ in range(h+1)]; D=[[0] for _ in range(h+1)]
    for delta in offsets(j):
        if permitted(0,1,0,j,delta): D[delta]=add(D[delta],[1])
    for r,j in enumerate(path[1:],1):
        a=[[0] for _ in range(h+j)]; d=[[0] for _ in range(h+j)]
        for i,(ap,dp) in enumerate(compare_rows(A,D,range(1,h+1))):
            for delta in offsets(j):
                if permitted(r,h,i,j,delta):
                    a[i+delta]=add(a[i+delta],ap); d[i+delta]=add(d[i+delta],dp)
        A,D=a,d; h+=j-1
    assert h==0
    return add(A[0],D[0]),add(times_t(A[0]),D[0])


def tree_degrees(pi):
    deg=[0]*len(pi)
    def go(word):
        if not word: return
        x=max(word); i=word.index(x)
        deg[len(pi)-1-x] = int(i>0)+int(i+1<len(word))
        go(word[:i]);go(word[i+1:])
    go(pi)
    return tuple(deg)


def brute_tree_paths(n,boundaries=False):
    groups=defaultdict(lambda:([0],[0]))
    for pi in permutations(range(n)):
        path=tree_degrees(pi)
        if boundaries: path=(path,n-1-pi[0],n-1-pi[-1])
        inv=[pi.index(i) for i in range(n)]
        k=sum(inv[i-1]<inv[i]>inv[i+1] for i in range(1,n-1))
        l=k+int(n>=2 and inv[0]>inv[1])
        p,q=groups[path]
        groups[path]=(add(p,[0]*k+[1]),add(q,[0]*l+[1]))
    return groups


def rr(p):
    x=sp.Symbol('x'); q=sp.Poly.from_list(list(reversed(p)),x)
    assert not q.is_zero
    # Count distinct real roots of the square-free part, so multiplicity is allowed.
    q=q.sqf_part()
    return q.degree()==q.count_roots(-sp.oo,sp.oo)


def main():
    rng=Random(513821); families=0; brute=0
    for n in range(1,13):
        for _ in range(50):
            supports=[]
            for i in range(n):
                # Scale ranks by n and add i: strict comparison, including ties in the ranks.
                supports.append([(n*x+i,rng.randint(1,8)) for x in sorted(rng.sample(range(8),rng.randint(1,4)))])
            p,q=independent_pol(supports)
            assert rr(p) and rr(q) and rr(add(p,q))
            if n<=7:
                assert (p,q)==brute_independent(supports); brute+=1
            families+=1
    count=0; path_brute=0
    for n in range(1,11):
        groups=brute_tree_paths(n) if n<=8 else None
        if groups is not None: assert set(groups)==set(paths(n))
        for path in paths(n):
            p,q=tree_path_pol(path)
            assert rr(p) and rr(q) and rr(add(p,q)),(n,path,p,q)
            if groups is not None:
                assert (p,q)==groups[path],(n,path,p,q,groups[path]);path_brute+=1
            count+=1
    boundary_count=0; boundary_infeasible=0
    for n in range(1,8):
        groups=brute_tree_paths(n,True)
        for path in paths(n):
            for left,right in product(range(n),repeat=2):
                p,q=tree_path_pol(path,left,right)
                if p==[0]:
                    assert q==[0] and (path,left,right) not in groups
                    boundary_infeasible+=1
                else:
                    assert (p,q)==groups[(path,left,right)]
                    assert rr(p) and rr(q) and rr(add(p,q))
                    boundary_count+=1
    p,_=tree_path_pol((2,2,2,2,0,0,0,0,0))
    q,_=tree_path_pol((2,0,2,0,2,0,2,0,0))
    assert p==[1,211,1445,1153,70] and q==[0,0,5,10,1]
    f=add(p,q,5000)
    assert f[1]**2-2*f[0]*f[2]==-8369 and not rr(f)
    print(f'independent families={families}; direct product comparisons={brute}; tree paths={count}; direct permutation comparisons={path_brute}; boundary classes={boundary_count}; infeasible={boundary_infeasible}; 3 exact Sturm counts per nonempty class; mixture obstruction=-8369; PASS')


if __name__=='__main__': main()
