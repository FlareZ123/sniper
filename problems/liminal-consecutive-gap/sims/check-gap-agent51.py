"""Regression for chain-of-stars consecutive liminal burning gap.
Bit masks; propagation precedes reveal, cumulative revealed sources legal.
"""
from random import Random
from itertools import combinations
from functools import lru_cache


def chain(k,m):
    s=2*k+2; n=s*m
    adj=[0]*n
    def edge(u,v):
        adj[u]|=1<<v; adj[v]|=1<<u
    for i in range(m):
        c=i*s
        for j in range(1,s): edge(c,c+j)
        if i: edge(c-s,c+1)
    cells=[((1<<s)-1)<<(s*i) for i in range(m)]
    return adj,cells

def bits(x):
    while x:
        b=x&-x; yield b.bit_length()-1; x^=b

def spread(b,adj):
    for i in bits(b): b|=adj[i]
    return b

def greedy(b,r,cov,cells):
    for cell in cells:
        if b& (cell&-cell): cov|=cell
    eligible=r&~b
    for cell in cells:
        if not (cov&cell) and eligible&cell:
            return (eligible&cell)&-(eligible&cell),cov|cell
    return eligible&-eligible,cov

def trial(k,m,rng):
    adj,cells=chain(k,m); allv=(1<<len(adj))-1
    a=k+1; b=r=cov=t=0; laststall=0; q=h=0; pre=0
    while b!=allv:
        t+=1; b=spread(b,adj)
        if b==allv: break
        natural=0
        for cell in cells:
            if not cov&cell and b&(cell&-cell): natural|=cell
        h+=sum(bool(natural&cell) for cell in cells); cov|=natural
        new=rng.sample(list(bits(allv&~(r|b))),min(a,(allv&~(r|b)).bit_count()))
        nr=sum(1<<i for i in new); r|=nr
        pre+=(nr&~cov).bit_count()
        move,c2=greedy(b,r,cov,cells)
        assert move
        if c2!=cov: q+=1
        elif cov!=allv:
            laststall=t; c=q+h
            assert pre<=a*q
            assert a*t==r.bit_count()
            assert 2*a*t<=2*(2*a*c+m-c)-c
        cov=c2; b|=move
    assert 2*a*(t-2)<= (4*a-1)*m,(k,m,t,laststall)
    b=r=0
    for i,cell in enumerate(cells):
        ordinary=list(bits(cell))[2:]
        for batch in (ordinary[:k],ordinary[k:]):
            b=spread(b,adj); nr=sum(1<<j for j in batch)
            assert not b&nr and not r&nr
            r|=nr
            move=1<<rng.choice(list(bits(r&~b))); b|=move
    return t

def exact_greedy(k,m):
    adj,cells=chain(k,m); allv=(1<<len(adj))-1; a=k+1
    @lru_cache(None)
    def go(b,r,cov):
        if b==allv: return 0
        b=spread(b,adj)
        if b==allv: return 1
        u=list(bits(allv&~(b|r))); best=0
        for batch in combinations(u,min(a,len(u))):
            r2=r|sum(1<<i for i in batch)
            v,c2=greedy(b,r2,cov,cells)
            assert v
            best=max(best,1+go(b|v,r2,c2))
        return best
    result=go(0,0,0)
    assert 2*a*(result-2)<=(4*a-1)*m
    return result,go.cache_info().currsize

if __name__=='__main__':
    rng=Random(51); count=0
    for k in range(1,9):
        for m in (1,2,3,5,10,20,50,100):
            for _ in range(12): trial(k,m,rng); count+=1
    print('random upper/lower regressions',count,flush=True)
    for k,m in [(1,1),(1,2),(1,3),(2,1),(2,2),(3,1)]:
        print('exact greedy',k,m,*exact_greedy(k,m),flush=True)
