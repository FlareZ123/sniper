#!/usr/bin/env python3
"""Finite exact tests of planar leaf forcing and monotone-DNF approximation gadgets."""
from itertools import combinations, product
from random import Random
from check_critical import mkgraph, valid


def planar_gadget(n,E):
    m=len(E); adj=mkgraph(n+2*m, [(v,n+i) for i,e in enumerate(E) for v in e]+[(n+i,n+m+i) for i in range(m)])
    return adj,[1]*n+[3]*m+[1]*m


def planar_checks():
    cases=sets=0
    for n in range(2,5):
        E=list(combinations(range(n),2))
        for mask in range(1<<len(E)):
            G=[e for i,e in enumerate(E) if mask>>i&1]
            if len(set(v for e in G for v in e))<n:continue
            m=len(G);adj,f=planar_gadget(n,G)
            opt=min(len(T) for r in range(n+1) for T in combinations(range(n),r) if all(set(e)&set(T) for e in G))
            best=len(adj)
            for k in range(1<<len(adj)):
                S={i for i in range(len(adj)) if k>>i&1}
                if not valid(adj,f,S):continue
                best=min(best,len(S));assert set(range(n,n+m))<=S
                T=S&set(range(n))
                for i,e in enumerate(G):
                    if not set(e)&T:
                        assert n+m+i in S;T.add(e[0])
                assert len(T)<=len(S)-m and all(set(e)&T for e in G);sets+=1
            assert best==m+opt;cases+=1
    return cases,sets


def dnf_gadget(n,clauses,B=None):
    # Each clause is a list of nonempty subsets of labels, each a witness.
    terms=[(j,tuple(t)) for j,C in enumerate(clauses) for t in C]
    m=len(clauses);D=1+max(sum(i in t for j,t in terms) for i in range(n));A=3*m+D+1
    B=B or 4*(D+A+1)
    W=list(range(n,n+len(terms)));R=list(range(n+len(W),n+len(W)+m))
    RL=list(range(R[-1]+1,R[-1]+1+m));z=RL[-1]+1;zl=z+1;P=list(range(zl+1,zl+1+D));PL=list(range(P[-1]+1,P[-1]+1+D));nextv=PL[-1]+1
    private=[list(range(nextv+B*i,nextv+B*(i+1))) for i in range(n)]
    E=[]
    for w,(j,t) in zip(W,terms):E.extend((w,l) for l in t);E.append((w,R[j]))
    E+=list(zip(R,RL))+[(z,zl)]+list(zip(P,PL))+[(z,p) for p in P]+[(l,p) for l in range(n) for p in P]
    E.extend((l,b) for l in range(n) for b in private[l]);E.extend((z,b) for bs in private for b in bs)
    adj=mkgraph(nextv+B*n,E);f=[1]*len(adj)
    for l in range(n):f[l]=D
    for r in R:f[r]=len(adj[r])-1
    for p in P+[z]:f[p]=len(adj[p])
    return adj,f,W,R,RL,z,zl,P,PL,private,D,B,A,terms


def dnf_checks():
    rng=Random(30122026);cases=patterns=good=0
    for n in range(1,5):
        for _ in range(25):
            C=[]
            for j in range(rng.randint(1,3)):
                C.append([set(rng.sample(range(n),rng.randint(1,n))) for _ in range(rng.randint(1,3))])
            adj,f,W,R,RL,z,zl,P,PL,private,D,B,A,terms=dnf_gadget(n,C)
            opt=n
            best=len(adj)
            for bits in range(1<<n):
                L={i for i in range(n) if bits>>i&1}
                cover=all(any(t<=L for t in clause) for clause in C)
                if cover:opt=min(opt,len(L))
                for wb in range(1<<len(W)):
                    chosen={w for i,w in enumerate(W) if wb>>i&1}
                    S=set(L)|chosen|set(R)|set(P)|{z}
                    for r,leaf in zip(R,RL):
                        if len(adj[r]&chosen)<2:S.add(leaf)
                    for l in L:
                        need=max(0,B+sum(l in t for j,t in terms)-len(adj[l]&chosen)-D+1)
                        assert need<=B;S.update(private[l][:need])
                    expected=all(any(w in chosen and j==jj for w,(jj,t) in zip(W,terms)) for j in range(len(C))) and all(set(t)<=L for w,(j,t) in zip(W,terms) if w in chosen)
                    assert valid(adj,f,S)==expected,(C,L,chosen)
                    if expected:
                        assert cover and len(S)>=(B-D+2)*len(L)
                        best=min(best,len(S));good+=1
                    patterns+=1
            assert (B-D+2)*opt<=best<=(B+1)*opt+A
            cases+=1
    return cases,patterns,good


if __name__=='__main__':
    print('planar source graphs and valid sets:',planar_checks(),flush=True)
    print('DNF cases, projected selections, valid:',dnf_checks(),flush=True)
