#!/usr/bin/env python3
"""Finite diagnostic of rayless-occurrence tree-decomposition messages."""
from itertools import product
from random import Random
from check_factor_tree_agent9 import subsets, signatures

EMPTY=frozenset()

def feasible_allocations(option_lists, forbidden):
    for choices in product(*option_lists):
        used=set(forbidden)
        score=0
        for T,w in choices:
            if used.intersection(T): break
            used.update(T); score+=w
        else:
            yield choices,score

def solve(bags, parents, modules, K):
    n=len(bags)
    kids=[[] for _ in bags]
    for t,p in enumerate(parents):
        if p>=0:kids[p].append(t)
    A=[bags[t]&bags[p] if p>=0 else EMPTY for t,p in enumerate(parents)]
    gain=[None]*n; optimal=[None]*n
    for t in reversed(range(n)):
        opts=[tuple(W.items()) for W in modules[t]]+[tuple(gain[c].items()) for c in kids[t]]
        D={}; opt={}
        for U in subsets(A[t]):
            best=None
            for choices,score in feasible_allocations(opts,A[t]-U):
                k=(score,-sum(len(T) for T,w in choices[len(modules[t]):]))
                if best is None or k>best:
                    best=k; opt[U]=choices
            assert best is not None
            D[U]=best[0]
        gain[t]={U:score-D[EMPTY] for U,score in D.items()}
        for U,g in gain[t].items():
            assert 0<=g<=K*len(U)
            for s in U:assert 0<=g-gain[t][U-{s}]<=K
        optimal[t]=opt
    avail={0:EMPTY}; picked={}
    for t in range(n):
        choices=optimal[t][avail[t]]
        picked[t]=choices[:len(modules[t])]
        for c,(U,w) in zip(kids[t],choices[len(modules[t]):]):
            avail[c]=U
            assert all(gain[c][U]>gain[c][U-{s}] for s in U)
    used=set()
    for cs in picked.values():
        for T,w in cs:
            assert not used.intersection(T)
            used.update(T)
    descendants=[set(T for C,w in picked[t] for T in C) for t in range(n)]
    for t in reversed(range(n)):
        for c in kids[t]:descendants[t]|=descendants[c]
        assert descendants[t]&A[t]==avail[t]
    return sum(w for cs in picked.values() for T,w in cs)

def brute(modules):
    opts=[tuple(W.items()) for ms in modules for W in ms]
    ans=-1; count=0
    for cs,score in feasible_allocations(opts,EMPTY):
        ans=max(ans,score);count+=1
    return ans,count

def main():
    rng=Random(90261204)
    counts=[0,0]; overlaps=0; cases=250
    for z in range(cases):
        n=rng.randint(2,6)
        nxt=0; bags=[]; parents=[]
        M=[[],[]]
        for t in range(n):
            p=rng.randrange(t) if t else -1; parents.append(p)
            inherited=set(rng.sample(sorted(bags[p]),rng.randint(0,min(2,len(bags[p]))))) if p>=0 else set()
            if p>0 and inherited&bags[parents[p]]:overlaps+=1
            new=set(range(nxt,nxt+rng.randint(1,2)));nxt=max(new)+1
            B=frozenset(inherited|new);bags.append(B)
            Ws=[[],[]]
            for j in range(rng.randint(1,2) if t<3 else 1):
                D=frozenset(rng.sample(sorted(B),rng.randint(1,min(3,len(B)))))
                I=frozenset([100+10*t+3*j+i for i in range(rng.randint(0,2))]); V=D|I
                es=[T for T in subsets(V) if 1<=len(T)<=3]
                E=set(rng.sample(es,min(5,len(es))))
                for v in V-frozenset().union(*E):E.add(frozenset([v]))
                m,c=signatures(D,I,tuple(sorted(E,key=lambda T:(len(T),tuple(sorted(T))))))
                Ws[0].append(m);Ws[1].append(c)
            for k in range(2):M[k].append(Ws[k])
        for j,K in enumerate([1,2]):
            value=solve(bags,parents,M[j],K)
            b,num=brute(M[j]);counts[j]+=num
            assert b==value,(z,j,b,value)
    print(f'PASS {cases} overlapping-bag trees, {overlaps} overlapping consecutive adhesions; {counts[0]} matching and {counts[1]} cover feasible global configurations')
if __name__=='__main__':main()
