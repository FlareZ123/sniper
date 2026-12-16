#!/usr/bin/env python3
"""Solver-free exact punctured product and deficit-four cover formulas."""
from heapq import heappush, heappop
from math import prod
from itertools import combinations
import random


def parity_min(long):
    """Minimum product over even and odd support subsets."""
    even, odd = 1, None
    for a,b in long:
        e = min(a*even, b*odd) if odd is not None else a*even
        o = min(b*even, a*odd) if odd is not None else b*even
        even,odd=e,o
    return even,odd


def defect_path(long, short):
    """Exact cover count; at least two maximal axes, a>=b on all axes."""
    assert len(long)>=2 and all(a>=b>=1 for a,b in long+short)
    Q=sum(long[0])
    assert all(a+b==Q for a,b in long) and all(a+b<Q for a,b in short)
    m=parity_min(long)
    t=len(short)
    dist={0:0}; heap=[(0,0)]; best=None
    while heap:
        d,E=heappop(heap)
        if dist[E]!=d: continue
        dE=[b if E>>i&1 else a for i,(a,b) in enumerate(short)]
        P=prod(dE); p=E.bit_count()%2
        terminal=d+m[p]*P
        best=terminal if best is None else min(best,terminal)
        for i,(a,b) in enumerate(short):
            F=E^(1<<i)
            cost=(Q-a-b)*m[1-p]*(P//dE[i])
            x=d+cost
            if x<dist.get(F,x+1):
                dist[F]=x; heappush(heap,(x,F))
    N=prod(a+b for a,b in long+short)-prod(a for a,b in long+short)
    assert (N+best)%Q==0
    return (N+best)//Q,best


def closed_M(s):
    assert s>=10
    r=s-4;x=r-1;Q=r+1
    deltas=(3*x*x+4,x*x+4,2*x*x) if r%2==0 else (x**3+4*x,4*x,x**3)
    out=[]
    for (g,t,c),delta in zip([(s-6,3,1),(s-5,2,1),(s-5,3,0)],deltas):
        N=Q**(g+c)*r**t-r**g*x**(t+c)
        assert (N+delta)%Q==0
        out.append((N+delta)//Q)
    return out


def deficit_four_closed(s):
    assert s>=10
    r=s-4;K=tuple(range(4));rows=range(s-1)
    n=lambda i,j:1+(i==j)
    inc=lambda i,J:prod(n(i,j) for j in J)
    P=lambda J,E=():prod(s-sum(n(i,j) for j in J) for i in rows if i not in E)
    subsets=lambda S:(J for t in range(len(S)+1) for J in combinations(S,t))
    F=s*sum((-1)**len(J)*P(J) for J in subsets(K))
    U=sum(inc(i,L)*sum((-1)**len(H)*P(L+H,(i,))
                        for H in subsets(tuple(j for j in K if j not in L)))
          for i in rows for L in combinations(K,2))
    A,B,C=closed_M(s);V=4*(s-5)*A+24*B+4*C
    D=0
    for i,j in combinations(rows,2):
        for L in combinations(K,2):
            num=inc(i,L)*inc(j,tuple(h for h in K if h not in L))*P(K,(i,j))
            assert num%r==0;D+=num//r
    Q=0
    for i in rows:
        num=inc(i,K)*P(K,(i,))
        assert num%(r*r)==0;Q+=num//(r*r)
    return F,U,V,D,Q


def check():
    from deficit_four_cover_agent22 import punctured_cover,deficit_four
    rng=random.Random(2220261203)
    for it in range(150):
        Q=rng.randrange(3,10)
        long=[];short=[]
        for _ in range(rng.randrange(2,5)):
            b=rng.randrange(1,Q//2+1);long.append((Q-b,b))
        for _ in range(rng.randrange(0,4)):
            q=rng.randrange(2,Q);b=rng.randrange(1,q//2+1);short.append((q-b,b))
        path,d=defect_path(long,short)
        f=punctured_cover(0,1,1,long+short)
        assert path==f,(long,short,path,f,d)
    print('general parity path vs exact edge cover: PASS 150')
    for s in range(10,41):
        r=s-4; x=r-1; vals=[]
        for g,t,c in [(s-6,3,1),(s-5,2,1),(s-5,3,0)]:
            E=[(x,1)]*t+[(x,2)]*c
            v=punctured_cover(g,r,1,E)
            w,d=defect_path([(r,1)]*g+[(x,2)]*c,[(x,1)]*t)
            assert v==w
            vals.append(v)
        assert vals==closed_M(s),(s,vals,closed_M(s))
    print('three closed formulas, s=10..40: PASS 93 exact flows')
    for s in [10,11,12,16,30]:
        assert deficit_four_closed(s)==deficit_four(s)
    print('full deficit-four component vectors: PASS 5')


if __name__=='__main__':
    import sys
    if '--check' in sys.argv:
        check()
    else:
        for s in map(int,sys.argv[1:] or ['10','11','12']):
            v=deficit_four_closed(s)
            print(s,v,sum(v))
