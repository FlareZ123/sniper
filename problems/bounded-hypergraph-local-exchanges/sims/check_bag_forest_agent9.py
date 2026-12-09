#!/usr/bin/env python3
"""Finite diagnostic of bag-state telescoping, via literal module signatures."""
from itertools import product
from random import Random
from check_factor_tree_agent9 import subsets, signatures

def choices(Ws):
    out=[]
    for Ts in product(*Ws):
        U=frozenset().union(*Ts)
        if sum(map(len,Ts))==len(U):
            out.append((U,sum(W[T] for W,T in zip(Ws,Ts))))
    return out

def optimum(configs, groups, parents, kids, K):
    n=len(groups); children=[[] for _ in groups]
    for c,p in enumerate(parents):
        children[p].append(c)
    h={}; gains={}; witness={}; opt={}
    for a in range(n-1,-1,-1):
        G=groups[a]
        for c in children[a]:
            best={}
            for i,(U,w) in enumerate(configs[c]):
                T=U&G
                adj=w-sum(h[b][U&groups[b]] for b in kids[c])
                if T not in best or adj>best[T][0]:
                    best[T]=(adj,i)
            z=best[frozenset()][0]
            gains[c]={T:v-z for T,(v,i) in best.items()}
            witness[c]={T:i for T,(v,i) in best.items()}
            for T,w in gains[c].items():
                for s in T:
                    assert any(R<=T-{s} and x>=w-K for R,x in gains[c].items())
        states={}; opt[a]={}
        for P in subsets(G):
            best=None
            for Ts in product(*(gains[c] for c in children[a])):
                U=frozenset().union(*Ts)
                if P&U or sum(map(len,Ts))!=len(U):continue
                score=sum(gains[c][T] for c,T in zip(children[a],Ts))
                if best is None or score>best[0]:best=(score,Ts)
            assert best is not None
            states[P],opt[a][P]=best
        h[a]={P:states[frozenset()]-v for P,v in states.items()}
        for P,w in h[a].items():
            assert w>=0
            for s in G-P:
                assert 0<=h[a][P|{s}]-w<=K
    picked={}; P={0:frozenset()}
    for a,G in enumerate(groups):
        for c,T in zip(children[a],opt[a][P[a]]):
            i=witness[c][T]
            U,w=configs[c][i]
            picked[c]=(U,w)
            for b in kids[c]:P[b]=U&groups[b]
    return sum(w for U,w in picked.values()),tuple(picked.values())

def brute(configs):
    ans=-1; count=0
    for ts in product(*configs):
        if sum(len(U) for U,w in ts)!=len(frozenset().union(*(U for U,w in ts))):continue
        count+=1
        ans=max(ans,sum(w for U,w in ts))
    return ans,count

def main():
    rng=Random(90261203);cases=180;counts=[0,0]
    for z in range(cases):
        groups=[];nxt=0
        def group():
            nonlocal nxt
            k=rng.randint(1,2)
            groups.append(frozenset(range(nxt,nxt+k)));nxt+=k
            return len(groups)-1
        group();parents=[];kids=[];configs=[[],[]]
        for c in range(rng.randint(1,4)):
            p=rng.randrange(len(groups));parents.append(p)
            bs=[group() for _ in range(rng.randint(0,2))];kids.append(bs)
            B=frozenset().union(*(groups[a] for a in [p,*bs]))
            Ws=[[],[]]
            for j in range(rng.randint(1,2)):
                D=frozenset(rng.sample(sorted(B),rng.randint(1,min(3,len(B)))))
                I=frozenset([100+10*c+3*j+i for i in range(rng.randint(0,2))])
                V=D|I
                E=set(rng.sample([T for T in subsets(V) if 1<=len(T)<=3],min(5,2**len(V)-1 if len(V)<=3 else 5)))
                for v in V-frozenset().union(*E):E.add(frozenset([v]))
                m,q=signatures(D,I,tuple(sorted(E,key=lambda t:(len(t),tuple(sorted(t))))))
                Ws[0].append(m);Ws[1].append(q)
            for j in [0,1]:configs[j].append(choices(Ws[j]))
        for j,K in enumerate([1,2]):
            val,picked=optimum(configs[j],groups,parents,kids,K)
            b,n=brute(configs[j]);counts[j]+=n
            assert val==b,(z,j,val,b)
            assert sum(len(U) for U,w in picked)==len(frozenset().union(*(U for U,w in picked)))
    print(f'PASS {cases} finite bag-piece forests; {counts[0]} matching and {counts[1]} cover feasible global configurations')

if __name__=='__main__':main()
