#!/usr/bin/env python3
"""Seeded finite regression of the entrance-separating closure theorem.
Enumerate *all* eligible cuts and *all* full-chain splits, not only planted cuts.
"""
from random import Random
from itertools import combinations
R = Random(29032658)

def edge(a,b): return tuple(sorted((a,b)))
def mask(xs): return sum(1<<x for x in xs)
def load(S,T): return sum(((S>>a)^(S>>b))&1 for a,b in T)
def cross(A,B,V): return bool(A&B and A&~B and B&~A and V&~(A|B))
def subsets(X):
    s=(X-1)&X
    while s:
        yield s
        s=(s-1)&X

def run(count=1000):
    represented=local=components=interfaces=0
    for trial in range(count):
        n=6+R.randrange(7)
        X=[[i] for i in range(6)]
        for v in range(6,n): X[R.randrange(6)].append(v)
        atoms=[mask(x) for x in X]; V=(1<<n)-1
        # Cube hexagon: each opposite edge pair has total omissions t/3.
        t=6 if trial%3 else 9
        missing=[R.choice((i,i+3)) for i in range(3) for _ in range(t//3)]
        T=[]; entrances=[]; I=[]
        for k in missing:
            trees=[]; left=[]; right=[]
            for x in X:
                if trial%2:
                    trees.append([edge(v,R.choice(x[:j])) for j,v in enumerate(x) if j])
                    left.append(R.choice(x)); right.append(R.choice(x))
                else:
                    trees.append([edge(a,b) for a,b in zip(x,x[1:])])
                    left.append(x[0]); right.append(x[-1])
            I.append(trees); entrances.append((left,right))
            T.append([e for tr in trees for e in tr]+[edge(right[i],left[(i+1)%6]) for i in range(6) if i!=k])
        chains=[]; layers=[]; weights=[]
        for i,A in enumerate(atoms):
            C=sorted((S for S in subsets(A) if all(load(S,I[j][i])==1 and (k==(i-1)%6 or S>>entrances[j][0][i]&1) and (k==i or not(S>>entrances[j][1][i]&1)) for j,k in enumerate(missing))),key=int.bit_count)
            assert all(a&b==a for a,b in zip(C,C[1:])); chains.append(C)
            weights.append(missing.count((i-1)%6)); prev=0
            for s in C+[A]:
                assert s&~prev; layers.append(s&~prev)
                if s!=A: weights.append(0)
                prev=s
        assert len(layers)==len(weights) and sum(weights)==t
        mids=[]; pos=0
        for w in weights: mids.append(2*pos+w);pos+=w
        F=[s for s in range(2,V,2) if 3*sum(load(s,tr) for tr in T)<=5*t]
        def canon(s):return V^s if s&1 else s
        arcs={}
        m=len(layers)
        for i,j in combinations(range(m),2):
            s=canon(sum(layers[i:j]))
            if 3*(weights[i]+weights[j])>=t:
                arcs[s]=(3*((mids[i]+mids[j])%(2*t)))//(2*t)
        C=[]; L=[]
        for s in F:
            if s in arcs:C.append(s)
            else:
                assert any(s&~a==0 or (V^s)&~a==0 for a in layers), (trial,s,layers)
                L.append(s)
            if any(s&a and a&~s for a in atoms):
                if s in arcs:interfaces+=1
        assert all(not cross(a,b,V) or arcs[a]!=arcs[b] for a,b in combinations(C,2))
        assert all(not cross(a,b,V) for a in C for b in L)
        represented+=len(C);local+=len(L);components+=1
    print(f'{components} exact hexagon packs; {represented} circular cuts, {interfaces} split-atom circular cuts, {local} residual cuts: PASS')
if __name__=='__main__':run()
