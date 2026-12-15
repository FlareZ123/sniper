#!/usr/bin/env python3
"""Exact replay of constructive support-rank discrepancy theorem.

p=0 uses Q; p prime uses F_p. Field operations are exact.  A nonzero
entry is assigned wholly to one of the two matrices. No random rank oracle.
"""
from fractions import Fraction
from itertools import product
import argparse
import random


def rank(a, p):
    if not a:
        return 0
    b = [[x % p if p else Fraction(x) for x in row] for row in a]
    h, w = len(b), len(b[0])
    k = 0
    for j in range(w):
        pivot = next((i for i in range(k, h) if b[i][j]), None)
        if pivot is None:
            continue
        b[k], b[pivot] = b[pivot], b[k]
        v = pow(b[k][j], -1, p) if p else 1 / b[k][j]
        b[k] = [(x*v) % p if p else x*v for x in b[k]]
        for i in range(k+1, h):
            c = b[i][j]
            if c:
                b[i] = [(x-c*y) % p if p else x-c*y for x,y in zip(b[i], b[k])]
        k += 1
        if k == h:
            break
    return k


def minus(a,b,p):
    return [[(x-y) % p if p else x-y for x,y in zip(row, s)] for row,s in zip(a,b)]


def zeros(h,w):
    return [[0]*w for _ in range(h)]


def isolated(a):
    h,w=len(a),len(a[0])
    rd=[sum(x!=0 for x in row) for row in a]
    cd=[sum(a[i][j]!=0 for i in range(h)) for j in range(w)]
    return [(i,j) for i in range(h) for j in range(w) if a[i][j] and rd[i]==cd[j]==1]


def core_partition(n,d,p,stats):
    h,w=len(n),len(n[0])
    r=rank(n,p)
    assert -r<=d<=r and not isolated(n)
    if d==-r:
        stats['endpoint'] = stats.get('endpoint',0)+1
        return zeros(h,w)
    for i,v in enumerate(n):
        a=[row[:] if k<i else [0]*w for k,row in enumerate(n)]
        b=[row[:] if k>i else [0]*w for k,row in enumerate(n)]
        ar,br=rank(a,p),rank(b,p)
        ap=[row[:] for row in a]; ap[i]=v[:]
        bm=[row[:] for row in b]; bm[i]=v[:]
        before=ar-rank(bm,p); after=rank(ap,p)-br
        if after==d:
            stats['row_hit'] = stats.get('row_hit',0)+1
            return ap
        if not before<d<after:
            continue
        assert (after,before)==(d+1,d-1) and ar-br==d
        assert rank(ap,p)==ar+1 and rank(bm,p)==br+1
        support=[j for j,x in enumerate(v) if x]
        assert support
        def axis(j):
            return [x if k==j else 0 for k,x in enumerate(v)]
        def comp(u):
            return [(x-y)%p if p else x-y for x,y in zip(v,u)]
        def in_a(u): return rank(a+[u],p)==ar
        def in_b(u): return rank(b+[u],p)==br
        def ret(q,case):
            stats[case]=stats.get(case,0)+1
            assert rank(q,p)-rank(minus(n,q,p),p)==d
            assert max(rank(q,p),rank(minus(n,q,p),p))<=r
            return q
        if len(support)==1:
            j=support[0]
            k=next(k for k in range(h) if k!=i and n[k][j])
            q=[row[:] for row in a]
            # Give the pivot entry to the color containing row k;
            # give all the other entries of its column to the opposite color.
            for t in range(h): q[t][j]=n[t][j] if (t==i)==(k<i) else 0
            return ret(q,'singleton_column_switch')
        for j in support:
            u=axis(j); ia,ib=in_a(u),in_b(u)
            if ia and ib:
                q=[row[:] for row in ap]
                for t in range(h): q[t][j]=0
                return ret(q,'common_axis')
            if ia!=ib:
                q=[row[:] for row in a]
                q[i]=comp(u) if ia else u
                return ret(q,'unequal_axis_membership')
        # Every axis is outside both spaces.
        for j in support:
            u=axis(j); c=comp(u)
            if not in_b(c):
                q=[row[:] for row in a]; q[i]=u
                return ret(q,'singleton_complement')
            if not in_a(c):
                q=[row[:] for row in a]; q[i]=c
                return ret(q,'singleton_complement')
        # Every complement belongs to both. Differences of axes belong to both.
        j,l=support[:2]
        if p!=2:
            q=[row[:] for row in a]; q[i]=[x if t in (j,l) else 0 for t,x in enumerate(v)]
            return ret(q,'pair_split')
        q=[row[:] for row in ap]
        for t in range(h):
            q[t][j]=n[t][j]; q[t][l]=0
        return ret(q,'char2_two_column_switch')
    raise AssertionError('no row crossing')


