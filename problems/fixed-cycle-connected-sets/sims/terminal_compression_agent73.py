#!/usr/bin/env python3
"""Literal finite diagnostics of weighted terminal compression (stdlib only).

The theorem is proved analytically; these tests check the state formulae, parse,
compression, exact cycle invariants, core bound, and all extremal weight rays.
"""
from collections import Counter
from dataclasses import dataclass
from fractions import Fraction as Q
from itertools import combinations
from random import Random


@dataclass(frozen=True)
class Atom:
    r: int
    edges: tuple


@dataclass(frozen=True)
class Tail:
    side: int
    child: object


@dataclass(frozen=True)
class Node:
    direct: bool
    twins: int
    branches: tuple


def edge(a,b):
    return (min(a,b),max(a,b))


def build(node):
    edges=[]; nxt=2
    def allocate():
        nonlocal nxt
        z=nxt; nxt+=1; return z
    def rec(h,u,v):
        if h.direct: edges.append(edge(u,v))
        for _ in range(h.twins):
            c=allocate(); edges.extend((edge(u,c),edge(v,c)))
        for b in h.branches:
            if isinstance(b,Tail):
                c=allocate()
                edges.append(edge((u,v)[b.side],c))
                rec(b.child, c if b.side==0 else u, c if b.side==1 else v)
            else:
                mp=[u,v]+[allocate() for _ in range(b.r)]
                edges.extend(edge(mp[i],mp[j]) for i,j in b.edges)
    rec(node,0,1)
    assert len(set(edges))==len(edges)
    return nxt,tuple(sorted(edges))


def adj(n,edges):
    a=[0]*n
    for u,v in edges:
        a[u]|=1<<v; a[v]|=1<<u
    return a


def reach(a,mask,roots):
    seen=front=roots
    while front:
        x=front&-front; front^=x
        new=a[x.bit_length()-1]&mask&~seen
        seen|=new; front|=new
    return seen==mask


def literal(n,edges):
    a=adj(n,edges); r=n-2
    u=v=z=f=j=0
    for t in range(1<<r):
        s=t<<2
        u+=reach(a,s|1,1); v+=reach(a,s|2,2)
        z+=reach(a,s|3,3); f+=reach(a,s|3,1)
        j+=bool(s) and reach(a,s,s&-s)
    return tuple(Q(x,1<<r) for x in (u,v,z,f,1,j))


def paths_and_coverage(n,edges):
    a=adj(n,edges); p=0; cover=set()
    def dfs(v,seen,path):
        nonlocal p
        if v==1:
            p+=1; cover.update(path); return
        cand=a[v]&~seen
        while cand:
            x=cand&-cand; cand^=x; w=x.bit_length()-1
            dfs(w,seen|x,path+[edge(v,w)])
    dfs(0,1,[])
    return p,cover


def cycle_count(n,edges):
    a=adj(n,edges)
    def dfs(s,v,seen,length):
        c=int(length>=3 and bool(a[v]&(1<<s)))
        cand=a[v]&~seen&~((1<<(s+1))-1)
        while cand:
            x=cand&-cand; cand^=x
            c+=dfs(s,x.bit_length()-1,seen|x,length+1)
        return c
    c=sum(dfs(s,s,1<<s,1) for s in range(n))
    assert c%2==0
    return c//2


def path_signature(n,edges):
    p,cover=paths_and_coverage(n,edges)
    assert p>0 and cover==set(edges)
    assert len(set(x for e in edges for x in e))==n
    d=cycle_count(n,edges)
    return n-2,p,p*(p-1)//2-d


def signature(h):
    r=p=h.twins; p+=int(h.direct); D=0
    for b in h.branches:
        if isinstance(b,Tail):
            rr,pp,dd=signature(b.child); rr+=1
        else:
            rr,pp,dd=path_signature(b.r+2,b.edges)
        r+=rr; p+=pp; D+=dd
    return r,p,D


