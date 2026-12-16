#!/usr/bin/env python3
"""Exact finite exclusion for alpha-preserving induced seeds of the 23-vertex alpha=6 example.
Dependencies: Python 3, numpy, networkx. No SAT solver. No search timeout.
The structural prerequisites (minimum degree/connectivity 3 and no 2-transversal)
are proved in the accompanying Agent 41 notes.
"""
import itertools as it
import time
from collections import Counter, defaultdict
import networkx as nx
import numpy as np


def base_graph():
    # K3 join (K2 disjoint union K2), with the three triangle line-vertices split.
    edges = [(i,j) for i,j in it.combinations(range(7),2)
             if i<3 or (i,j) in [(3,4),(5,6)]]
    split = {(0,1),(0,2),(1,2)}
    g=nx.Graph()
    cl=[[] for _ in range(7)]
    centers=[]
    for i,j in edges:
        if (i,j) in split:
            u=(i,j,i);v=(i,j,j);z=(i,j,-1)
            g.add_edges_from([(u,z),(z,v)])
            cl[i].append(u);cl[j].append(v);centers.append(z)
        else:
            u=(i,j,-2);g.add_node(u);cl[i].append(u);cl[j].append(u)
    for c in cl:g.add_edges_from(it.combinations(c,2))
    labels={x:i for i,x in enumerate(g)}
    return nx.relabel_nodes(g,labels),[labels[z] for z in centers]


def maxsets(g):
    ms=list(nx.find_cliques(nx.complement(g)))
    a=max(map(len,ms),default=0)
    return a,[frozenset(m) for m in ms if len(m)==a]


def minimal(ms):
    """Inclusion-minimal masks in a finite family."""
    R=set();ans=[]
    for m in sorted(set(ms),key=lambda x:(x.bit_count(),x)):
        k=m;found=False
        while k:
            k=(k-1)&m
            if k in R:found=True;break
        if not found:R.add(m);ans.append(m)
    return ans


def allseeds():
    initial,cent=base_graph()
    n=len(initial);V=tuple(range(n))
    A=[sum(1<<u for u in initial[v]) for v in V]
    def independent(S):
        while S:
            b=S&-S;S^=b
            if A[b.bit_length()-1]&S:return False
        return True
    def masks(k):
        for s in it.combinations(V,k):
            m=sum(1<<v for v in s)
            if independent(m):yield m
    fs=list(masks(5));six=list(masks(6))
    pairs={s|t for i,s in enumerate(fs) for t in fs[i+1:] if not s&t}
    print('base',n,'5sets',len(fs),'6sets',len(six),'disjoint unions',len(pairs),flush=True)
    # Upward closure by Boolean subset DP.
    bad=np.zeros(1<<n,dtype=np.bool_)
    yes=np.zeros(1<<n,dtype=np.bool_)
    bad[list(set(six)|pairs)]=True;yes[fs]=True
    for k in range(n):
        b=1<<k
        for d in (bad,yes):
            a=d.reshape(-1,2*b);a[:,b:]|=a[:,:b]
    M=np.flatnonzero(yes&~bad);C=Counter();seen=defaultdict(list);count=0
    for raw in M:
        m=int(raw);k=m.bit_count()
        if k<12:continue
        if any((A[v]&m).bit_count()<3 for v in V if m>>v&1):continue
        h=initial.subgraph([v for v in V if m>>v&1]).copy()
        if nx.node_connectivity(h)<3:continue
        count+=1;C[k]+=1
        code=nx.weisfeiler_lehman_graph_hash(h)
        # Exact isomorphism test within invariant hash buckets.
        if any(nx.is_isomorphic(h,p) for p in seen[code]):continue
        seen[code].append(h)
        yield tuple(v for v in V if not m>>v&1),h
    print('eligible labeled seeds',count,'orders',dict(sorted(C.items())),
          'isomorph classes',sum(map(len,seen.values())),flush=True)


