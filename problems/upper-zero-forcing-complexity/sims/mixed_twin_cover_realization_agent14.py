#!/usr/bin/env python3
"""Exact independent replay of symmetric-matrix / mixed-twin cover realization.
No external solver. networkx 3.x only for graph-atlas enumeration.
"""
from collections import Counter
from itertools import product
import networkx as nx

def subsets(n):
    return range(1<<n)

def bits(x):
    while x:
        l=x&-x
        yield l.bit_length()-1
        x^=l

def covers(H):
    n=len(H); edges=[(1<<u)|(1<<v) for u,v in H.edges()]
    return [s for s in subsets(n) if all(e&s for e in edges) and all(any(e&s==1<<i for e in edges) for i in bits(s))]

def matrix(H):
    n=len(H); rows=[0]*(3*n)
    def add(i,j):
        rows[i]|=1<<j; rows[j]|=1<<i
    for v in H:
        a,b,c=3*v,3*v+1,3*v+2
        add(a,a); add(a,c); add(b,c)
    for u,v in H.edges():
        for i,j in product((3*u,3*u+1),(3*v,3*v+1)):
            add(i,j)
    return rows

def stop(s,rows):
    return bool(s) and all((s&r).bit_count()!=1 for r in rows)

def minimal_stops(rows):
    stops=[]
    for s in sorted(range(1,1<<len(rows)), key=int.bit_count):
        if any(s&t==t for t in stops): continue
        if stop(s,rows): stops.append(s)
    return set(stops)

def expand(rows,sizes):
    starts=[]; adj=[0]*sum(sizes)
    t=0
    for sz in sizes:
        starts.append(((1<<sz)-1)<<t); t+=sz
    for i,r in enumerate(rows):
        for j in bits(r):
            if i==j:
                for u in bits(starts[i]): adj[u]|=starts[i]^(1<<u)
            elif i<j:
                for u in bits(starts[i]): adj[u]|=starts[j]
                for v in bits(starts[j]): adj[v]|=starts[i]
    return adj,starts

def force(B,adj):
    W=((1<<len(adj))-1)^B
    while W:
        move=0
        for i in bits(B):
            x=adj[i]&W
            if x and x&(x-1)==0: move=x; break
        if not move: return False
        B|=move; W^=move
    return True

def direct_hist(rows,sizes):
    adj,blocks=expand(rows,sizes)
    allmask=(1<<len(adj))-1
    hist=Counter(); checks=0
    for white in product(*[[0]+[1<<i for i in bits(b)] for b in blocks]):
        W=sum(white); B=allmask^W
        checks+=1
        if not force(B,adj):continue
        if any(force(B^(b&-b),adj) for b in blocks if not (b&W)):continue
        hist[B.bit_count()]+=1
    return hist,checks

def prediction(H,sizes):
    base=sum(sizes)-len(sizes); hist=Counter()
    for S in covers(H):
        for choice in product(*[(3*v,3*v+1) for v in bits(S)]):
            w=1
            for i,sz in enumerate(sizes):
                if i not in choice:w*=sz
            hist[base+len(choice)]+=w
    return hist

def main():
    systems=0; forts=0; actual=0; seeds=0; varied=0
    for H in nx.graph_atlas_g():
        if not 1<=len(H)<=5:continue
        H=nx.convert_node_labels_to_integers(H)
        n=len(H); rows=matrix(H)
        expected={(3<<(3*u))|(3<<(3*v)) for u,v in H.edges()}
        assert minimal_stops(rows)==expected,(H.edges(),rows)
        systems+=1; forts+=len(expected)
        if n<=3:
            sizes=[2]*(3*n)
            hist,k=direct_hist(rows,sizes); actual+=k; seeds+=sum(hist.values())
            assert hist==prediction(H,sizes), (H.edges(),hist,prediction(H,sizes))
            if n<=2:
                sizes=[2+(i%2) for i in range(3*n)]
                hist,k=direct_hist(rows,sizes); actual+=k; varied+=1; seeds+=sum(hist.values())
                assert hist==prediction(H,sizes), (H.edges(),hist,prediction(H,sizes))
    print(f'{systems} atlas symmetric systems; {forts} exact minimal stops; {actual} actual seed profiles; {seeds} minimal seed realizations; {varied} unequal-size expansions: PASS')
if __name__=='__main__':main()
