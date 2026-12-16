"""Polynomial exact corner-distance and connected-domination distribution."""
from math import comb, factorial
from collections import defaultdict, Counter
from itertools import permutations
from domination_corner_agent1 import literal
import sys

def choices_max(s,a):
    """a-subset of s available consecutive large ranks, count by max offset."""
    if a==0:return [(0,1)]
    return [(v,comb(v-1,a-1)) for v in range(a,s+1)]

def distance_histogram(n):
    if n==1:return {0:1}
    # state m=revealed points; x,y = maximum position, maximum label
    fact=[factorial(i) for i in range(n+1)]
    D=Counter({-1:fact[n-1]}) # first=1 => disconnected; -1 is infinity
    cur={(2,x,y):1 for x in range(2,n+1) for y in range(2,n+1)}
    d=0
    while cur:
        nxt=defaultdict(int)
        for (m,x,y),w in cur.items():
            if x==n or y==n:
                D[d]+=w*fact[n-m];continue
            R=x-m;C=y-m
            assert R>=0 and C>=0
            if R==C==0:
                D[-1]+=w*fact[n-m];continue
            for z in range(max(0,R+C-(n-m)),min(R,C)+1):
                a=C-z;b=R-z
                mm=m+R+C-z
                c=w*comb(R,z)*comb(C,z)*fact[z]*fact[a]*fact[b]
                for dx,cx in choices_max(n-x,a):
                    for dy,cy in choices_max(n-y,b):
                        nxt[mm,x+dx,y+dy]+=c*cx*cy
        cur=nxt;d+=1
    assert sum(D.values())==fact[n],(n,D)
    return dict(D)

def no_edge(n):
    if n==1:return 1
    # A28 exact scalar recurrence
    h=[1,1]
    for k in range(1,n):
        h.append((2*k-2)*h[k]-(k*k-3*k+1)*h[k-1])
    return h[n]

def universal(n):
    # Unique canonical split at first universal vertex by position.
    # All labels bigger than u precede u, all smaller follow u. Earlier
    # universals precisely those in the prefix induced graph. Count disjointly.
    U=[0]
    for j in range(1,n+1):
        U.append(sum((factorial(r)-U[r])*factorial(j-1-r) for r in range(j)))
    return U[n]

def connected_histogram(n):
    if n==1:return {1:1}
    D=distance_histogram(n);U=universal(n);F=factorial(n)-no_edge(n)
    result=Counter({-1:D.get(-1,0),1:U,2:F-U,3:sum(D.get(i,0) for i in (0,1,2))-F})
    for d,w in D.items():
        if d>=3:result[d+1]=w
    assert all(v>=0 for v in result.values())
    assert sum(result.values())==factorial(n)
    return {k:v for k,v in result.items() if v}

def literal_distance(p):
    n=len(p);x=p.index(1);y=p.index(n)
    A={0,x};B={n-1,y}
    seen=set(A);d=0
    while not (seen&B):
        more={i for i in range(n) if any((i-j)*(p[i]-p[j])<0 for j in seen)}-seen
        if not more:return -1
        seen|=more;d+=1
    return d

def check(n):
    D=Counter();H=Counter()
    for p in permutations(range(1,n+1)):
        D[literal_distance(p)]+=1
        g,gc,connected=literal(p)
        H[gc if connected else -1]+=1
    d=distance_histogram(n);h=connected_histogram(n)
    assert d==D,(n,d,D)
    assert h==H,(n,h,H)
    print('PASS',n,'distance',dict(sorted(d.items())),'connected domination',dict(sorted(h.items())),flush=True)

if __name__=='__main__':
    N=int(sys.argv[1]) if len(sys.argv)>1 else 8
    for n in range(1,N+1):check(n)
    for n in map(int,sys.argv[2:]):print(n,connected_histogram(n),flush=True)
