#!/usr/bin/env python3
"""Exact independent replay of binary source cutoffs and diagonal formula.

No dependency on Agent 90's code. Graph trace, direct layer enumeration,
source DP, and polynomial-matrix traces are separate counting methods.
"""
from collections import Counter
from itertools import combinations
from math import comb


def cat(n):
    return comb(2*n, n)//(n+1)


def global_diagonal(d):
    return 3*comb(2*d, d)//2 + (d-1)*comb(2*d-2, d-1) - 2**(2*d-1)


def diagonal(d):
    return global_diagonal(d) + d*(cat(d+1)-2**(d-1))


def slope(d):
    return (d-1)*comb(2*d-2, d-1)


def global_dp(n, d):
    assert n >= d >= 1
    ans = 1  # empty source set
    q, s = divmod(n, d)
    for l in range(1, d):
        r = d-l
        for aa in combinations(range(d), l):
            other = set(range(d))-set(aa)
            b = [a-j for j, a in enumerate(aa)]
            u = [x+q*r+sum((a+k)%d in other for k in range(1,s+1))
                 for a,x in zip(aa,b)]
            for first in range(b[0]+1,u[0]+1):
                prev = {first:1}
                for j in range(1,l):
                    # Prefix sums implement the weakly increasing h_j constraint.
                    running = 0
                    cur = {}
                    for h in range(first, min(u[j],first+r)+1):
                        running += prev.get(h,0)
                        if h > b[j] and running:
                            cur[h] = running
                    prev = cur
                ans += sum(prev.values())
    return ans


def global_matrix(d):
    # Polynomial matrix M_r(z) has M_ij = z^max(0,i-j).
    # Direct truncated multiplication, NOT the manuscript's determinant algebra.
    ans = 1
    for r in range(1,d):
        l = d-r
        mat = [[[int(i==j)]+[0]*r for j in range(r)] for i in range(r)]
        for _ in range(l):
            nxt = [[[0]*(r+1) for j in range(r)] for i in range(r)]
            for i in range(r):
                for a in range(r):
                    for j in range(r):
                        shift = max(0,a-j)
                        for k in range(r+1-shift):
                            nxt[i][j][k+shift] += mat[i][a][k]
            mat = nxt
        coeff = sum(mat[i][i][k]*comb(r-k+l-1,l-1)
                    for i in range(r) for k in range(r+1))
        assert (d*coeff)%l == 0
        ans += d*coeff//l
    return ans


def avoiders(n):
    p = [()]
    for m in range(1,n+1):
        nxt = []
        for x in p:
            # Insertion of the new maximum is valid exactly when its suffix
            # is increasing. Every 321-avoider has a unique deletion parent.
            k = len(x)
            while k:
                if k<len(x) and x[k-1]>x[k]:
                    break
                k-=1
            for i in range(k,len(x)+1):
                nxt.append(x[:i]+(m,)+x[i:])
        p = nxt
    assert len(p)==cat(n)
    return p


def std(p):
    ranks = {x:i+1 for i,x in enumerate(sorted(p))}
    return tuple(ranks[x] for x in p)


def graph_traces(n, maxd):
    v = avoiders(n)
    ix = {p:i for i,p in enumerate(v)}
    rows = [Counter() for _ in v]
    for p in avoiders(n+1):
        rows[ix[std(p[:-1])]][ix[std(p[1:])]] += 1
    out = [0]*(maxd+1)
    for start in range(len(v)):
        dp = {start:1}
        for d in range(1,maxd+1):
            nxt = Counter()
            for i, count in dp.items():
                for j, mult in rows[i].items():
                    nxt[j] += count*mult
            dp = nxt
            out[d] += dp.get(start,0)
    return out


def layer_census(n,d,check_diagonal=False):
    full = (1<<d)-1
    def right(x,k):
        k %= d
        return ((x>>k)|(x<<(d-k)))&full
    def left(x,k):
        return right(x,-k)
    arc = [[sum(1<<((i+j)%d) for j in range(1,k+1))
            for i in range(d)] for k in range(d+1)]
    total = exceptional = cuts = global_cuts = 0
    def visit(a):
        nonlocal total, exceptional, cuts, global_cuts
        k = len(a)
        if k>n:
            total += 1
            if not check_diagonal:
                return
            src = snk = 0
            common = full
            for j in range(1,d+1):
                src |= a[j]
                snk |= left(a[j],j)
                if j<d:
                    bits = a[j]
                    while bits:
                        bit = bits&-bits
                        common &= arc[j][bit.bit_length()-1]
                        bits ^= bit
            mixed = bool(src&snk)
            if mixed:
                exceptional += 1
                assert common.bit_count()==1, (d,a)
            if common:
                cuts += common.bit_count()
                if not mixed:
                    global_cuts += common.bit_count()
            return
        free = full
        for j in range(1,k):
            x,y = a[j],right(a[k-j],j)
            if x&y:
                return
            free &= x|y
        sub = free
        while True:
            visit(a+[sub])
            if not sub:
                break
            sub = (sub-1)&free
    for x in range(1<<d):
        visit([0,x])
    return total,exceptional,cuts,global_cuts


def main():
    for d in range(1,17):
        g = global_diagonal(d)
        assert global_matrix(d)==g, d
        if d<=11:
            assert global_dp(d,d)==g, d
        if d<=10:
            w,e,c,gc = layer_census(d,d,True)
            assert (w,e,c,gc)==(diagonal(d),d*(cat(d+1)-2**(d-1)),
                                  d*cat(d+1),d*2**(d-1)), (d,w,e,c,gc)
            print('diagonal',d,w,'global',g,'exceptional',e,flush=True)
        else:
            print('matrix',d,g,flush=True)
    graph_checks = 0
    for n in range(1,8):
        a = graph_traces(n,8)
        for d in range(1,9):
            if n==d:
                b = diagonal(d)
            elif n>d:
                b = global_dp(n,d)
            else:
                b = layer_census(n,d)[0]
            assert a[d]==b,(n,d,a[d],b)
            graph_checks += 1
    stable_checks = 0
    for d in range(1,10):
        for s in range(d):
            a = global_dp(d+s,d)
            assert global_dp(2*d+s,d)==a+slope(d),(d,s)
            if s==0:
                assert a==global_diagonal(d)
                assert global_dp(3*d,d)==a+2*slope(d)
            stable_checks += 1
    print('PASS:',graph_checks,'direct graph trace comparisons,',stable_checks,
          'stable increment comparisons, diagonal census d<=10, matrix d<=16')


if __name__=='__main__':
    main()
