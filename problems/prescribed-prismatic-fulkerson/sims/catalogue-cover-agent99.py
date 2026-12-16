#!/usr/bin/env python3
"""Certify every prism presentation of supplied cubic graph catalogue.
Input forward-neighbour lists (comma separated, 1-based), or graph6.
No external libraries. Outputs literal 5-partitions and checks 6 matchings.
"""
from itertools import combinations
from collections import Counter
from pathlib import Path
import argparse, json


def decode_forward(line):
    z=[int(x)-1 for x in line.split(',')]; n=2*len(z)//3
    assert 3*n==2*len(z)
    adj=[set() for _ in range(n)]; k=0
    for v in range(n):
        for _ in range(3-len(adj[v])):
            w=z[k];k+=1
            assert v<w<n and w not in adj[v],(v,w,k)
            adj[v].add(w);adj[w].add(v)
    assert k==len(z) and all(len(a)==3 for a in adj)
    return [tuple(sorted(a)) for a in adj]


def decode_graph6(line):
    s=[ord(c)-63 for c in line.strip()]
    n=s[0];assert 0<n<63 and all(0<=x<64 for x in s)
    bits=[(a>>i)&1 for a in s[1:] for i in range(5,-1,-1)]
    adj=[set() for _ in range(n)];k=0
    for v in range(n):
        for u in range(v):
            if bits[k]:adj[u].add(v);adj[v].add(u)
            k+=1
    assert len(bits)-k<6 and not any(bits[k:]) and all(len(a)==3 for a in adj)
    return [tuple(sorted(a)) for a in adj]


def presentations(adj):
    N=len(adj);n=N//2; full=(1<<N)-1
    nb=[sum(1<<j for j in a) for a in adj]
    def dfs(path,mask):
        k=len(path);u=path[-1]
        if k==n:
            if path[1]>path[-1]:return
            rem=full^mask
            if any((nb[v]&rem).bit_count()!=2 for v in range(N) if rem>>v&1):return
            start=(rem&-rem).bit_length()-1
            q=[start];p=-1
            while True:
                w=next(v for v in adj[q[-1]] if v!=p and rem>>v&1)
                if w==start:break
                p=q[-1];q.append(w)
            if len(q)!=n:return
            yield tuple(path),tuple(q)
            return
        for v in adj[u]:
            if mask>>v&1:continue
            hit=nb[v]&mask
            if hit!=(1<<u) | (1 if k==n-1 else 0):continue
            yield from dfs(path+[v],mask|(1<<v))
    yield from dfs([0],1)


def relabel(adj,red,blue):
    n=len(red);r={v:i for i,v in enumerate(red)}
    p=tuple(next(r[w] for w in adj[v] if w in r) for v in blue)
    assert set(p)==set(range(n));return p


def admissible(cycle,S):
    pos=[i for i,v in enumerate(cycle) if v in S]
    return bool(pos) and all((v-u)%2 for u,v in zip(pos,pos[1:]+[len(cycle)+pos[0]]))


def split_two(R,B,W):
    if not W or len(W)%2:return None
    n=len(R);a={v:[] for v in W}
    for C in (R,B):
        p=[i for i,v in enumerate(C) if v in W];k=len(p)
        ds=[(v-u) for u,v in zip(p,p[1:]+[n+p[0]])]
        phases={i%2 for i,d in enumerate(ds) if d%2==0}
        if len(phases)!=1:return None
        phase=next(iter(phases))
        for i in range(phase,k,2):
            u,v=C[p[i]],C[p[(i+1)%k]];mark=1-ds[i]%2
            a[u].append((v,mark));a[v].append((u,mark))
    bit={}
    for u in W:
        if u in bit:continue
        bit[u]=0;stack=[u]
        while stack:
            v=stack.pop()
            for w,m in a[v]:
                b=bit[v]^m
                if w in bit:
                    if bit[w]!=b:return None
                else:bit[w]=b;stack.append(w)
    S={u for u,b in bit.items() if b};T=W-S
    assert all(admissible(C,X) for C in (R,B) for X in (S,T))
    return S,T


def find_partition(B):
    n=len(B);R=tuple(range(n));V=set(R)
    for U in combinations(R,3):
        out=split_two(R,B,V-set(U))
        if out:return tuple({u} for u in U)+out,'three-singletons'
    # Complete fallback: enumerate all odd-gap subsets, exact disjoint cover.
    candidates=[[] for _ in R];allmask=(1<<n)-1
    for k in range(1,n-3,2):
        for s in combinations(R,k):
            S=set(s)
            if admissible(R,S) and admissible(B,S):
                mask=sum(1<<u for u in s)
                candidates[s[0]].append(mask)
    def cover(mask,k):
        if k==1:
            S={u for u in R if mask>>u&1}
            if admissible(R,S) and admissible(B,S):return [S]
            return None
        if mask.bit_count()<k:return None
        u=(mask&-mask).bit_length()-1
        for s in candidates[u]:
            if s&mask==s and (mask^s).bit_count()>=k-1:
                out=cover(mask^s,k-1)
                if out:return [{v for v in R if s>>v&1}]+out
        return None
    out=cover(allmask,5)
    return (out,'exact-cover') if out else (None,'failure')


def verify_literal(adj,red,blue,classes):
    n=len(red);R=tuple(range(n));B=relabel(adj,red,blue)
    assert len(classes)==5 and set().union(*classes)==set(R) and sum(map(len,classes))==n
    spoke={i:blue[B.index(i)] for i in R}
    edge=lambda u,v:tuple(sorted((u,v)))
    M={edge(red[i],spoke[i]) for i in R}
    covers=[M]
    for S in classes:
        F={edge(red[i],spoke[i]) for i in S}
        for labels,vertices in ((R,red),(B,blue)):
            p=[i for i,v in enumerate(labels) if v in S]
            for u,v in zip(p,p[1:]+[p[0]+n]):
                assert (v-u)%2==1
                for i in range(u+1,v,2):F.add(edge(vertices[i%n],vertices[(i+1)%n]))
        covers.append(F)
    E={edge(u,v) for u,a in enumerate(adj) for v in a}
    for F in covers:
        assert F<=E and len(F)==n
        assert sorted(u for e in F for u in e)==list(range(2*n))
    assert Counter(e for F in covers for e in F)==Counter({e:2 for e in E})


def certify(path,output=None):
    hist=Counter();records=[]
    for i,line in enumerate(Path(path).read_text().splitlines(),1):
        if not line.strip() or line.startswith('#'):continue
        adj=decode_forward(line) if ',' in line else decode_graph6(line)
        count=0
        for red,blue in presentations(adj):
            count+=1;B=relabel(adj,red,blue);P,method=find_partition(B)
            assert P is not None,(i,red,blue)
            verify_literal(adj,red,blue,P);hist[method]+=1
            records.append(dict(graph=i,red=red,blue=blue,classes=[sorted(S) for S in P]))
        assert count>0,(i,'no defining decomposition')
        print(i,count,flush=True)
    print('TOTAL',len(records),dict(hist))
    if output:Path(output).write_text(json.dumps(records,separators=(',',':'))+'\n')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('catalogue');p.add_argument('--output');a=p.parse_args();certify(a.catalogue,a.output)
