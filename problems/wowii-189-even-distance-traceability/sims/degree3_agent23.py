#!/usr/bin/env python3
"""Exact enumeration for WOWII 189 at d=3, n>=11, by BFS layers.
Requires Python 3 only. Vertex 0 has min degree a=2 (one exception) or 3.
All A-B and B-C incidence columns are sorted, exploiting permutations in B/C.
The four A graph representatives at a=3 are exhaustive up to isomorphism.
"""
from itertools import combinations, combinations_with_replacement
from collections import Counter

def bits(x):
    while x:
        l=x&-x;yield l.bit_length()-1;x^=l

def edge(adj,i,j):
    adj[i]|=1<<j;adj[j]|=1<<i

def even_ok(adj,d=3):
    n=len(adj);allv=(1<<n)-1
    for v in range(n):
        seen=front=1<<v;ne=0;k=0
        while front:
            new=0
            for u in bits(front):new|=adj[u]
            front=new&~seen;seen|=front;k+=1
            if k%2==0:
                ne+=front.bit_count()
                if ne>d:return False
        if seen!=allv:return False
    return True

def n2_ok(adj,d=3,vertices=None):
    if vertices is None:vertices=range(len(adj))
    for i in vertices:
        ns=adj[i]
        s=0
        for j in bits(ns):s|=adj[j]
        if (s&~(ns|(1<<i))).bit_count()>d:return False
    return True

def traceable(adj):
    n=len(adj);full=(1<<n)-1
    # reachable endpoints of a simple path with exactly S vertices
    ends=[0]*(1<<n)
    for v in range(n):ends[1<<v]=1<<v
    for s in range(1,full):
        for v in bits(ends[s]):
            for w in bits(adj[v]&~s):ends[s|(1<<w)]|=1<<w
    return bool(ends[full])

def conn2(adj):
    n=len(adj);full=(1<<n)-1
    for cut in range(n):
        mask=full^(1<<cut);seen=front=mask&-mask
        while front:
            nxt=0
            for v in bits(front):nxt|=adj[v]
            front=nxt&mask&~seen;seen|=front
        if seen!=mask:return False
    return True

def run(a,b,c,z):
    n=1+a+b+c+z;A=list(range(1,1+a));B=list(range(1+a,1+a+b));C=list(range(1+a+b,1+a+b+c));D=n-1 if z else None
    Aedges=list(combinations(A,2));Bedges=list(combinations(B,2));Cedges=list(combinations(C,2));stat=Counter();examples=[]
    # a=3: a graph on 3 vertices has one unlabeled type for each edge count.
    # first k lexicographic edges is a representative. a=2 analogous.
    for k in range(len(Aedges)+1):
      aa=[0]*n
      for i in A:edge(aa,0,i)
      for i,j in Aedges[:k]:edge(aa,i,j)
      for am in combinations_with_replacement(range(1,1<<a),b):
        if (am[0]|am[-1]|(am[1] if b==3 else 0)).bit_count()<2:continue # 2-connected: >=2 A touch B
        ab=aa.copy()
        for j,m in zip(B,am):
          for i in bits(m):edge(ab,A[i],j)
        if any(ab[i].bit_count()<3 for i in A):continue
        for bm in range(1<<len(Bedges)):
          base=ab.copy()
          for t in bits(bm):edge(base,*Bedges[t])
          for cm in combinations_with_replacement(range(1,1<<b),c):
            counts=[sum((m>>i)&1 for m in cm) for i in range(b)]
            if max(counts)>2 or sum(x>0 for x in counts)<2:continue
            abc=base.copy()
            for j,m in zip(C,cm):
              for i in bits(m):edge(abc,B[i],j)
            if any(abc[i].bit_count()<3 for i in B):continue
            if not n2_ok(abc,vertices=[0]+A+B):continue
            stat['incidence_templates']+=1
            dms=range(1<<c) if z else (0,)
            for dm in dms:
              if z and dm.bit_count()<3:continue
              abcd=abc.copy()
              if z:
                for i in bits(dm):edge(abcd,C[i],D)
              if not n2_ok(abcd,vertices=[0]+A+B+([D] if z else [])):continue
              # Enumerate every C-induced graph. Prune min degrees before parity.
              need=[max(0,3-abcd[i].bit_count()) for i in C]
              for gm in range(1<<len(Cedges)):
                if gm.bit_count()*2<sum(need):continue
                g=abcd.copy()
                for t in bits(gm):edge(g,*Cedges[t])
                if any(g[i].bit_count()<3 for i in range(1,n)):continue
                if a==3 and sum(x.bit_count()==3 for x in g)<2:continue
                if a==2 and all(x.bit_count()>3 for x in g[1:]):continue
                stat['degree_pass']+=1
                if not n2_ok(g):continue
                stat['second_neighborhood_pass']+=1
                if not even_ok(g):continue
                stat['even_pass']+=1
                if not conn2(g):continue
                stat['qualifying']+=1
                if not traceable(g):
                    print('COUNTEREXAMPLE',a,b,c,z,g,flush=True);raise SystemExit(1)
                stat['traceable']+=1
                if not examples:examples.append(g)
    print('layers',a,b,c,z,'n',n,dict(stat),'example',examples[:1],flush=True)
    return stat

if __name__=='__main__':
    total=Counter()
    for a in (2,3):
      for c in range(7-a,7):total+=run(a,3,c,0)
    total+=run(3,2,4,1)
    print('TOTAL',dict(total),flush=True)
