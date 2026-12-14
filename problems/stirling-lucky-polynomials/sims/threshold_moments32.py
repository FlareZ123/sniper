#!/usr/bin/env python3
"""Exact threshold-count projections and fixed-order lucky moments.

All counts and comparisons use integers/Fraction.  No external packages.
Run without arguments for the independent literal-state replay, or --n N
--r R to compute exact E[binom(L_N,R)] without full-state enumeration.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations_with_replacement
from math import comb, prod
from argparse import ArgumentParser


def total(n, m=0):
    return prod(range(2*m+1, 2*n, 2))


def projection(H, D):
    return tuple(sum(v<=d for v in H) for d in D)


def projected_steps(m, D, C):
    """(next counts, total token weight, mark index or -1).

    If mark index i>=0, exactly one of the w tokens in that interval
    is the lucky base token of color D[i].
    """
    j=m+1; W=0; s=len(D)
    for i in range(s+1):
        U=(min(D[i],j)+C[i]) if i<s else 2*m+1
        w=U-W; W=U
        assert w>=0
        if not w: continue
        T=C[:i]+tuple(c+2-int(c==m) for c in C[i:])
        a=i if i<s and D[i]<=j and C[i]==m else -1
        yield T,w,a


def mark_count(n, colors, H=(), required_times=None):
    """Count histories with selected lucky marks of prescribed color multiset.

    If required_times is given, choose one mark at each of those steps,
    and no marks elsewhere. Otherwise every subset of lucky events of the
    given multiset counts once. H is an arbitrary admissible parent.
    """
    D=tuple(sorted(set(colors))); e=tuple(colors.count(d) for d in D)
    s=len(D); m0=len(H); z=(0,)*s
    if required_times is not None:
        required_times=set(required_times)
        assert len(required_times)==len(colors)
    cur={(projection(H,D),z):1}
    for m in range(m0,n):
        nxt=defaultdict(int); marked=required_times is not None and m+1 in required_times
        allow_mark=required_times is None or marked
        for (C,k),count in cur.items():
            for T,w,a in projected_steps(m,D,C):
                if not marked:nxt[T,k]+=w*count
                if allow_mark and a>=0 and k[a]<e[a]:
                    l=k[:a]+(k[a]+1,)+k[a+1:]
                    nxt[T,l]+=count
        cur=nxt
    return sum(v for (_,k),v in cur.items() if k==e)


def factorial_count(n,r,H=(),required_times=None):
    return sum(mark_count(n,cs,H,required_times)
               for cs in combinations_with_replacement(range(1,n+1),r))


def literal_steps(H):
    """Independent physical high-position update; return new H, luck, color."""
    m=len(H)
    p=tuple(m+1+i-d for i,d in enumerate(reversed(H),1))
    assert all(2*i<=x<=2*m for i,x in enumerate(p,1))
    for g in range(2*m+1):
        # g precedes the insertion; zeros in that prefix determine base/high color.
        v=m+1-(g-sum(x<=g for x in p))
        target=sorted([x+2*(x>g) for x in p]+[g+1,g+2])[1:]
        T=tuple(sorted(m+2+i-x for i,x in enumerate(target,1)))
        yield T, int(not p or g<p[0]), v


def literal_rows(n,H=()):
    cur={H:[1]}
    for m in range(len(H),n):
        nxt={}
        for S,a in cur.items():
            for T,l,_ in literal_steps(S):
                b=nxt.setdefault(T,[0]*(m+2-len(H)))
                for k,v in enumerate(a):b[k+l]+=v
        cur=nxt
    return cur


def values(n):
    """V[m][d][c] numerator of expected future lucky base-d events.
    Common denominator D[m] = product_{j=m+1}^n (2j-1).
    """
    den=[total(n,m) for m in range(n+1)]
    V=[None]*(n+1);V[n]=[[0]*(n+1) for _ in range(n+1)]
    for m in range(n-1,-1,-1):
        Q=2*m+1;j=m+1;N=V[j];W=[[0]*(m+1) for _ in range(n+1)]
        for d in range(1,n+1):
            for c in range(m+1):
                w=min(d,j)+c
                W[d][c]=w*N[d][c+2-int(c==m)]+(Q-w)*N[d][c]
                if d<=j and c==m:W[d][c]+=den[j]
        V[m]=W
    return V,den


def future_num(H,V,n):
    m=len(H);return sum(V[m][d][sum(v<=d for v in H)] for d in range(1,n+1))


def diagnostics():
    # Compare grouping of literal transitions for every threshold subset
    # of size <=3 and all states through order 6.
    import itertools
    level={()}; checks=0
    for m in range(7):
        nxt=set()
        for H in level:
            steps=list(literal_steps(H));nxt.update(T for T,_,_ in steps)
            for r in range(4):
                for D in itertools.combinations(range(1,m+2),r):
                    C=projection(H,D);want=defaultdict(int);got=defaultdict(int)
                    for T,a,v in steps:
                        U=projection(T,D);want[U,-1]+=1
                        if a and v in D:want[U,D.index(v)]+=1
                    for U,w,a in projected_steps(m,D,C):
                        got[U,-1]+=w
                        if a>=0:got[U,a]+=1
                    assert dict(want)==dict(got),(m,H,D,want,got)
                    checks+=1
        level=nxt
    print('PASS projected literal transitions:',checks,flush=True)
    moments=0
    for n in range(1,9):
        row=literal_rows(n)
        assert sum(sum(a) for a in row.values())==total(n)
        for r in range(1,min(3,n)+1):
            a=sum(comb(k,r)*v for cs in row.values() for k,v in enumerate(cs) if k>=r)
            b=factorial_count(n,r)
            assert a==b,(n,r,a,b)
            moments+=1
        print('PASS factorial moments through order',n,flush=True)
    # Fixed-time joint event on literal masks, including repeated marked colors.
    mask={():[1]}
    for n in range(1,7):
        nxt={}
        for H,a in mask.items():
            for T,l,_ in literal_steps(H):
                b=nxt.setdefault(T,[0]*(1<<n))
                for k,v in enumerate(a):b[k|(l<<(n-1))]+=v
        mask=nxt
        for times in itertools.combinations(range(1,n+1),min(2,n)):
            bits=sum(1<<(i-1) for i in times)
            a=sum(v for row in mask.values() for k,v in enumerate(row) if k&bits==bits)
            b=factorial_count(n,len(times),required_times=times)
            assert a==b
            moments+=1
    print('PASS mixed factorial and marked-time moments:',moments,flush=True)
    # Backward Bellman values and exact monotone Lipschitz inequalities.
    n=10;V,den=values(n);lips=0
    for m in range(1,n+1):
        for d in range(1,min(n,m+1)+1):
            gamma=F(2)+F(1,m+1) if d==1 else F(2)
            for c in range(m):
                delta=F(V[m][d][c+1]-V[m][d][c],den[m])
                assert 0<=delta<=gamma/(2*m+1)
                lips+=1
    levels=[{()}]
    for m in range(n):levels.append({T for H in levels[-1] for T,_,_ in literal_steps(H)})
    prev={H:0 for H in levels[n]};spans=0
    for m in range(n-1,-1,-1):
        cur={};j=m+1
        for H in levels[m]:
            vals=[l*den[j]+prev[T] for T,l,_ in literal_steps(H)]
            cur[H]=sum(vals)
            assert cur[H]==future_num(H,V,n)
            assert max(vals)-min(vals)<=2*den[j]
            spans+=1
        prev=cur
    print('PASS exact Bellman/range checks:',lips,spans,flush=True)


if __name__=='__main__':
    p=ArgumentParser();p.add_argument('--n',type=int);p.add_argument('--r',type=int,default=2);a=p.parse_args()
    if a.n is None:diagnostics()
    else:
        v=factorial_count(a.n,a.r)
        print('count',v,'moment',F(v,total(a.n)))
