#!/usr/bin/env python3
"""Exact diagnostics for mixed/nonunit exceptional supports (Agent 81).
Only finite regression checks; the accompanying proof covers unbounded orders.
"""
from math import gcd
from itertools import combinations
import argparse
import random


def equation_bits(n, a, b, A, B):
    """Return missing-color assignment on matching support, or raise."""
    V = [(s+d) % n for s in A for d in (0, a)]
    W = [(s+d) % n for s in B for d in (0, b)]
    assert len(set(V)) == len(V) == len(W) == len(set(W))
    assert set(V) == set(W)
    adj = {v: [] for v in V}
    for step, starts in ((a, A), (b, B)):
        h = gcd(n, step)
        L = n // h
        iv = pow(step // h, -1, L)
        groups = [[] for _ in range(h)]
        for s in starts:
            c = s % h
            groups[c].append((((s-c)//h*iv) % L, s))
        for ss in groups:
            assert ss
            ss.sort()
            for (p,s),(q,u) in zip(ss, ss[1:]+ss[:1]):
                v = (s+step) % n
                z = ((q-p) % L or L) % 2
                adj[v].append((u,z))
                adj[u].append((v,z))
    bits = {}
    for v in V:
        if v in bits:
            continue
        bits[v] = 0
        todo = [v]
        while todo:
            x = todo.pop()
            for y,z in adj[x]:
                w = bits[x] ^ z
                if y in bits:
                    assert bits[y] == w, (n,a,b,A,B,x,y)
                else:
                    bits[y] = w
                    todo.append(y)
    return bits


def verify_coloring(n,a,b,A,B):
    bits = equation_bits(n,a,b,A,B)
    colors = []
    for step,starts in ((a,A),(b,B)):
        starts = set(starts)
        d = {s: 2 for s in starts}
        for s in starts:
            v = (s+step) % n
            c = 1-bits[v]
            while v not in starts:
                assert v not in d
                d[v] = c
                c ^= 1
                v = (v+step) % n
            assert bits[v] == c
        assert len(d) == n
        colors.append(d)
    for x in range(n):
        ca = {colors[0][x], colors[0][(x-a)%n]}
        cb = {colors[1][x], colors[1][(x-b)%n]}
        assert len(ca) == len(cb) == 2 and ca == cb
    # Each color is 0/2-regular and alternates the disjoint simple factors.
    return len(bits)


def alt_cycle(n,a,b,signs):
    A=[]; B=[]; x=0
    for s in signs:
        A.append(x)
        y=(x+a)%n
        x=(y+s*b)%n
        B.append(y if s==1 else x)
    assert x==0
    return A,B


def mixed(n,a,b):
    assert gcd(n,a)==1 and gcd(n,b)>1
    bn=b*pow(a,-1,n)%n
    g=gcd(n,bn); m=n//g
    k=min(bn//g,m-bn//g)
    step=g*k
    if (m,k) in ((3,1),(5,2)):
        signs=[1,-1]*((g-3)//2)+([-1,-1,1] if m==3 else [-1]*3)
        A,B=alt_cycle(n,1,step,signs)
    else:
        z=2 if k%2 else (3 if 3*k<m else 4)
        t=k*z%m; u=(t+k)%m
        assert t>k and len({0,k,t,u})==4
        assert (z-(t-k+1))%2==0
        A=[i for i in range(0,g-1,2)]+[i+step for i in range(0,g-1,2)]+[g*t+g-2,g*u+g-2]
        B=list(range(g-1))+[g*t+g-2,g*t+g-1]
    # Map normalized coordinates back; reverse B starts if orientation differs.
    A=[a*x%n for x in A]; B=[a*x%n for x in B]
    if a*step%n != b:
        assert a*step%n == (-b)%n
        B=[(x-b)%n for x in B]
    assert 2*len(A)<=2*g+2
    return A,B


def both_nonunit(n,a,b):
    p=gcd(n,a); q=gcd(n,b)
    assert p>1 and q>1 and gcd(p,q)==1
    T=n//(p*q)
    if T==1:
        if p>q:
            B,A=both_nonunit(n,b,a)
            return A,B
        # q A moves, each column exactly once, p net positive B moves.
        A,B=alt_cycle(n,a,b,[1,-1]*((q-p)//2)+[1]*p)
        assert 2*len(A)==2*q
        return A,B
    delta=p*q
    alpha=(delta//p*pow(a//p,-1,n//p))%(n//p)
    beta=(delta//q*pow(b//q,-1,n//q))%(n//q)
    assert alpha%q==0 and beta%p==0 and alpha>0 and beta>0
    same=(alpha-beta)%2==0
    y=(b+(a if same else -a)+delta)%n
    squares=[0,y]+[r*b%n for r in range(3,p-1,2)]
    squares += [c*a%n for c in (range(3,q-1,2) if same else range(2,q-2,2))]
    A=[(x+d)%n for x in squares for d in (0,b)]
    B=[(x+d)%n for x in squares for d in (0,a)]
    assert 2*len(A)==2*(p+q-2)
    return A,B


def check(n,a,b):
    h=gcd(n,gcd(a,b)); n//=h; a//=h; b//=h
    p=gcd(n,a); q=gcd(n,b)
    if p==q==1:
        return None
    if p==1:
        A,B=mixed(n,a,b)
        bound=2*q+2
    elif q==1:
        B,A=mixed(n,b,a)
        bound=2*p+2
    else:
        A,B=both_nonunit(n,a,b)
        bound=2*max(p,q) if n==p*q else 2*(p+q-2)
    s=verify_coloring(n,a,b,A,B)
    assert s<=bound
    return 'mixed' if min(p,q)==1 else ('product' if n==p*q else 'core')


def main():
    ap=argparse.ArgumentParser(); ap.add_argument('--max-n',type=int,default=101); ap.add_argument('--random',type=int,default=2000); ap.add_argument('--seed',type=int,default=81)
    args=ap.parse_args(); counts={}
    def run(n,a,b):
        v=check(n,a,b)
        if v is not None:counts[v]=counts.get(v,0)+1
    for n in range(7,args.max_n+1,2):
        for a,b in combinations(range(1,(n+1)//2),2):run(n,a,b)
    rng=random.Random(args.seed)
    for _ in range(args.random):
        n=2*rng.randrange(4,2000)+1
        a,b=rng.sample(range(1,(n+1)//2),2)
        run(n,a,b)
    print('PASS',counts,'total',sum(counts.values()),'seed',args.seed)

if __name__=='__main__':main()
