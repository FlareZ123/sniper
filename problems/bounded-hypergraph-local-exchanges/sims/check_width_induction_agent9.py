#!/usr/bin/env python3
"""Finite diagnostics for pivot-piece decomposition and essential messages."""
from itertools import product
from random import Random
from check_factor_tree_agent9 import subsets, signatures
EMPTY=frozenset()

def feasible(opts, forbidden=EMPTY):
    for C in product(*opts):
        used=set(forbidden); score=0
        for T,w in C:
            if used.intersection(T):break
            used.update(T);score+=w
        else:yield C,score

def partition(B,p):
    n=len(B); depth=[0]*n; children=[[] for _ in B]; birth={}
    for t,b in enumerate(B):
        if p[t]>=0:
            depth[t]=depth[p[t]]+1;children[p[t]].append(t)
        for s in b:birth.setdefault(s,t)
    groups=[];pp=[];A=[];pivot=[];owner={}
    def walk(r,par):
        q=len(groups);groups.append([]);pp.append(par)
        A.append(B[r]&B[p[r]] if par>=0 else EMPTY)
        v=min(B[r],key=lambda s:(depth[birth[s]],s)) if B[r] else None
        pivot.append(v)
        def collect(t):
            owner[t]=q;groups[q].append(t)
            for c in children[t]:
                if v is not None and v in B[c]:collect(c)
                else:walk(c,q)
        collect(r)
    walk(0,-1)
    assert len(owner)==n
    for q,G in enumerate(groups):
        assert pivot[q] is None or all(pivot[q] in B[t] for t in G)
        if pp[q]>=0:assert pivot[pp[q]] not in set().union(*(B[t] for t in G))
    for s,b in birth.items():
        home=owner[b]
        for q,G in enumerate(groups):
            if not any(s in B[t] for t in G):continue
            chain=[];r=q
            while r!=home:
                assert s in A[r]
                chain.append(pivot[r]);r=pp[r]
            assert all(v in B[b] for v in chain)
            assert len(chain)==len(set(chain))
    return groups,pp,A

def solve(B,p,M,K):
    G,pp,A=partition(B,p)
    kids=[[] for _ in G]
    for q,r in enumerate(pp):
        if r>=0:kids[r].append(q)
    W=[[w for t in ts for w in M[t]] for ts in G]
    g={}; witness={}; essential={}
    for q in reversed(range(len(G))):
        opts=[tuple(w.items()) for w in W[q]]+[tuple(essential[c].items()) for c in kids[q]]
        D={};wit={}
        for U in subsets(A[q]):
            s,cs=max((s,C) for C,s in feasible(opts,A[q]-U))
            D[U]=s;wit[U]=cs
        g[q]={U:s-D[EMPTY] for U,s in D.items()}
        for U,s in g[q].items():
            assert 0<=s<=K*len(U)
            for v in U:assert 0<=s-g[q][U-{v}]<=K
        essential[q]={U:s for U,s in g[q].items() if all(s>g[q][U-{v}] for v in U)}
        for U in g[q]:
            assert any(R<=U and s==g[q][U] for R,s in essential[q].items())
        for U,s in essential[q].items():
            for v in U:assert any(R<=U-{v} and t>=s-K for R,t in essential[q].items())
        witness[q]=wit
    avail={0:EMPTY};actual={};score=0; used=set()
    for q in range(len(G)):
        C=witness[q][avail[q]];local=C[:len(W[q])]
        for T,s in local:
            assert not used.intersection(T);used.update(T);score+=s
        actual[q]=set().union(*(T for T,s in local))
        for c,(U,s) in zip(kids[q],C[len(W[q]):]):avail[c]=U
    for q in reversed(range(len(G))):
        for c in kids[q]:actual[q]|=actual[c]
        assert actual[q]&A[q]==avail[q]
    return score,len(G)

def main():
    rng=Random(90261205);cases=220;counts=[0,0];pieces=0;maxsize=0
    for z in range(cases):
        n=rng.randint(2,7);B=[];p=[];M=[[],[]];nxt=0
        for t in range(n):
            par=rng.randrange(t) if t else -1;p.append(par)
            old=set(rng.sample(sorted(B[par]),rng.randint(0,min(3,len(B[par]))))) if par>=0 else set()
            new=set(range(nxt,nxt+rng.randint(1,min(2,4-len(old)))));nxt=max(new)+1
            bag=frozenset(old|new);B.append(bag);maxsize=max(maxsize,len(bag))
            Ms=[[],[]]
            for j in range(2 if t==0 else 1):
                D=frozenset(rng.sample(sorted(bag),rng.randint(1,min(3,len(bag)))))
                I=frozenset([100+10*t+3*j+i for i in range(rng.randint(0,2))]);V=D|I
                es=[T for T in subsets(V) if 1<=len(T)<=3]
                E=set(rng.sample(es,min(5,len(es))))
                for v in V-frozenset().union(*E):E.add(frozenset([v]))
                m,c=signatures(D,I,tuple(sorted(E,key=lambda T:(len(T),tuple(sorted(T))))))
                Ms[0].append(m);Ms[1].append(c)
            for k in range(2):M[k].append(Ms[k])
        for j,K in enumerate([1,2]):
            ans,num=solve(B,p,M[j],K)
            if j==0:pieces+=num
            best=-1;count=0
            for C,s in feasible([tuple(w.items()) for ms in M[j] for w in ms]):
                best=max(best,s);count+=1
            counts[j]+=count;assert best==ans,(z,j,best,ans)
    print(f'PASS {cases} width <= {maxsize-1} trees; {pieces} pivot pieces; {counts[0]} matching and {counts[1]} covering feasible configurations')
if __name__=='__main__':main()
