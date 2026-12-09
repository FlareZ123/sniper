#!/usr/bin/env python3
"""Independent diagnostics for the seven-spoke and scaled-window proofs.
All graph checks are exact; finite checks supplement the analytic proof.
"""
from collections import deque
from itertools import product
import random


def build(k, t):
    # type 1 is the only port class; every vertex label is in 0..4.
    if k == 1:
        return [{1}, {0, 2}, {1}], [0, 1, 0], [1]
    g, lab, ports = build(k-1, t)
    n = len(g)
    adj = [set(x) for x in g] + [{v+n for v in x} for x in g]
    labels = lab * 2
    targets = ports + [v+n for v in ports]
    newports = targets[:]
    def vertex(d):
        u = len(adj); adj.append(set()); labels.append(d); return u
    def edge(u, v):
        adj[u].add(v); adj[v].add(u)
    h = vertex(0)
    for v in targets:
        tail = [2,3,4,3,2,1] if labels[v] == 1 else [2,3,2,1,2,3]
        a = [0,1] + [2,3,2,1]*t + tail
        assert len(a)-1 == 7+4*t and a[-1] == labels[v]
        u = h
        for i, d in enumerate(a[1:-1], 1):
            w = vertex(d); edge(u,w); u=w
            if i%2: newports.append(w)
        edge(u,v)
    return adj, labels, newports


def subdivide(g, labels, d):
    adj = [set() for _ in g]; lab = [d*a for a in labels]
    def edge(u,v): adj[u].add(v); adj[v].add(u)
    for u, ns in enumerate(g):
        for v in ns:
            if u>=v: continue
            step = labels[v]-labels[u]
            assert abs(step)==1
            x=u
            for i in range(1,d):
                y=len(adj); adj.append(set()); lab.append(d*labels[u]+i*step)
                edge(x,y); x=y
            edge(x,v)
    return adj,lab


def dist(g,r):
    q=deque([r]); d={r:0}
    while q:
        u=q.popleft()
        for v in g[u]:
            if v not in d: d[v]=d[u]+1; q.append(v)
    return d


def windows(g,lab,m):
    count=0
    for a in range(min(lab),max(lab)+1):
        S={v for v in range(len(g)) if a<=lab[v]<a+m}
        unseen=set(S)
        while unseen:
            r=unseen.pop(); C={r}; q=[r]
            for u in q:
                for v in g[u]&unseen:
                    unseen.remove(v); C.add(v); q.append(v)
            deg={u:len(g[u]&C) for u in C}
            assert sum(deg.values())==2*(len(C)-1)
            centers=[u for u in C if deg[u]>2]
            assert len(centers)<=1
            c=centers[0] if centers else None
            if c is None:
                # A path has a central vertex with arms <= m-1 iff |C|<=2m-1.
                assert len(C)<=2*m-1
            else:
                assert max(dist_induced(g,C,c).values())<=m-1
            count+=1
    return count


def dist_induced(g,C,r):
    q=deque([r]); d={r:0}
    while q:
        u=q.popleft()
        for v in g[u]&C:
            if v not in d: d[v]=d[u]+1; q.append(v)
    return d


def classify(L):
    # A regular path: first nonflat edge at a hub center, last nonflat
    # edge at a window-leaf interior. A future nonflat edge at position 1
    # must avoid every window in which its neighbor is a center.
    out=[]
    for steps in product((-1,0,1),repeat=L):
        a=[0]
        for s in steps: a.append(a[-1]+s)
        if a[1]==0 or a[-2]==a[-1]: continue
        w0={0,a[1]}; wlast={a[-2],a[-1]}
        if a[2] in w0 or a[-3] in wlast: continue
        signs={-1,1}
        signs={s for s in signs if a[1]+s not in w0}
        for lo in (a[1]-1,a[1]):
            W={lo,lo+1}
            if a[1] in W and a[2] in W and a[3] in W:
                if 0 in W: signs.clear()
                signs={s for s in signs if a[1]+s not in W}
        if signs: out.append(tuple(a))
    expected=[(0,1,2,3)] if L==3 else [(0,1,2,3,2,1),(0,1,2,3,4,5)]
    expected += [tuple(-x for x in a) for a in expected]
    assert sorted(out)==sorted(expected),(L,out)
    return 3**L


def path_depths():
    ordinary=[0]; starred=[0]
    for n in range(1,257):
        ordinary.append(1+min(max(ordinary[a],ordinary[n-1-a]) for a in range(n)))
        starred.append(0 if n<=2 else 1+min(max(starred[a],starred[n-1-a]) for a in range(n)))
        assert ordinary[-1]==n.bit_length()
        r=0
        while 3*(1<<r)-1<n: r+=1
        assert starred[-1]==r
    return 512


def capture_checks():
    rng=random.Random(81); tests=0
    for k in (1,2,3):
        g,lab,ports=build(k,0); portset=set(ports)
        for d in (1,2,3,4,7):
            H,_=subdivide(g,lab,d); N=len(H)
            for _ in range(10):
                adj=[set(x) for x in H]
                def new(): adj.append(set()); return len(adj)-1
                def edge(u,v): adj[u].add(v); adj[v].add(u)
                b=[new(),new()]; root=new(); edge(root,b[0]); edge(b[0],b[1])
                # One of two boundary vertices may be inaccessible from
                # a given port template; ensure at least one type attaches.
                T=[]
                for c in (0,1):
                    T.append([(p,rng.randrange(1,5)) for p in (0,1) if rng.random()<.7])
                if not any(T): T[1]=[(0,1)]
                private={}
                for v in range(len(g)):
                    c=int(v in portset); positions=[]
                    for p,L in T[c]:
                        u=v
                        for i in range(L-1):
                            w=new(); edge(u,w); positions.append(w); u=w
                        edge(u,b[p])
                    private[v]=positions
                D=dist(adj,root)
                C=[{D[v] for v in range(len(g)) if int(v in portset)==c} for c in (0,1)]
                assert all(len(x)==1 for x in C)
                lo=min(min(x) for x in C)
                assert all(lo<=D[v]<=lo+d for v in range(N))
                for c in (0,1):
                    sig={tuple(lo<=D[w]<=lo+d for w in private[v]) for v in range(len(g)) if int(v in portset)==c}
                    assert len(sig)==1
                tests+=1
    return tests


def main():
    graphs=wc=0
    for k in range(2,5):
        for t in (0,1,2):
            g,lab,p=build(k,t); L=7+4*t; B=L+1
            assert len(p)==B**(k-1)
            assert len(g)==2*B**(k-1)+2**k-1
            assert sum(map(len,g))//2==2**k+2*L*(B**(k-1)-2**(k-1))//(B-2)
            for m in (2,3,4,5,6,8,12):
                H,labels=subdivide(g,lab,m-1)
                assert all(abs(labels[u]-labels[v])<=1 for u in range(len(H)) for v in H[u])
                wc+=windows(H,labels,m); graphs+=1
    print('PASS', graphs,'subdivided constructions,',wc,'spider/path window components,',sum(classify(L) for L in (3,5)),'regular-path label walks,',path_depths(),'path-depth checks,',capture_checks(),'uniform exterior captures')

if __name__=='__main__': main()
