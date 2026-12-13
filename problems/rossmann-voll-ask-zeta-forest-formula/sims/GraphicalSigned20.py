#!/usr/bin/env python3
"""Positive adjacency extension: rooted tree and odd-cycle bases.
Compare the combinatorial formula to independent modular elimination.
Uses GraphicalClassZeta20.py in the same directory.
"""
from itertools import combinations, product
from collections import Counter
from random import Random
import GraphicalClassZeta20 as common


def bases(G):
    n,E=G; all_edges=E+tuple((v,n) for v in range(n))
    for inds in combinations(range(len(all_edges)),n):
        adj=[[] for _ in range(n+1)]
        for i in inds:
            u,v=all_edges[i]; adj[u].append(v); adj[v].append(u)
        seen=set(); odd=0; valid=True
        for i in range(n+1):
            if i in seen: continue
            seen.add(i); todo=[i]; color={i:0}; e=0; bip=True
            while todo:
                u=todo.pop(); e+=len(adj[u])
                for v in adj[u]:
                    if v not in color:
                        color[v]=1-color[u]; seen.add(v); todo.append(v)
                    elif color[v]==color[u]: bip=False
            e//=2; nv=len(color)
            if n in color:
                if e!=nv-1: valid=False; break
            else:
                if e!=nv or bip: valid=False; break
                odd+=1
        if valid:
            deg=[0]*n
            for i in inds:
                u,v=all_edges[i]; deg[u]+=1
                if v<n: deg[v]+=1
            yield tuple(deg),odd


def rank_signed(B,b,e2):
    """e2 is valuation of 2; None means characteristic 2."""
    return max(sum(z*d for z,d in zip(b,ds))-(e2 or 0)*c
               for ds,c in B if e2 is not None or not c)-sum(b)


def elimination(G,x,p,k):
    n,E=G; m=len(E); mod=p**k; M=[]; r=0
    for u,v in E:
        row=[0]*n; row[u]=x[v]%mod; row[v]=x[u]%mod; M.append(row)
    for j in range(min(m,n)):
        a,i0,h0=min((common.valuation(M[i][h],p,k),i,h)
                   for i in range(j,m) for h in range(j,n))
        if a==k: break
        M[j],M[i0]=M[i0],M[j]
        for row in M: row[j],row[h0]=row[h0],row[j]
        d=p**a; u=M[j][j]//d
        M[j]=[(z*pow(u,-1,mod))%mod for z in M[j]]
        for i in range(j+1,m):
            c=M[i][j]//d
            M[i]=[(z-c*y)%mod for z,y in zip(M[i],M[j])]
        for h in range(j+1,n):
            c=M[j][h]//d
            for i in range(m): M[i][h]=(M[i][h]-c*M[i][j])%mod
        r+=k-a
    return r


def main():
    rng=Random(139); C=Counter()
    for n in range(1,5):
        for G in common.graphs(n):
            B=list(bases(G))
            for k in (1,2,3):
                for b in product(range(k+1),repeat=n):
                    assert rank_signed(B,b,None)==common.rank_tree(G,b)
                    C['characteristic_2']+=1
                    for p in (2,3,5):
                        mod=p**k
                        x=tuple(0 if not z else (p**(k-z)*rng.choice([i for i in range(1,p**z) if i%p]))%mod for z in b)
                        r=rank_signed(B,b,1 if p==2 else 0)
                        assert r==elimination(G,x,p,k)
                        C['ramified_at_2' if p==2 else 'odd_residue']+=1
    print(dict(C)); print('PASS: all exact diagnostics')


if __name__=='__main__': main()
