#!/usr/bin/env python3
"""Exact regression for the sign-budget and simultaneous edge/vertex resolver.

No numerical optimization or topological assumption is tested. For arbitrary
integer-length sign microintervals, the graph is built with flat cross-path
edges, so the exact hypotheses of the height-to-resolver lemma hold. Distances
are integer Dijkstra distances, independent of the height code construction.
"""
from itertools import product
import random
import heapq


def cut_and_mark(words):
    """One original path. words[i] is the nonempty list of unit signs on edge i."""
    m = len(words)
    a = [sum(w) for w in words]
    sat = [abs(x) == len(w) for x,w in zip(a,words)]
    cut = {i for i in range(m) if not sat[i]}
    cut |= {i for i in range(1,m) if sat[i-1] and sat[i] and a[i-1]*a[i]<0}
    starts = set()
    lo=0
    for hi in sorted(cut | {m}):
        if hi==lo or a[lo]>0:
            starts.add(lo)
        else:
            starts.add(hi)
        assert hi==lo or all(sat[j] and a[j]*a[lo]>0 for j in range(lo,hi))
        lo=hi+1
    assert len(starts)==1+len(cut)
    bad = [i for i in range(1,m) if a[i-1]<0<a[i] and i-1 not in starts and i+1 not in starts]
    # Explicit injective assignment of one spare switch to each bad valley.
    positions=[0]
    for w in words: positions.append(positions[-1]+len(w))
    signs = [s for w in words for s in w]
    switches={j for j in range(1,len(signs)) if signs[j-1]!=signs[j]}
    charged=set()
    for i in cut:
        if not sat[i]:
            c=next(j for j in switches if positions[i]<j<positions[i+1])
        else:
            c=positions[i]
        assert c in switches and c not in charged
        charged.add(c)
    for i in bad:
        block=[j for j in (i-1,i) if not sat[j]]
        assert block
        l,r=block[0],block[-1]
        assert l>0 and r+1<m and sat[l-1] and sat[r+1]
        assert len(block)==r-l+1
        spare=[j for j in switches-charged if positions[l]<=j<=positions[r+1]]
        assert spare, (words,i,cut,starts)
        charged.add(spare[0])
    out=starts | {i+1 for i in bad}
    assert len(out)<=1+len(switches)
    assert all(i-1 in out or i+1 in out for i in range(1,m) if a[i-1]<0<a[i])
    return out, len(switches), len(bad)


def distances(n,edges,s):
    adj=[[] for _ in range(n)]
    for u,v,w in edges:
        adj[u].append((v,w));adj[v].append((u,w))
    d=[10**30]*n;d[s]=0;heap=[(0,s)]
    while heap:
        k,u=heapq.heappop(heap)
        if d[u]!=k:continue
        for v,w in adj[u]:
            if k+w<d[v]:
                d[v]=k+w;heapq.heappush(heap,(k+w,v))
    assert max(d)<10**30
    return d


def check_graph(paths, rng):
    h=[];groups=[];edges=[];marks=[];starts=[];swt=0;bad=0
    for i,words in enumerate(paths):
        b=len(h);starts.append(b);v=b;h.append(0);groups.append(i)
        for w in words:
            h.append(h[v]+sum(w));groups.append(i);edges.append((v,v+1,len(w)));v+=1
        R,q,t=cut_and_mark(words)
        marks.extend(b+j for j in R);swt+=q;bad+=t
    for j in range(1,len(starts)):
        edges.append((starts[j-1],starts[j],rng.randint(1,7)))
    existing={tuple(sorted((u,v))) for u,v,_ in edges}
    for u in range(len(h)):
        for v in range(u+1,len(h)):
            if groups[u]!=groups[v] and h[u]==h[v] and (u,v) not in existing and rng.random()<0.65:
                edges.append((u,v,rng.randint(1,7)))
    d=[distances(len(h),edges,s) for s in marks]
    vc=[tuple(row[v] for row in d) for v in range(len(h))]
    ec=[tuple(min(row[u],row[v]) for row in d) for u,v,_ in edges]
    assert len(set(vc))==len(vc), (paths,edges,marks,vc)
    assert len(set(ec))==len(ec), (paths,edges,marks,ec)
    assert len(marks)<=len(paths)+swt
    return len(h),len(edges),bad


def main():
    paths=0;bad=0
    for n in range(1,10):
        for signs in product((-1,1),repeat=n):
            for splits in range(1<<(n-1)):
                words=[];lo=0
                for i in range(n-1):
                    if (splits>>i)&1:
                        words.append(signs[lo:i+1]);lo=i+1
                words.append(signs[lo:]);_,_,b=cut_and_mark(words)
                paths+=1;bad+=b
    rng=random.Random(78116);vertices=edges=graphbad=0
    for _ in range(20000):
        P=[[tuple(rng.choice((-1,1)) for _ in range(rng.randint(1,7))) for _ in range(rng.randint(0,12))] for _ in range(rng.randint(1,7))]
        v,e,b=check_graph(P,rng);vertices+=v;edges+=e;graphbad+=b
    print(f'PASS: {paths} exhaustive sign/edge segmentations, {bad} bad valleys; 20000 exact weighted graphs, {vertices} vertices, {edges} edges, {graphbad} bad valleys')

if __name__=='__main__':main()
