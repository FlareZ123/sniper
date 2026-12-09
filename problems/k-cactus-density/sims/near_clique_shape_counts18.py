#!/usr/bin/env python3
"""Exact all-length anchored cycle counts for the classified near-clique shapes.

Uses integer arithmetic only; O(n) arithmetic steps per anchor type.  The
large-r competitor classification is an analytic theorem, not part of this
program.  --selftest checks literal small-graph DFS for every anchor type.
"""
from __future__ import annotations
import argparse
from itertools import combinations
from math import isqrt


def poly_coeffs(u: int, v: int):
    """Coefficients of (1+x)^u (1+x^2)^v via its logarithmic derivative."""
    assert u >= 0 and v >= 0
    qm2, qm1, q = 0, 0, 1
    yield q
    for j in range(u + 2*v):
        num = (u-j)*q + (2*v-j+1)*qm1 + (u+2*v-j+2)*qm2
        qnext, rem = divmod(num, j+1)
        assert rem == 0 and qnext >= 0
        qm2, qm1, q = qm1, q, qnext
        yield q


def U_values(K: int, bmax: int):
    """U_K(b)=sum_k binom(K,k)*(b)_k, 0<=b<=bmax."""
    assert K >= 0
    prev, val = 0, 1
    for b in range(bmax+1):
        yield val
        prev, val = val, (K+1-b)*val+b*prev


def count_shifted(K: int, a: int, i: int, u: int, v: int) -> int:
    """Sum_l [x^l] x^i(1+x)^u(1+x^2)^v * l! * U_K(l+1-a).

    If a=2 and l=0, the contribution is zero: two boundary clique vertices
    cannot be consecutive.  All other arguments of U are nonnegative.
    Counts empty contracted words when valid; caller handles cycle convention.
    """
    assert a in (0,1,2) and i >= 0
    deg = i+u+2*v
    U = iter(U_values(K, deg+1-a))
    q = iter(poly_coeffs(u,v))
    fact = 1
    ans = 0
    if a == 0:
        next(U)  # start at b=1
    for l in range(deg+1):
        if l:
            fact *= l
        if a == 2 and l == 0:
            val = 0
        else:
            val = next(U)
        if l >= i:
            ans += next(q)*fact*val
    return ans


def Q(K: int, A: int, a: int) -> int:
    """Unrestricted outside vertices, K internal clique vertices, a clique ends."""
    return count_shifted(K,a,0,A,0)


def clique_matching_anchor(n: int,t: int,m: int,a: int,i: int) -> int:
    """Deleted K_t plus disjoint m-matching; a clique end, i matched ends."""
    assert a in (0,1) and 0 <= i <= min(m,2-a)
    K = t-a
    A = n-2-K
    u = A-2*m+i
    assert K >= 0 and u >= 0
    return count_shifted(K,a,i,u,m-i)-1


def matching_cap(n: int,r: int) -> int:
    assert r >= 2 and n >= 2*r
    return clique_matching_anchor(n,0,r,0,2)


def clique_matching_cap(n: int,t: int,m: int) -> int:
    """Exact maximum over feasible anchor types, no asymptotic assumption."""
    assert t >= 2 and m >= 0 and n >= t+2*m
    q = n-t-2*m
    ans = []
    for a in (0,1):
        for i in range(3-a):
            if i <= m and 2-a-i <= q:
                ans.append(clique_matching_anchor(n,t,m,a,i))
    assert ans
    return max(ans)


def forced_disjoint_pendant(K0: int,A0: int,a: int) -> int:
    """Forced pendant internal edge between one prescribed U and one O.

    Sum over optional other U/O vertices; count gap placements and a marked
    U-O adjacency.  Compute with a constant number of Q calls instead of a
    double sum: R=sum_l (A0)_l [2(l+1)-a] U_K0(l+1-a).
    Since (A0)_l=(binom(A0,l) l!), the l-weight is obtained by shifting the
    polynomial x A0(1+x)^(A0-1).  No approximation.
    """
    base = Q(K0,A0,a)
    weighted = A0*count_shifted(K0,a,1,A0-1,0) if A0 else 0
    return (2-a)*base + 2*weighted


