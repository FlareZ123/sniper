#!/usr/bin/env python3
"""Exact diagnostics for A70's caterpillar asymptotics and pathwidth-two construction."""
from fractions import Fraction as F
from bounded_degree_roots70 import (
    add, scale, mul, ev, shift, transform, tree_poly, chain_poly,
    spine_quotient, bernstein, count_simple, isolate, tree_size, tree_height,
    tree_values, spine_tree, forward, from_newton
)

def deriv(p):
    return [i*p[i] for i in range(1,len(p))] or [F(0)]

def D(p):
    return mul([-1,1],add(p,scale(shift(p,-1),-1)))

def power_t(d):
    return [F(0)]*d+[F(1)]

def leaf_tail_first_order(d):
    """S_d,L = t^d + F_d/L + O(L^-2), exact F_d."""
    f=[F(0)]
    for j in range(1,d+1):
        f=add(mul([0,1],f),scale(D(power_t(j)),-1))
    return f

def check_small_binary_minimum():
    # Unlabelled rooted trees with at most two children, by size;
    # branches unordered. Exact exhaustive census through size 7.
    by=[[],[()]]
    for n in range(2,8):
        ts=[(t,) for t in by[n-1]]
        for k in range(1,(n-1)//2+1):
            l=n-1-k
            for t in by[k]:
                for u in by[l]:
                    if k!=l or t<=u:ts.append((t,u))
        by.append(ts)
    assert [len(x) for x in by[1:]]==[1,1,2,3,6,11,23]
    counts=[sum(count_simple(bernstein(tree_poly(t)[1:]))>0 for t in ts)
            for ts in by[1:]]
    assert counts==[0,0,0,0,0,0,6]
    print("binary rooted-tree minimum size: 7; census",counts)

def main():
    seed=((),((),((),())))
    p=tree_poly(seed)
    assert ev(p,-4)==-6
    assert ev(deriv(p),0)==ev(deriv(p),-1)==F(-1,105)
    L=10**12
    all_intervals=[]
    seed_rho=isolate(bernstein(p[1:]),tol=F(1,2**160))[0]
    for d in range(9):
        q=mul(p,power_t(d))
        f=leaf_tail_first_order(d)
        g=add(mul(p,f),scale(D(q),-1))
        if d:
            assert ev(f,0)==(-1)**(d+1)
            assert ev(g,0)==0
            assert ev(deriv(g),0)==F(2*(-1)**d,105)
        R=spine_quotient([p]+[[0,1]]*d,L)
        assert ev(R,1)==1
        assert (-1)**(d+1)*ev(R,0)>0
        # The exact boundary identity: R(0)=24 R(-4)/prod(L-j).
        assert ev(R,0)*(L-1)*(L-2)*(L-3)*(L-4)==24*ev(R,-4)
        bs=bernstein(R)
        expected=1 if d==0 else (2 if d%2 else 3)
        assert count_simple(bs)==expected
        intervals=isolate(bs,tol=F(1,2**160))
        assert len(intervals)==expected
        if d:
            # Tiny-root leading constant; coarse rigorous interval check.
            k=7560*4**d
            lo,hi=intervals[0]
            assert F(99,100)*k < lo*L**3 <= hi*L**3 < F(101,100)*k
            if d%2==0:
                lo,hi=intervals[1]
                # At this finite L, d=8 approaches its asymptotic slowly.
                assert F(1,4)<lo**d*L<=hi**d*L<4
        # Root near rho lies below rho for even d, above for odd d.
        a,b=intervals[-1]
        assert (b<seed_rho[0]) if d%2==0 else (a>seed_rho[1])
        all_intervals.extend(intervals)
        print("d=%d: %d simple roots, sign=%+d, exact tiny-root bound %s"
              %(d,expected,(-1)**(d+1),"PASS" if d else "n/a"))
    all_intervals.sort()
    assert all(a[1]<b[0] for a,b in zip(all_intervals,all_intervals[1:]))
    print("all %d isolated roots pairwise disjoint at common even height %d"
          %(len(all_intervals),L))
    # Literal map counting on small versions, independent of polynomial T.
    checks=0
    for d in range(5):
        for L0 in range(d+5,d+11):
            T=spine_tree([seed]+[()]*d,L0)
            assert tree_size(T)==L0+7+d and tree_height(T)==L0
            R=spine_quotient([p]+[[0,1]]*d,L0)
            q=mul(chain_poly(L0),R)
            for t in range(1,8):
                assert ev(q,t)==tree_values(T,7)[t]
                checks+=1
    print("literal weak-map comparisons",checks)
    check_small_binary_minimum()

if __name__=="__main__":
    main()
