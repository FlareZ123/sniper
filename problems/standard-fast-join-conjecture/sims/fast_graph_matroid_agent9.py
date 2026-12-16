#!/usr/bin/env python3
"""Literal graph diagnostics for the fixed standard propagation time 1 theorem."""
import networkx as nx
from matroid_peeling_agent9 import rank_table, is_matroid, flats_of


def graph_forcing(A):
    n=len(A);full=(1<<n)-1
    ind=[True]+[False]*full;fast=True
    for w in range(1,full+1):
        x=w;rounds=0
        while x:
            y=full^x;targets=0
            while y:
                z=y&-y;y^=z
                r=A[z.bit_length()-1]&x
                if r and not(r&(r-1)):targets|=r
            if not targets:break
            x^=targets;rounds+=1
        if not x:
            ind[w]=True
            if rounds>1:fast=False
    return ind,fast


def recognize(A,ind):
    n=len(A);full=(1<<n)-1;R=rank_table(ind);r=R[full]
    if not is_matroid(ind,R) or any(R[1<<i]==0 for i in range(n)):return False
    flats=flats_of(R);H={f for f in flats if R[f]==r-1};label=[]
    for i,a in enumerate(A):
        f=full^(a|(1<<i));opt=[h for h in (f,f|1<<i) if h in H]
        if len(opt)!=1:return False
        label.append(opt[0])
    if set(label)!=H:return False
    for i in range(n):
        if label.count(label[i])<2:return False
        for j in range(i):
            if (label[i]==label[j]) != (R[(1<<i)|(1<<j)]==1):return False
            if (label[i]>>j&1)!=(label[j]>>i&1):return False
    if not all(R[x]+R[y]==R[x&y]+R[x|y] for x in flats for y in flats):return False
    return True


def check(A):
    assert all(A)
    ind,fast=graph_forcing(A);pred=recognize(A,ind)
    assert fast==pred,(A,fast,pred)
    return fast


def blowup(M,mult):
    A=[];types=[i for i,m in enumerate(mult) for _ in range(m)]
    for i,t in enumerate(types):A.append(sum(1<<j for j,u in enumerate(types) if j!=i and M[t]>>u&1))
    return A


def main():
    tested=success=0
    for G in nx.graph_atlas_g():
        if len(G)<2 or not nx.is_connected(G):continue
        A=[sum(1<<j for j in G[i]) for i in range(len(G))]
        tested+=1;success+=check(A)
    print('connected atlas graphs',tested,'fast',success,'PASS',flush=True)
    # All mixed clique/independent thick symmetric types of order at most 4,
    # plus deterministic singleton multiplicity tests; literal actual-vertex forcing.
    checked=good=0
    for m in range(1,5):
        positions=[(i,j) for i in range(m) for j in range(i,m)]
        for bits in range(1<<len(positions)):
            rows=[0]*m
            for k,(i,j) in enumerate(positions):
                if bits>>k&1:rows[i]|=1<<j;rows[j]|=1<<i
            for mul in [(2,)*m,tuple(1 if i==0 else 2 for i in range(m))]:
                A=blowup(rows,mul)
                if not all(A):continue
                checked+=1;good+=check(A)
    print('symmetric blowup cases',checked,'fast',good,'PASS',flush=True)
    # Minimal non-join family; a single missing twin must create a slow case.
    C6=[(1<<((i-1)%6))|(1<<((i+1)%6)) for i in range(6)]
    assert check(blowup(C6,[2]*6))
    assert not check(blowup(C6,[1]+[2]*5))
    print('C6 double and one missing twin PASS',flush=True)


if __name__=='__main__':main()
