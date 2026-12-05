#!/usr/bin/env python3
"""Literal certificate for a uniform-delay burning counterexample."""
from collections import deque
from math import isqrt


def graph(m):
    adj = [set() for _ in range(5*m)]
    def edge(u,v):
        adj[u].add(v)
        adj[v].add(u)
    for i in range(m-1):
        edge(i,i+1)
    for i in range(m):
        a,b,c,d = (m+4*i+j for j in range(4))
        edge(i,a)
        edge(a,b)
        edge(i,c)
        edge(c,d)
    return adj


def ball(adj, u, r):
    seen = {u}
    front = {u}
    for _ in range(r):
        front = {v for x in front for v in adj[x]} - seen
        seen |= front
    return seen


def cover(adj, W, B, sources):
    assert all(1 <= i <= B for i in sources)
    return set().union(*(ball(adj,v,(B-i)//W) for i,v in sources.items()))


def ceil_sqrt(x):
    return isqrt(x-1)+1 if x else 0


def main():
    m,W=4,5
    adj=graph(m)
    U=set(range(m,5*m))
    assert all(len(ball(adj,v,1)&U)<=2 for v in range(5*m))
    B=ceil_sqrt(5*m*W)
    assert B==10 and 2*(B-W)+W<len(U)
    # Independent exhaustive enumeration of all five first-round centers.
    from itertools import combinations
    maximum=max(len(set().union(*(ball(adj,v,1) for v in S)) & U)
                for S in combinations(range(5*m), B-W))
    assert maximum==10
    sources={1:1,2:m+4*3,3:m+4*3+2,
             7:m+1,8:m+3,9:m+4*2+1,10:m+4*2+3}
    assert cover(adj,W,11,sources)==set(range(5*m))
    print("20-vertex example: exact weighted burning number 11, conjectured 10.")
    cases=0
    for m in range(1,81):
        adj=graph(m)
        U=set(range(m,5*m))
        assert all(len(ball(adj,v,1)&U)<=2 for v in range(5*m))
        for W in range((4*m+2)//3,2*m+1):
            B=2*m+(W+1)//2
            s=B-W
            assert W<=B<=2*W and m<=s<=2*m
            assert 2*(B-1)-W<4*m
            selected=[m+4*i for i in range(m)]
            selected += [m+4*i+2 for i in range(s-m)]
            sources={i+1:v for i,v in enumerate(selected)}
            uncovered=sorted(set(range(5*m))-cover(adj,W,B,sources))
            assert len(uncovered)<=W
            sources.update({s+i+1:v for i,v in enumerate(uncovered)})
            assert cover(adj,W,B,sources)==set(range(5*m))
            if m%3==0 and W==4*m//3 and m>=12:
                assert B>ceil_sqrt(5*m*W)
            cases+=1
    print(f"PASS: {cases} exact-family parameter cases.")


if __name__ == "__main__":
    main()