def run(seed):
    g=nx.convert_node_labels_to_integers(seed,ordering='sorted')
    n=len(g);V=tuple(range(n));E=tuple(sorted(tuple(sorted(e)) for e in g.edges))
    I={e:i for i,e in enumerate(E)}
    def mask(S):return sum(1<<I[e] for e in it.combinations(S,2) if e in I)
    def setm(r):return [(sum(1<<v for v in S),mask(S)) for S in it.combinations(V,r)]
    fs=setm(5);six=set();ws=[set() for e in E]
    for _,m in setm(6):
        assert m;six.add(m);mm=m
        while mm:
            b=mm&-mm;mm^=b;ws[b.bit_length()-1].add(m^b)
    fixed=[s for s,m in fs if not m]
    assert fixed
    forbidden=minimal(six|{m for s,m in fs if any(not s&t for t in fixed)})
    F=set(forbidden)
    def bad(m):
        k=m
        while True:
            if k in F:return True
            if not k:return False
            k=(k-1)&m
    fs=[(s,m) for s,m in fs if not bad(m)]
    ws=[minimal(m for m in w if not bad(m)) for w in ws]
    # Positive DNF clauses: delete the edge or preserve a criticality witness;
    # every two vertices must be avoided by an independent five-set.
    clauses=[('edge',E[i],minimal([1<<i]+w)) for i,w in enumerate(ws)]
    for a,b in it.combinations(V,2):
        p=(1<<a)|(1<<b)
        if any(not p&s for s in fixed):continue
        w=minimal(m for s,m in fs if not p&s)
        if not w:
            print('explicit forced 2-transversal:',(a,b))
            return False,Counter({'direct':1})
        clauses.append(('pair',(a,b),w))
    inc=[sum(1<<I[tuple(sorted((v,w)))] for w in g[v]) for v in V]
    counts=Counter();seen=set()
    def dfs(D,K):
        # D = forced deletion mask, K = forced retention mask.
        if D&K:return False
        if (D,K) in seen:return False
        seen.add((D,K));counts['nodes']+=1
        while True:
            dd,kk=D,K
            for m in forbidden:
                if m&kk:continue
                r=m&~dd
                if not r:counts['forbidden']+=1;return False
                if r&(r-1)==0:kk|=r
            for m in inc:
                r=m&~dd
                if r.bit_count()<3:counts['degree']+=1;return False
                if r.bit_count()==3:kk|=r
            if dd&kk:counts['conflict']+=1;return False
            pending=[]
            for kind,pair,w in clauses:
                if any(not m&~dd for m in w):continue
                opts=[m&~dd for m in w if not m&kk]
                if not opts:counts[kind]+=1;return False
                common=opts[0]
                for m in opts[1:]:common&=m
                dd|=common;pending.append(opts)
            if dd&kk:counts['conflict']+=1;return False
            if (D,K)==(dd,kk):break
            D,K=dd,kk;counts['prop']+=1
        if not pending:
            # All positive constraints are satisfied. Further deletions cannot
            # remove a newly created disjoint pair, so reject this entire branch.
            present=[(s,m) for s,m in fs if not m&~D]
            new=minimal({m|q for i,(s,m) in enumerate(present)
                         for t,q in present[i+1:] if not s&t})
            if new:
                for m in new:
                    if m not in F:F.add(m);forbidden.append(m)
                counts['disjoint']+=1;return False
            h=g.copy()
            h.remove_edges_from(e for i,e in enumerate(E) if D>>i&1)
            a,ss=maxsets(h)
            assert a==5 and all(x&y for i,x in enumerate(ss) for y in ss[i+1:])
            assert min(dict(h.degree()).values())>=3
            for e in h.edges:
                p=h.copy();p.remove_edge(*e);assert maxsets(p)[0]==6,e
            print('FOUND',nx.to_graph6_bytes(h,header=False).decode().strip(),sorted(h.edges))
            return True
        opts=min(pending,key=len);freq=Counter()
        for m in opts:
            while m:
                b=m&-m;m^=b;freq[b]+=1
        b=max(freq,key=lambda x:(freq[x],-x))
        counts['branch']+=1
        return dfs(D|b,K) or dfs(D,K|b)
    return dfs(0,0),counts


if __name__=='__main__':
    import argparse
    p=argparse.ArgumentParser()
    p.add_argument('--start',type=int,default=0)
    p.add_argument('--end',type=int,default=999)
    args=p.parse_args()
    C=Counter();outcomes=Counter();total=Counter()
    for i,(T,g) in enumerate(allseeds()):
        if not args.start<=i<args.end:continue
        a,ss=maxsets(g);assert a==5
        C[len(g)]+=1
        print(i,'remove',T,'seed',(len(g),g.number_of_edges(),a,len(ss)),flush=True)
        start=time.monotonic();found,c=run(g)
        outcomes[found]+=1;total.update(c)
        print('result',found,c,'seconds',round(time.monotonic()-start,3),flush=True)
        if found:raise SystemExit('Counterexample found')
    print('class orders',dict(sorted(C.items())),'outcomes',outcomes,'totals',total)
