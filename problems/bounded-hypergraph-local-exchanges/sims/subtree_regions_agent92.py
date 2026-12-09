#!/usr/bin/env python3
"""Finite diagnostics of rooted-region pruning. Not a proof of limit stages."""
from itertools import product
import random

def check(parent, edges):
    n=len(parent)
    child=[[] for _ in parent]
    for i in range(1,n): child[parent[i]].append(i)
    regions=[None]*n
    for x in reversed(range(n)):
        regions[x]={0}|{(1<<x)|sum(zs) for zs in product(*(regions[y] for y in child[x]))}
    at=[[] for _ in parent]
    for e in edges:
        top=(e&-e).bit_length()-1
        assert e in regions[top]
        at[top].append(e)
    def phi(x,zs):
        r=(1<<x)|sum(zs)
        w=next((e for e in at[x] if e&r==e),None)
        return (0,w) if w is not None else (r,None)
    states=regions[:]
    rounds=0
    while True:
        nxt=[]; witnesses=[]
        for x in range(n):
            images={}
            for zs in product(*(states[y] for y in child[x])):
                z,e=phi(x,zs); images[z]=(zs,e)
            nxt.append(set(images)); witnesses.append(images)
            assert nxt[x] and nxt[x]<=states[x]
            assert all(a&b in nxt[x] for a in nxt[x] for b in nxt[x])
        rounds+=1
        if nxt==states: break
        states=nxt
    selected=[]; marks=0; assigned={0:min(states[0])}
    for x in range(n):
        zs,e=witnesses[x][assigned[x]]
        assigned.update(zip(child[x],zs))
        if assigned[x]==0:
            assert e is not None
            selected.append(e); marks|=1<<x
        else: assert e is None
    assert all(e&marks for e in edges)
    assert all((e&marks).bit_count()==1 for e in selected)
    assert all(not e&f for i,e in enumerate(selected) for f in selected[i+1:])
    assert marks&~sum(selected)==0
    if n<=8:
        dp={0:0}
        for e in edges:
            for used,value in list(dp.items()):
                if used&e==0: dp[used|e]=max(dp.get(used|e,0),value+1)
        assert len(selected)==max(dp.values())==marks.bit_count()
    return rounds

def subtrees(parent):
    for e in range(1,1<<len(parent)):
        top=(e&-e).bit_length()-1
        if all(i==top or e>>parent[i]&1 for i in range(len(parent)) if e>>i&1):
            yield e

def main():
    count=0; maxrounds=0
    for n in range(1,5):
        for ps in product(*(range(i) for i in range(1,n))):
            parent=[-1]+list(ps); possible=list(subtrees(parent))
            for bits in range(1<<len(possible)):
                edges=[e for i,e in enumerate(possible) if bits>>i&1]
                maxrounds=max(maxrounds,check(parent,edges)); count+=1
    print(f'exhaustive: {count} subtree families; max pruning rounds {maxrounds}')
    rng=random.Random(9203)
    for _ in range(1000):
        n=rng.randrange(5,11); parent=[-1]+[rng.randrange(i) for i in range(1,n)]
        p=rng.random(); edges=[e for e in subtrees(parent) if rng.random()<p]
        maxrounds=max(maxrounds,check(parent,edges))
    print(f'random: 1000 subtree families; max pruning rounds {maxrounds}; PASS')
if __name__=='__main__': main()
