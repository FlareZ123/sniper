#!/usr/bin/env python3
"""Constructive one-page free-order PQ recognition for <=2 weights.
L,H are undirected edges of a finite simple graph, indexed 0..n-1;
all weights in L are strictly smaller than all weights in H.
"""
from collections import deque
from functools import lru_cache
from itertools import combinations, product
from random import Random
import argparse
import time


def adjacency(n, edges):
    g = [set() for _ in range(n)]
    for u,v in edges:
        g[u].add(v)
        g[v].add(u)
    return g


def components(g, vs):
    unseen = set(vs)
    ans = []
    while unseen:
        u = unseen.pop()
        stack = [u]
        cc = [u]
        while stack:
            x = stack.pop()
            for y in g[x] & unseen:
                unseen.remove(y)
                stack.append(y)
                cc.append(y)
        ans.append(cc)
    return ans


def path(g, s, t, blocked=None):
    prev = {s: None}
    q = deque([s])
    while q:
        x = q.popleft()
        if x == t:
            p = []
            while x is not None:
                p.append(x)
                x = prev[x]
            return p[::-1]
        for y in g[x]:
            if y != blocked and y not in prev:
                prev[y] = x
                q.append(y)
    return None


def local_options(C, l, h):
    """List (allowed external closer set, witnessed internal order) pairs.
    Repeated BFS finds separators; a block-cut tree can replace BFS.
    """
    C = set(C)
    if len(C) == 1:
        return [(C, tuple(C))]
    opts = []
    for s in sorted(C):
        for t in sorted(C-{s}):
            P = path(l, s, t)
            assert P is not None
            B = [s] + [v for v in P[1:-1] if path(l,s,t,v) is None] + [t]
            ind = {b:i for i,b in enumerate(B)}
            outside = C - set(B)
            if any(h[u] & outside for u in outside):
                continue
            gaps = [[] for _ in B[:-1]]
            feasible = True
            for D in components(l, outside):
                attach = sorted({ind[b] for u in D for b in l[u] if b in ind})
                assert 1 <= len(attach) <= 2
                if len(attach) == 2:
                    assert attach[1] == attach[0]+1
                    i = attach[0]
                else:
                    i = max(0, attach[0]-1)
                assert 0 <= i < len(gaps)
                if any(ind[b] <= i for u in D for b in h[u] if b in ind):
                    feasible = False
                    break
                gaps[i].extend(sorted(D))
            if feasible:
                order = tuple(x for i,b in enumerate(B[:-1]) for x in [b]+gaps[i])+(t,)
                opts.append((set(B),order))
    return opts


def solve(n, L, H):
    l,h=adjacency(n,L),adjacency(n,H)
    cs=components(l, range(n))
    options=[local_options(C,l,h) for C in cs]
    remaining=set(range(n))
    remaining_cs=set(range(len(cs)))
    reversed_order=[]
    while remaining_cs:
        found=None
        for i in sorted(remaining_cs):
            C=set(cs[i])
            T={u for u in C if h[u] & (remaining-C)}
            for B,order in options[i]:
                if T <= B:
                    found=(i,C,order)
                    break
            if found is not None:
                break
        if found is None:
            return None
        i,C,order=found
        remaining_cs.remove(i)
        remaining-=C
        reversed_order.append(order)
    return tuple(x for order in reversed(reversed_order) for x in order)


def check(n,L,H,order,mandatory=()):
    """Literal strict F.1 comparison, plus mandatory barriers."""
    if len(order)!=n or set(order)!=set(range(n)):
        return False
    p={u:i for i,u in enumerate(order)}
    low=[sorted((p[a],p[b])) for a,b in L]
    for a,b in H:
        r=max(p[a],p[b])
        if any(l<r<s for l,s in low):
            return False
    return all(not any(l<p[u]<s for l,s in low) for u in mandatory)


def brute(n,L,H,mandatory=()):
    """Independent exact subset search using the literal straddle condition."""
    lm=[0]*n
    hm=[0]*n
    for a,b in L:
        lm[a]|=1<<b; lm[b]|=1<<a
    for a,b in H:
        hm[a]|=1<<b; hm[b]|=1<<a
    T=sum(1<<u for u in mandatory)
    full=(1<<n)-1
    @lru_cache(None)
    def dp(P):
        if P==full:
            return ()
        R=full^P
        light=0
        todo=P
        while todo:
            bit=todo&-todo; todo-=bit
            light|=lm[bit.bit_length()-1]
        todo=R
        while todo:
            bit=todo&-todo; todo-=bit
            v=bit.bit_length()-1
            if (hm[v]&P or T&bit) and light&(R^bit):
                continue
            suffix=dp(P|bit)
            if suffix is not None:
                return (v,)+suffix
        return None
    return dp(0)


def weighted_subset(n, edges):
    """General arbitrary-weight exact one-page subset DP, O((n+m)2^n)."""
    g=[[] for _ in range(n)]
    for u,v,w in edges:
        g[u].append((v,w));g[v].append((u,w))
    full=(1<<n)-1
    neg=float('-inf');pos=float('inf')
    @lru_cache(None)
    def dp(P):
        if P==full:return ()
        R=full^P
        vs=[v for v in range(n) if R>>v&1]
        low={};high={}
        m1=m2=pos;arg=None
        for v in vs:
            ws=[w for u,w in g[v] if P>>u&1]
            low[v]=min(ws,default=pos)
            high[v]=max(ws,default=neg)
            if low[v]<m1:
                m2=m1;m1=low[v];arg=v
            elif low[v]<m2:
                m2=low[v]
        for v in vs:
            if high[v] <= (m2 if v==arg else m1):
                rest=dp(P|(1<<v))
                if rest is not None:return (v,)+rest
        return None
    return dp(0)


