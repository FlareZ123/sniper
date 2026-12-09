#!/usr/bin/env python3
"""Exact independent coalescent check of the two-twin variance identity."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations


def merge(state, i, j, new):
    return tuple(sorted([x for k,x in enumerate(state) if k not in (i,j)] + [new]))


@lru_cache(None)
def wedges(state):
    """Ordinary complete-bipartite Kruskal: total ordered row/column wedges."""
    if len(state)==1:
        return Q(0), Q(0)
    m=sum(a for a,c in state); n=sum(c for a,c in state)
    rate=m*n-sum(a*c for a,c in state)
    x=y=Q(0)
    for i,j in combinations(range(len(state)),2):
        a,c=state[i]; b,d=state[j]
        w=a*d+b*c
        if not w: continue
        u,v=wedges(merge(state,i,j,(a+b,c+d)))
        # Endpoint uniformity within the component; row/col degree sum = a+c-1.
        x+=w*u+2*(d*(a+c-1) if a else 0)+2*(c*(b+d-1) if b else 0)
        y+=w*v+2*(b*(a+c-1) if c else 0)+2*(a*(b+d-1) if d else 0)
    return x/rate,y/rate


@lru_cache(None)
def payoff(state):
    """Uncolored external coalescent, with half survival on marked merges."""
    m=sum(a for a,c,w in state); n=sum(c for a,c,w in state)
    rate=m*n-sum(a*c for a,c,w in state)
    rate+=sum(c if w else 2*c for a,c,w in state)
    assert rate>0
    val=Q(0)
    for i,(a,c,w) in enumerate(state):
        if w:
            val+=c*w
        elif c:
            s=tuple(sorted(state[:i]+state[i+1:]+((a,c,1),)))
            val+=2*c*payoff(s)
    for i,j in combinations(range(len(state)),2):
        a,c,w=state[i]; b,d,v=state[j]
        r=a*d+b*c
        if r:
            val+=Q(r,2 if w and v else 1)*payoff(merge(state,i,j,(a+b,c+d,w+v)))
    return val/rate


def initial(m,n):
    return tuple(sorted([(1,0)]*m+[(0,1)]*n))


def twin_deficit(m,n):
    s=tuple((a,c,0) for a,c in initial(m-2,n))
    return 1-payoff(s)


def main():
    count=0
    for m in range(2,8):
        for n in range(m,9):
            wr,wc=wedges(initial(m,n))
            dr,dc=twin_deficit(m,n),twin_deficit(n,m)
            ur=2*(n-1)+Q((n-1)*(n-2),m)
            uc=2*(m-1)+Q((m-1)*(m-2),n)
            assert wr==ur+(m-1)*dr and wc==uc+(n-1)*dc,(m,n,wr,wc,dr,dc)
            assert 0<=dr<1 and 0<=dc<1
            assert (dr>0)==(m>=3 and n>=3)==(dc>0)
            l=m+n-1; p=Q(l,m*n)
            assert wr<m*n*(n-1)*p*p and wc<m*n*(m-1)*p*p
            assert Q(l*(l-1)-wr-wc,m*n*(m-1)*(n-1)) <= p*p-Q(1,m*m*n*n)
            count+=1
            if m==n or (m,n)==(2,8): print(m,n,float(dr),float(dc))
    print('PASS',count,'rectangles; ordinary',wedges.cache_info(),'uncolored',payoff.cache_info())

if __name__=='__main__':main()
