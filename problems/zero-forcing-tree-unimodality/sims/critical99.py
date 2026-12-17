#!/usr/bin/env python3
"""Independent exact checks for the critical-deletion identity and tree bound."""
from fractions import Fraction as Q
from itertools import combinations
from functools import lru_cache
from math import comb
import random


def rank_check(n, yes):
    g=[0]*(n+1); bins=[[] for _ in g]; r=0
    for s in range(1<<n):
        if not yes[s]: continue
        k=s.bit_count(); g[k]+=1; bins[k].append(s)
        if all(not yes[s^(1<<i)] for i in range(n) if s>>i&1): r=max(r,k)
    if not g[-1]: return 0
    p=[Q(g[k],comb(n,k)) for k in range(n+1)]
    assert all(p[k]<=p[k+1] for k in range(n))
    checks=0
    for b in range(1,n):
        csum=csq=dsum=0; N=g[b+1]
        if not N: continue
        for s in bins[b+1]:
            el=[i for i in range(n) if s>>i&1]
            crit=[i for i in el if not yes[s^(1<<i)]]
            good=[i for i in el if i not in crit]
            c=len(crit); assert c<=r
            csum+=c; csq+=c*c
            dsum+=2*sum(not yes[s^(1<<i)^(1<<j)] for i,j in combinations(good,2))
        mu=Q(csum,N); var=Q(csq,N)-mu*mu; d=Q(dsum,N)
        assert p[b]==p[b+1]*(1-mu/(b+1))
        assert p[b-1]-2*p[b]+p[b+1]==p[b+1]*(var+mu*mu-mu-d)/(b*(b+1))
        if p[b] and b>=r and r>=1:
            h=(p[b-1]*p[b+1]/p[b]**2)-1
            assert h==((b+1)*var+mu*mu-(b+1)*mu-(b+1)*d)/(b*(b+1-mu)**2)
            assert h<=Q((r-1)**2,4*b*(b-r+1))
            if (r-1)**2*(n-b)<=4*(n+1)*(b-r+1):
                assert g[b]**2>=g[b-1]*g[b+1]
        checks+=1
    if r==0 or (n+1)//2>=r and (r-1)**2*(n-(n+1)//2)<=4*(n+1)*((n+1)//2-r+1):
        assert unimodal(g)
    return checks


def unimodal(g):
    down=False
    for a,b in zip(g,g[1:]):
        if b<a: down=True
        if b>a and down: return False
    return True


def upward(n, generators):
    return [any(s&t==t for t in generators) for s in range(1<<n)]


def literal(n, edges):
    adj=[0]*n
    for i,j in edges: adj[i]|=1<<j; adj[j]|=1<<i
    allmask=(1<<n)-1
    def forces(s):
        while s!=allmask:
            new=s
            for i,a in enumerate(adj):
                if s>>i&1:
                    w=a&~s
                    if w and not w&(w-1): new|=w
            if new==s:return False
            s=new
        return True
    yes=[forces(s) for s in range(1<<n)]
    L=sum(a.bit_count()==1 for a in adj)
    r=max(s.bit_count() for s in range(1<<n) if yes[s] and all(not yes[s^(1<<i)] for i in range(n) if s>>i&1))
    assert r<=2*L-2 if n>1 else r==1
    return yes,r


@lru_cache(None)
def rooted(n):
    if n==1:return ((),)
    ch=[(k,t) for k in range(1,n) for t in rooted(k)]; out=[]
    def rec(i,left,ts):
        if left==0:out.append(tuple(ts));return
        for j in range(i,len(ch)):
            k,t=ch[j]
            if k>left:break
            rec(j,left-k,ts+[t])
    rec(0,n-1,[]);return tuple(out)


def edges(t):
    out=[]; count=0
    def visit(t):
        nonlocal count
        v=count;count+=1
        for x in t:out.append((v,visit(x)))
        return v
    visit(t);return out


def main():
    checks=0; families=0
    for n in range(1,5):
        for f in range(1,1<<(1<<n)):
            yes=[bool(f>>s&1) for s in range(1<<n)]
            if any(yes[s] and not yes[s|(1<<i)] for s in range(1<<n) for i in range(n)):continue
            checks+=rank_check(n,yes);families+=1
    rng=random.Random(99)
    for _ in range(300):
        n=rng.randrange(5,10);gs=[rng.randrange(1<<n) for _ in range(rng.randrange(1,20))]
        checks+=rank_check(n,upward(n,gs));families+=1
    nt=nm=0
    for n in range(1,10):
        for t in rooted(n):
            yes,r=literal(n,edges(t));checks+=rank_check(n,yes);nt+=1;nm+=1<<n
    for L in range(2,7):
        # A long spider: a pair on each of L-1 legs, last leg initially white.
        n=1+5*L; es=[]; seeds=0
        for i in range(L):
            v=0
            for j in range(1,6):
                u=5*i+j;es.append((v,u));v=u
                if i<L-1 and j in (2,3):seeds|=1<<u
        adj=[0]*n
        for i,j in es:adj[i]|=1<<j;adj[j]|=1<<i
        def forces(s):
            while s!=(1<<n)-1:
                new=s
                for i,a in enumerate(adj):
                    if s>>i&1:
                        w=a&~s
                        if w and not w&(w-1):new|=w
                if new==s:return False
                s=new
            return True
        assert seeds.bit_count()==2*L-2 and forces(seeds)
        assert all(not forces(seeds^(1<<i)) for i in range(n) if seeds>>i&1)
    print(f'PASS {families} monotone families, {nt} rooted trees, {nm} literal masks, {checks} exact critical identities, 5 sharp spiders')

if __name__=='__main__':main()