def pendant_anchor(n: int,t: int,kind: str) -> int:
    """K_t plus special pendant edge X-W; U=other clique, O=ordinary outside.

    Allowed anchor kinds: XO, UW, UO, WO, OO (when vertices exist).
    """
    h=t-1; A=n-t-1
    assert t >= 2 and A >= 0
    if kind == 'XO':
        return Q(h,A,1)-Q(h,A-1,0)-1
    if kind == 'UW':
        return Q(h,A,1)-Q(h-1,A,2)-1
    if kind == 'UO':
        return Q(h,A,1)-forced_disjoint_pendant(h-1,A-1,1)-1
    if kind == 'WO':
        # In base graph W and O are both outside; X becomes boundary U.
        return Q(t,A-1,0)-Q(t-1,A-1,1)-1
    if kind == 'OO':
        return Q(t,A-1,0)-forced_disjoint_pendant(t-1,A-2,0)-1
    raise ValueError(kind)


def pendant_cap(n: int,t: int) -> int:
    assert t>=2 and n>=t+1
    ordinary=n-t-1
    kinds=['UW']
    if ordinary>=1: kinds+=['XO','UO','WO']
    if ordinary>=2: kinds+=['OO']
    return max(pendant_anchor(n,t,k) for k in kinds)


def dominant_cap(n: int,r: int,kind: str) -> int:
    """For sufficiently large r, using exact dominant-anchor theorems."""
    t=(1+isqrt(1+8*r))//2
    h=t-1; m=r-t*h//2
    assert n>=2*r
    if kind=='matching':return matching_cap(n,r)
    if kind=='clique':return clique_matching_anchor(n,t,m,1,min(m,1))
    if kind=='pendant':
        assert m==1
        return pendant_anchor(n,t,'UW')
    raise ValueError(kind)


def literal(n: int,missing: set[tuple[int,int]],x: int,y: int) -> int:
    def adjacent(u,v):return u!=v and tuple(sorted((u,v))) not in missing
    assert adjacent(x,y)
    def dfs(v,unused):
        ans=int(v!=x and adjacent(v,y))
        for w in unused:
            if adjacent(v,w): ans+=dfs(w,unused-{w})
        return ans
    return dfs(x,set(range(n))-{x,y})


def selftest():
    tests=0
    for n in range(3,10):
        for t in range(n+1):
            if t==1:continue # duplicate of t=0 with a distinguished isolate
            for m in range((n-t)//2+1):
                miss=set(combinations(range(t),2))|{(t+2*j,t+2*j+1) for j in range(m)}
                for x,y in combinations(range(n),2):
                    if (x,y) in miss:continue
                    a=int(x<t)+int(y<t);i=int(t<=x<t+2*m)+int(t<=y<t+2*m)
                    got=clique_matching_anchor(n,t,m,a,i);want=literal(n,miss,x,y)
                    assert got==want,(n,t,m,x,y,got,want)
                    tests+=1
            if 2<=t<n:
                miss=set(combinations(range(t),2))|{(0,t)}
                for x,y in combinations(range(n),2):
                    if (x,y) in miss:continue
                    kind=('X' if x==0 else 'U' if x<t else 'W' if x==t else 'O')+('X' if y==0 else 'U' if y<t else 'W' if y==t else 'O')
                    got=pendant_anchor(n,t,kind);want=literal(n,miss,x,y)
                    assert got==want,(n,t,kind,x,y,got,want)
                    tests+=1
    print(f'PASS {tests} literal anchored graph counts')
    for t in range(2,20):
        for A in range(2,100):
            assert Q(t-1,A-1,0)>Q(t-2,A,2)>Q(t-1,A-1,1)
    print('PASS 1764 exact pendant-versus-disjoint and anchor comparisons')


def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--selftest',action='store_true')
    p.add_argument('--r',type=int);p.add_argument('--n',type=int)
    args=p.parse_args()
    if args.selftest:selftest()
    elif args.r is not None and args.n is not None:
        n,r=args.n,args.r
        t=(1+isqrt(1+8*r))//2;m=r-t*(t-1)//2
        M=matching_cap(n,r);C=clique_matching_cap(n,t,m)
        P=pendant_cap(n,t) if m==1 else None
        counts={'matching':M,'clique+matching':C}
        if P is not None:counts['pendant']=P
        print('minimizers:', [k for k,v in counts.items() if v==min(counts.values())])
        print('differences from matching:',{k:('positive' if v>M else 'negative' if v<M else 'zero') for k,v in counts.items()})
    else:p.error('use --selftest or --r and --n')

if __name__=='__main__':main()