def partition(a,d,p,stats):
    h,w=len(a),len(a[0]); n=[row[:] for row in a]
    edges=isolated(a)
    for i,j in edges: n[i][j]=0
    r0=rank(n,p); t=len(edges); r=r0+t
    assert r==rank(a,p)
    if abs(d)>r or (r0==0 and (t+d)%2):
        return None
    if r0==0:
        q=zeros(h,w); z=(t+d)//2
        for i,j in edges[:z]: q[i][j]=a[i][j]
        return q
    z=next(z for z in range(t+1) if abs(d-(2*z-t))<=r0)
    q=core_partition(n,d-(2*z-t),p,stats)
    for i,j in edges[:z]: q[i][j]=a[i][j]
    return q


def validate(a,p,stats,all_d=True):
    r=rank(a,p); h,w=len(a),len(a[0]); t=len(isolated(a))
    targets=range(-r,r+1) if all_d else (0,-r,r)
    tested=0
    for d in targets:
        q=partition(a,d,p,stats)
        if q is None:
            assert r==t and (r+d)%2
        else:
            b=minus(a,q,p)
            assert all(q[i][j] in (0,a[i][j]) for i in range(h) for j in range(w))
            assert rank(q,p)-rank(b,p)==d
            assert max(rank(q,p),rank(b,p))<=r
        tested+=1
    return tested


def literal_oracle():
    # Independent exhaustive enumeration of all partitions on every 3x3
    # binary matrix; all rank-difference sets and rank-bounded sets.
    checked=0
    for p in (0,2,3,5):
        n=3; k=n*n; masks=1<<k
        ranks=[rank([[m>>(i*n+j)&1 for j in range(n)] for i in range(n)],p) for m in range(masks)]
        for m in range(masks):
            r=ranks[m]; a=[[m>>(i*n+j)&1 for j in range(n)] for i in range(n)]
            bounded=set(); s=m
            while True:
                if max(ranks[s],ranks[m^s])<=r: bounded.add(ranks[s]-ranks[m^s])
                if not s: break
                s=(s-1)&m
            t=len(isolated(a)); expected={d for d in range(-r,r+1) if r!=t or (r+d)%2==0}
            assert expected<=bounded,(p,m,expected,bounded)
            if r==t: assert expected==bounded
            checked+=1
    return checked


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--cases',type=int,default=300); ap.add_argument('--oracle',action='store_true'); args=ap.parse_args()
    rng=random.Random(80198407); stats={}; cases=checks=0
    for p in (0,2,3,5):
        for bits in product(range(2),repeat=9):
            a=[list(bits[3*i:3*i+3]) for i in range(3)]
            checks+=validate(a,p,stats); cases+=1
        for _ in range(args.cases):
            h=rng.randint(1,8); w=rng.randint(1,8)
            values=list(range(p)) if p else [-3,-2,-1,0,1,2,3]
            density=rng.choice((0.2,0.5,0.8,1.0))
            a=[[rng.choice(values) if rng.random()<density else 0 for _ in range(w)] for _ in range(h)]
            checks+=validate(a,p,stats); cases+=1
    # Force the characteristic-two exceptional projection case: two disjoint
    # copies of the even-weight plane and a crossing row of odd weight.
    a=[[1,1,0],[1,0,1],[1,1,1],[1,1,0],[1,0,1]]
    checks+=validate(a,2,stats); cases+=1
    if args.oracle: print('literal oracle matrices:',literal_oracle())
    print('constructive matrices:',cases,'target checks:',checks,'cases:',stats)
    assert stats.get('char2_two_column_switch',0)>0
    print('PASS exact support partition and rank discrepancy certificates')


if __name__=='__main__': main()
