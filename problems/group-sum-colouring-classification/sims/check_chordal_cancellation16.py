#!/usr/bin/env python3
"""Exact diagnostics for the Agent16 2-tree signature theorem (stdlib only)."""
from itertools import product
from math import gcd
from random import Random


def tri(m, s, p, q):
    a,b=p; c,d=q
    return ((m-2)*a*c+s*m*b*d, (m-1)*(a*d+s*b*c))


def norm(a,b):
    g=gcd(a,b)
    if not g:return (0,0)
    return (abs(a)//g,abs(b)//g)


def census(m,N=10):
    """All projective absolute signatures through N internal triangle nodes.
    Parallel sign flips and global scales are irrelevant; signs can be
    absorbed into the next triangle's s (or final root mark choice)."""
    D=[{(1,1)}]; seen=set(D[0])
    for n in range(1,N+1):
        E=set()
        for i in range((n-1)//2+1):
            j=n-1-i
            for p in D[i]:
                for q in D[j]:
                    for s in (-1,1): E.add(norm(*tri(m,s,p,q)))
        for i in range(1,n//2+1):
            for a,b in D[i]:
                for c,d in D[n-i]: E.add(norm(a*c,b*d))
        E-=seen; D.append(E); seen|=E
    t=m-1
    for a,b in seen:
        assert a and t*a!=m*b
        if a!=b: assert gcd(a,t)==1 and b%t==0, (m,a,b)
        # Primitive normalization can divide a common unit modulo t,
        # so the stronger ±1 residue statement belongs to unscaled witnesses,
        # not necessarily their gcd-normalized integer representative.
    return len(seen)


def random_graph(n,rng):
    # Each edge record is directed; new vertices grow on any earlier edge.
    ed={(0,1):[]}
    for w in range(2,n):
        u,v=rng.choice(list(ed)); ed[u,v].append(w)
        ed[u,w]=[]; ed[w,v]=[]
    return ed


def conditional(m,ed,marks):
    def walk(u,v):
        a,b,e=1,1,0
        for w in ed[u,v]:
            A,B,E=walk(u,w); C,D,F=walk(w,v)
            delta=int(w in marks)
            aa,bb=tri(m,(-1)**(delta+F),(A,B),(C,D))
            a*=aa; b*=bb; e=(e+delta+E+F)%2
        return a,b,e
    return walk(0,1)


def literal(m,edges,marks,roots=None):
    n=1+max(max(e) for e in edges); adj=[set() for _ in range(n)]
    for u,v in edges:adj[u].add(v);adj[v].add(u)
    sign=lambda c: 1 if c<m else -1
    colours=[-1]*n; acc=0
    start=0; factor=1
    if roots is not None:
        colours[:2]=roots;start=2
        assert 1 not in adj[0] or roots[0]!=roots[1]
        # Conditional values exclude both root signs by definition.
        assert not ({0,1}&marks)
    def rec(v,w):
        nonlocal acc
        if v==n:acc+=w;return
        forbid={colours[u] for u in adj[v] if colours[u]>=0}
        for c in range(2*m):
            if c in forbid:continue
            colours[v]=c;rec(v+1,w*(sign(c) if v in marks else 1))
        colours[v]=-1
    rec(start,factor)
    return acc


def main():
    rng=Random(161207); cases=0; literal_cases=0
    for m in (2,3,4,5,6,8,12,17):
        for n in range(2,8):
            for _ in range(10):
                ed=random_graph(n,rng); marks={i for i in range(2,n) if rng.getrandbits(1)}
                a,b,e=conditional(m,ed,marks)
                if m>=3:assert a and (m-1)*a not in (m*b,-m*b)
                cases+=1
                if m<=5 and n<=7:
                    assert a==literal(m,ed,marks,(0,1))
                    assert b==literal(m,ed,marks,(0,m))
                    assert (-1)**e*a==literal(m,ed,marks,(m,m+1))
                    assert (-1)**e*b==literal(m,ed,marks,(m,0))
                    literal_cases+=4
    for m in (3,4,5,8,16,31,64,1000):
        for _ in range(1000):
            n=rng.randrange(2,101); ed=random_graph(n,rng)
            marks={i for i in range(2,n) if rng.getrandbits(1)}
            a,b,e=conditional(m,ed,marks)
            assert a and (m-1)*a not in (m*b,-m*b)
            g=gcd(a,b); x,y=a//g,b//g
            if abs(x)!=abs(y): assert gcd(x,m-1)==1 and y%(m-1)==0
            cases+=1
    # Six-vertex chordal, clique-number-three cancelling witness at h=4.
    # Core 0,1; common-neighbour 2; pendant 3; 4-5 adjacent,
    # 4 sees 0, and 5 sees both core vertices.
    edges=[(0,1),(0,2),(1,2),(0,3),(0,4),(0,5),(1,5),(4,5)]
    assert literal(2,edges,set(range(6)))==0
    for m in range(3,10):assert literal(m,edges,set(range(6)))!=0
    # Exact state closure, every normalized signature of minimal size <=10.
    counts={m:census(m,10) for m in (3,4,5,8,16,32)}
    print('PASS',cases,'random signatures;',literal_cases,'literal conditional sums;',sum(counts.values()),'normalized projective states:',counts,'; h=4 witness and h=6..18 nonzeros')

if __name__=='__main__':main()