def weighted_check(n,E,o):
    if len(o)!=n or set(o)!=set(range(n)):return False
    p={v:i for i,v in enumerate(o)}
    e=[(min(p[u],p[v]),max(p[u],p[v]),w) for u,v,w in E]
    return not any(lf<re<rf and we>wf for le,re,we in e for lf,rf,wf in e)


def obstruction_tests():
    from itertools import permutations
    E4=[(1,3,1),(2,3,2),(0,3,3),(0,1,4),(1,2,5)]
    E6=[(0,1,2),(0,3,2),(0,4,3),(1,3,3),(2,3,1),(2,4,1),(2,5,2),(3,4,2),(4,5,3)]
    assert weighted_check(4,E4,(0,2,3,1))
    assert weighted_check(6,E6,(0,1,3,5,2,4))
    def connected_prefix(o):
        for k in range(1,len(o)):
            P=set(o[:k]);reach={o[0]}
            while True:
                new=reach|{u for u,v,w in E4 if v in reach and u in P}|{v for u,v,w in E4 if u in reach and v in P}
                if reach==new:break
                reach=new
            if reach!=P:return False
        return True
    def compact(o):
        p={v:i for i,v in enumerate(o)}
        return max(p[v] for v in (2,3,4))-min(p[v] for v in (2,3,4))==2
    for n,E,prop in ((4,E4,connected_prefix),(6,E6,compact)):
        good=[o for o in permutations(range(n)) if weighted_check(n,E,o)]
        assert len(good)==2 and not any(prop(o) for o in good)
        assert weighted_subset(n,E) in good
        print('obstruction',n,'valid',len(good),'restricted valid',0,flush=True)
    rng=Random(20261206)
    for _ in range(1000):
        n=rng.randrange(1,8)
        E=[(u,v,rng.randrange(-2,4)) for u,v in combinations(range(n),2) if rng.random()<.5]
        ans=weighted_subset(n,E)
        want=next((o for o in permutations(range(n)) if weighted_check(n,E,o)),None)
        assert (ans is None)==(want is None)
        if ans is not None:assert weighted_check(n,E,ans)
    print('PASS general weighted subset: 1000 exhaustive-permutation comparisons',flush=True)


def test(exhaustive_n=5,random_cases=15000):
    obstruction_tests()
    start=time.monotonic()
    count=0
    local_count=0
    infeasible=0
    for n in range(1,exhaustive_n+1):
        E=list(combinations(range(n),2))
        for states in product(range(3),repeat=len(E)):
            L=[e for e,a in zip(E,states) if a==1]
            H=[e for e,a in zip(E,states) if a==2]
            ans=solve(n,L,H)
            want=brute(n,L,H)
            assert (ans is None)==(want is None),(n,L,H,ans,want)
            if ans is not None:
                assert check(n,L,H,ans),(n,L,H,ans)
            else:
                infeasible+=1
            count+=1
        print('exhaustive',n,'total',count,'infeasible',infeasible,flush=True)
    rng=Random(20261205)
    for case in range(random_cases):
        n=rng.randrange(1,13)
        E=list(combinations(range(n),2))
        probabilities=[(.15,.15),(.4,.4),(.05,.8),(.8,.05),(.22,.6),(.6,.22)]
        a,b=probabilities[case%len(probabilities)]
        L=[];H=[]
        for e in E:
            x=rng.random()
            if x<a:L.append(e)
            elif x<a+b:H.append(e)
        ans=solve(n,L,H);want=brute(n,L,H)
        assert (ans is None)==(want is None),(n,L,H,ans,want)
        if ans is not None:assert check(n,L,H,ans)
        else:infeasible+=1
        count+=1
        l,h=adjacency(n,L),adjacency(n,H)
        for C in components(l,range(n)):
            mp={u:i for i,u in enumerate(C)}
            LC=[(mp[u],mp[v]) for u,v in L if u in mp and v in mp]
            HC=[(mp[u],mp[v]) for u,v in H if u in mp and v in mp]
            opts=local_options(C,l,h)
            for chance in (0,.25,.5,.75,1):
                T={u for u in C if rng.random()<chance}
                sol=next((o for B,o in opts if T<=B),None)
                bt=brute(len(C),LC,HC,[mp[u] for u in T])
                assert (sol is None)==(bt is None),(C,L,H,T,opts,bt)
                if sol is not None:
                    assert check(len(C),LC,HC,tuple(mp[u] for u in sol),[mp[u] for u in T])
                local_count+=1
        if case%1000==999:
            print('random',case+1,'total',count,'local',local_count,flush=True)
    print('PASS global',count,'infeasible',infeasible,'local',local_count,'time',round(time.monotonic()-start,3))

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--exhaustive-n',type=int,default=5);p.add_argument('--random',type=int,default=15000)
    args=p.parse_args();test(args.exhaustive_n,args.random)
