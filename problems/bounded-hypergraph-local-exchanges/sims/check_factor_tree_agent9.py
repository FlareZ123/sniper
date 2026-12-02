#!/usr/bin/env python3
"""Finite exact diagnostics for boundary-module forest strong optimality."""
from itertools import combinations, product
from random import Random

def subsets(seq):
    seq = tuple(seq)
    for r in range(len(seq)+1):
        yield from map(frozenset, combinations(seq,r))

def signatures(B, I, edges):
    B,I = frozenset(B),frozenset(I)
    ms,cs = {},{}
    for E in subsets(edges):
        U = frozenset().union(*E)
        if sum(map(len,E)) == len(U):
            T = U & B
            ms[T] = max(ms.get(T,-10**6),len(E))
        if I <= U:
            for T in subsets(U & B):
                cs[T] = min(cs.get(T,10**6),len(E))
    zero = ms[frozenset()]
    m = {T:v-zero for T,v in ms.items() if v>zero}
    m[frozenset()] = 0
    zero = cs[frozenset()]
    c = {T:2*len(T)-(v-zero) for T,v in cs.items()}
    for W,K in ((m,1),(c,2)):
        for T,w in W.items():
            for s in T:
                assert any(R <= T-{s} and x >= w-K for R,x in W.items())
    return m,c

def solve(Bs, Ws, K):
    children = {}
    parent=[]
    seen={0}
    for i,B in enumerate(Bs):
        p, = B & seen
        parent.append(p)
        children.setdefault(p,[]).append(i)
        seen.update(B)
    delta={}
    gain={}
    opt={}
    for v in reversed(sorted(seen)):
        for c in children.get(v,[]):
            best={}
            for T,w in Ws[c].items():
                y=int(v in T)
                score=w-sum(delta[u] for u in T-{v})
                if y not in best or score>best[y][0]:
                    best[y]=(score,T)
            opt[c]=best
            gain[c]=best[1][0]-best[0][0] if 1 in best else None
            assert gain[c] is None or gain[c]<=K
        delta[v]=max([0]+[gain[c] for c in children.get(v,[]) if gain[c] is not None])
    chosen={}
    used={0:False}
    for v in sorted(seen):
        active=None
        if not used[v] and delta[v]>0:
            active=next(c for c in children.get(v,[]) if gain[c]==delta[v])
        for c in children.get(v,[]):
            y=int(c==active)
            T=opt[c][y][1]
            chosen[c]=T
            for u in Bs[c]-{v}:
                used[u]=u in T
    choices=tuple(chosen[i] for i in range(len(Bs)))
    assert sum(map(len,choices))==len(frozenset().union(*choices))
    return choices,sum(W[T] for W,T in zip(Ws,choices))

def brute(Ws):
    best=-1
    count=0
    for Ts in product(*Ws):
        if sum(map(len,Ts))!=len(frozenset().union(*Ts)):
            continue
        count+=1
        best=max(best,sum(W[T] for W,T in zip(Ws,Ts)))
    return best,count

def main():
    rng=Random(90261202)
    samples=300
    counts=[0,0]
    for _ in range(samples):
        Bs=[]; Ws=[[],[]]; nxt=1
        for i in range(rng.randint(1,5)):
            p=rng.randrange(nxt)
            n=rng.randint(0,2)
            B=frozenset([p,*range(nxt,nxt+n)])
            nxt+=n
            I=frozenset([100+3*i+j for j in range(rng.randint(0,3))])
            V=B|I
            possible=[T for T in subsets(V) if 1<=len(T)<=3]
            E=set(rng.sample(possible,min(len(possible),rng.randint(1,7))))
            for v in V-frozenset().union(*E):
                E.add(frozenset([v]))
            m,c=signatures(B,I,tuple(sorted(E,key=lambda t:(len(t),tuple(sorted(t))))))
            Bs.append(B); Ws[0].append(m); Ws[1].append(c)
        for j,K in enumerate([1,2]):
            choices,score=solve(Bs,Ws[j],K)
            b,n=brute(Ws[j]);counts[j]+=n
            assert score==b, (Bs,Ws[j],score,b)
            if j==1:
                assert frozenset().union(*choices)==frozenset().union(*Bs)
    print(f'PASS {samples} random literal-signature factor trees; matching assignments={counts[0]}, cover assignments={counts[1]}')

if __name__=='__main__':
    main()