def markers(h):
    q=int(not h.direct); k=R=P=0
    for b in h.branches:
        if isinstance(b,Tail):
            qq,kk,RR,PP=markers(b.child)
            q+=qq; k+=kk; R+=RR; P+=PP
        else:
            rr,pp,dd=path_signature(b.r+2,b.edges)
            assert dd>=3 and pp<=4*(dd//3)
            k+=1; R+=rr; P+=pp
    return q,k,R,P


def count_core(h):
    n=2; nodes=1
    for b in h.branches:
        if isinstance(b,Tail):
            s,t=count_core(b.child); n+=s-1; nodes+=t
        else: n+=b.r
    return n,nodes


def parallel(x,y):
    U,V,Z,F,E,J=x; u,v,z,f,e,j=y
    return (U*u,V*v,Z*z,Z*z-(Z-F)*(z-f),E*e,J*e+E*j)


def tail(x,side):
    if side==0:
        u,v,z,f,e,j=tail((x[1],x[0],*x[2:]),1)
        return (v,u,z,f,e,j)
    U,V,Z,F,E,J=x
    return ((U+F)/2,(E+V)/2,(U+Z)/2,F/2,E/2,(J+V)/2)


def stats(h):
    m=h.twins; E=Q(1,1<<m)
    x=(Q(1),Q(1),Q(1),Q(1) if h.direct else 1-E,E,m*E)
    for b in h.branches:
        y=tail(stats(b.child),b.side) if isinstance(b,Tail) else literal(b.r+2,b.edges)
        x=parallel(x,y)
    return x


def parse(n,edges):
    def rec(es,u,v):
        direct=edge(u,v) in es; rest=set(es)-{edge(u,v)}
        todo={z for e in rest for z in e}-{u,v}; groups=[]
        while todo:
            w=min(todo); group={w}; front=[w]; todo.remove(w)
            while front:
                x=front.pop()
                for y in list(todo):
                    if edge(x,y) in rest:
                        group.add(y); front.append(y); todo.remove(y)
            groups.append(group)
        m=0; branches=[]
        for g in groups:
            es1={e for e in rest if set(e)<=g|{u,v}}
            Nu={x for x in g if edge(u,x) in es1}; Nv={x for x in g if edge(v,x) in es1}
            assert Nu and Nv
            if len(g)==1:
                m+=1; continue
            if len(Nu)==1:
                c=next(iter(Nu)); branches.append(Tail(0,rec(es1-{edge(u,c)},c,v)))
            elif len(Nv)==1:
                c=next(iter(Nv)); branches.append(Tail(1,rec(es1-{edge(v,c)},u,c)))
            else:
                labels=[u,v]+sorted(g); mp={x:i for i,x in enumerate(labels)}
                branches.append(Atom(len(g),tuple(sorted(edge(mp[x],mp[y]) for x,y in es1))))
        assert direct or m or branches
        return Node(direct,m,tuple(branches))
    return rec(set(edges),0,1)


def compress(h,counters):
    m=h.twins; branches=[]
    for b in h.branches:
        if isinstance(b,Atom): branches.append(b); continue
        q,k,_,_=markers(b.child)
        if not (q or k):
            rr,pp,dd=signature(b.child)
            assert rr+1==pp and dd==0
            m+=pp; counters['sterile']+=1
        else:
            branches.append(Tail(b.side,compress(b.child,counters)))
    h=Node(h.direct,m,tuple(branches))
    while h.direct and len(h.branches)==1 and isinstance(h.branches[0],Tail) and h.branches[0].child.direct:
        child=h.branches[0].child
        h=Node(True,h.twins+1+child.twins,child.branches)
        counters['unary']+=1
    return h


# Extreme rays of c+d >= a,b >= g >= 0 (and all coefficients nonnegative).
WEIGHTS=[(a,b,c,1-c,0,g) for c in (0,1) for a,b,g in ((0,0,0),(1,0,0),(0,1,0),(1,1,0),(1,1,1))]+[(0,0,0,0,1,0)]


def compare(n,edges,counters):
    sig=path_signature(n,edges)
    h=parse(n,edges); assert signature(h)==sig
    x=literal(n,edges); assert stats(h)==x
    r,p,D=sig; beta=r-p+1+4*(D//3)
    q,k,R,P=markers(h)
    assert q+R==r-p+1+P<=beta
    if D==0:
        assert x[5]-r*x[4]<=2-x[0]-x[1]
        counters['zero-deficit']+=1
    h2=compress(h,counters); n2,e2=build(h2)
    assert signature(h2)==sig and path_signature(n2,e2)==sig
    y=literal(n2,e2); assert stats(h2)==y
    core,nodes=count_core(h2)
    assert core<=max(2,3*beta) and nodes<=max(1,3*beta-1)
    for w in WEIGHTS:
        gain=sum(a*(b-c) for a,b,c in zip(w,y,x))
        assert gain>=0,(n,edges,h,h2,x,y,w)
    counters['networks']+=1; counters['ray-checks']+=len(WEIGHTS)


def labelled(counters):
    for n in range(2,6):
        pairs=list(combinations(range(n),2))
        for mask in range(1<<len(pairs)):
            es=tuple(e for j,e in enumerate(pairs) if mask>>j&1)
            p,c=paths_and_coverage(n,es)
            if p and c==set(es) and len({x for e in es for x in e})==n:
                compare(n,es,counters)
    print('all admissible labelled n<=5, fixed ordered roots: ',dict(counters),flush=True)


def random_grammar(counters):
    rng=Random(73012026)
    diamond=Atom(2,((0,2),(0,3),(1,2),(1,3),(2,3)))
    diamond_sub=Atom(3,((0,2),(0,3),(1,2),(1,3),(2,4),(3,4)))
    two_cycles=Atom(3,((0,2),(0,3),(2,3),(1,2),(1,4),(2,4)))
    k33=Atom(4,tuple((i,j) for i in (0,1,2) for j in (3,4,5)))
    atoms=(diamond,diamond_sub,two_cycles,k33)
    def sample(budget):
        direct=bool(rng.randrange(2)); m=rng.randrange(min(3,budget)+1); budget-=m
        branches=[]
        while budget and rng.random()<.78:
            if budget>=2 and rng.random()<.25:
                choices=[a for a in atoms if a.r<=budget]
                a=rng.choice(choices); branches.append(a); budget-=a.r
            else:
                size=rng.randrange(budget)
                branches.append(Tail(rng.randrange(2),sample(size))); budget-=size+1
        if not(direct or m or branches): direct=True
        return Node(direct,m,tuple(branches))
    for _ in range(1200):
        h=sample(rng.randrange(1,13)); n,es=build(h)
        compare(n,es,counters)
    for side in (0,1):
        for m in range(4):
            for k in range(4):
                h=Node(True,m,(Tail(side,Node(True,k,(diamond,))),))
                n,es=build(h); compare(n,es,counters)
    print('combined labelled, seeded random, targeted contractions: ',dict(counters),flush=True)


if __name__=='__main__':
    c=Counter(); labelled(c); random_grammar(c)
    assert c['sterile'] and c['unary']
    print('PASS weighted compression, all extreme rays, exact invariants and core bounds')
