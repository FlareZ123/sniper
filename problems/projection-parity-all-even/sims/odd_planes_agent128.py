#!/usr/bin/env python3
"""Exact witnesses for the monomial-height odd-plane obstruction (Agent128)."""
from fractions import Fraction as Q
from itertools import combinations, permutations
from math import gcd,lcm,prod

def sub(a,b): return tuple(x-y for x,y in zip(a,b))
def neg(a): return tuple(-x for x in a)
def dot(a,b): return sum(x*y for x,y in zip(a,b))
def cross(a,b): return (a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0])
def norm(a):
    z=lcm(*(x.denominator for x in map(Q,a)))
    b=tuple(int(x*z) for x in a)
    g=gcd(*b)
    assert g
    b=tuple(x//g for x in b)
    return b if next(x for x in b if x)>0 else neg(b)

def representatives(B):
    Z=(0,)*len(next(iter(B)))
    rep={}
    for a,b in combinations(sorted(B),2):
        E=tuple(sorted((Z,a,b)))
        key=min(tuple(sorted(sub(y,x) for y in E)) for x in E)
        rep[key]=E
    return list(rep.values())

def verify(P,B,scales):
    m=len(P);assert m%2==0
    assert B and B=={neg(b) for b in B} and all(any(b) for b in B)
    P=[(*p,1) for p in P]
    T=[(a,b,c) for a,b,c in combinations(P,3) if dot(a,cross(b,c))]
    def monomial(e):return prod((Q(x)**a for x,a in zip(scales,e)),start=Q(1))
    reps=representatives(B);L=len(B)//2
    assert len(reps)>=L*L
    K={Q(1)}|{sign*monomial(a) for a in B for sign in (-1,1)}
    assert len(K)==4*L+1
    S={tuple(x*k for x in p) for p in P for k in K}
    assert len(S)==m*(4*L+1)
    dirs=set()
    for E in reps:
        f,g,h=map(monomial,E)
        for tri in T:
            for a,b,c in permutations(tri):
                n=norm(tuple(f*x+g*y+h*z for x,y,z in zip(cross(b,c),cross(c,a),cross(a,b))))
                assert n not in dirs,('coincidence',n,E,tri)
                dirs.add(n)
                assert len({dot(n,p) for p in S})%2,('even',n,E,tri)
    print(f'm={m} L={L} S={len(S)} noncollinear triples={len(T)} classes={len(reps)} odd normals={len(dirs)}')
    assert len(dirs)==6*len(T)*len(reps)
    assert len(K)%2==1
    assert (0,0,1) not in dirs

if __name__=='__main__':
    P=[(0,-1),(3,-1),(-4,0),(0,0),(6,0),(-1,1),(2,1),(0,2)]
    for L in range(1,5):
        verify(P,{(a,) for a in range(-L,L+1) if a},[Q(1009,997)])
    verify(P,{(1,0),(-1,0),(0,1),(0,-1)},[Q(1009,997),Q(34981,23143)])
    verify(P,{(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)},[Q(1009,997),Q(34981,23143)])
