#!/usr/bin/env python3
"""All-vertex exact minimal-fort counts on partial 2-trees."""
from collections import deque
from pathlib import Path
import argparse,json,random,tempfile
from replay import compile_one,read_table,run

def completion(n,edges):
    a=[set() for _ in range(n)]
    for u,v in edges:
        if not(0<=u<n and 0<=v<n and u!=v):raise ValueError('invalid edge')
        a[u].add(v);a[v].add(u)
    active=set(range(n));q=deque(v for v in active if len(a[v])<=2);removed=[]
    while len(active)>2:
        while q and (q[0] not in active or len(a[q[0]])>2):q.popleft()
        if not q:raise ValueError('not treewidth at most two')
        x=q.popleft();N=tuple(a[x]);removed.append((x,N));active.remove(x)
        for v in N:a[v].remove(x)
        if len(N)==2:
            u,v=N;a[u].add(v);a[v].add(u)
        for v in N:
            if len(a[v])<=2:q.append(v)
    root=tuple(sorted(active));b=[set() for _ in range(n)]
    u,v=root;b[u].add(v);b[v].add(u);tri=[]
    for x,N in reversed(removed):
        if not N:u,v=root
        elif len(N)==1:u=N[0];v=next(iter(b[u]))
        else:u,v=N
        assert v in b[u]
        b[x].update((u,v));b[u].add(x);b[v].add(x);tri.append((u,v,x))
    return root,tri

def count_all(n,edges,table,sel):
    if n==0:return 0,[]
    if n==1:return 1,[1]
    K,perm,accept,base,tab=table
    edge_set={tuple(sorted(e)) for e in edges};root,tri=completion(n,edge_set)
    es=[root];eid={root:0}
    for t in tri:
        for u,v in ((t[0],t[1]),(t[0],t[2]),(t[1],t[2])):
            e=tuple(sorted((u,v)))
            if e not in eid:eid[e]=len(es);es.append(e)
    E=len(es);adj=[[] for _ in range(E+len(tri))]
    for z,t in enumerate(tri,E):
        for u,v in ((t[0],t[1]),(t[0],t[2]),(t[1],t[2])):
            i=eid[tuple(sorted((u,v)))];adj[i].append(z);adj[z].append(i)
    assert E==2*n-3 and len(tri)==n-2
    parent={0:-1};order=[0]
    for z in order:
        for w in adj[z]:
            if w not in parent:parent[w]=z;order.append(w)
    assert len(order)==len(adj) and sum(map(len,adj))==2*(len(adj)-1)
    def swap(v):
        b=[0]*K
        for i,x in enumerate(v):b[perm[i]]=x
        return b
    def mul(v,w,o):
        ans=[0]*K;T=tab[o];wn=[(j,y) for j,y in enumerate(w) if y]
        for i,x in enumerate(v):
            if x:
                for j,y in wn:
                    r=T[i*K+j]
                    if r>=0:ans[r]+=x*y
        return ans
    msg={}
    def fromtri(z,i):
        u,v=es[i];w=next(x for x in tri[z-E] if x!=u and x!=v)
        def read(a,b):
            e=tuple(sorted((a,b)));row=msg[eid[e],z]
            return row if (a,b)==e else swap(row)
        o=1+2*(tuple(sorted((u,w))) in edge_set)+(tuple(sorted((w,v))) in edge_set)
        return mul(read(u,w),read(w,v),o)
    for z in reversed(order[1:]):
        p=parent[z]
        if z<E:
            row=base
            for w in adj[z]:
                if w!=p:row=mul(row,msg[w,z],0)
        else:row=fromtri(z,p)
        msg[z,p]=row
    counts=[None]*n;f=None
    for z in order:
        if z<E:
            N=adj[z];pref=[base]
            for w in N:pref.append(mul(pref[-1],msg[w,z],0))
            full=pref[-1];a=accept[int(es[z] in edge_set)]
            fz=sum(x*y for x,y in zip(full,a))
            if f is None:f=fz
            else:assert f==fz
            for side,u in enumerate(es[z]):
                c=sum(full[i] for i in range(K) if a[i] and sel[i]>>side&1)
                if counts[u] is None:counts[u]=c
                else:assert counts[u]==c
            suf=base
            for j in range(len(N)-1,-1,-1):
                w=N[j]
                if w!=parent[z]:msg[z,w]=mul(pref[j],suf,0)
                suf=mul(msg[w,z],suf,0)
        else:
            for w in adj[z]:
                if w!=parent[z]:msg[z,w]=fromtri(z,w)
    assert all(c is not None for c in counts)
    return f,counts

def brute(n,edges):
    a=[0]*n
    for u,v in edges:a[u]|=1<<v;a[v]|=1<<u
    fs=[]
    for F in range(1,1<<n):
        if any(f&F==f for f in fs):continue
        if all(F>>v&1 or (b&F).bit_count()!=1 for v,b in enumerate(a)):fs.append(F)
    return len(fs),[sum(f>>v&1 for f in fs) for v in range(n)]

def random_graph(n,rng):
    if n<2:return []
    e=[(0,1)]
    for v in range(2,n):
        x,y=rng.choice(e);e.extend([(x,v),(y,v)])
    p=rng.random();e=[(x,y) for x,y in e if rng.random()<p]
    perm=list(range(n));rng.shuffle(perm)
    return [(perm[x],perm[y]) for x,y in e]

def main():
    p=argparse.ArgumentParser();p.add_argument('input',nargs='?');args=p.parse_args()
    with tempfile.TemporaryDirectory(prefix='fort-reroot-') as d:
        w=Path(d);q=w/'q';sel=w/'sel';run([compile_one('automaton',w),20000,w/'raw',q,sel])
        table=read_table(q);sel=list(map(int,sel.read_text().split()))
        if args.input:
            g=json.loads(Path(args.input).read_text());f,c=count_all(g['n'],g['edges'],table,sel)
            print(json.dumps({'minimal_forts':f,'through_vertex':c,'irrelevant':[i for i,x in enumerate(c) if not x]}));return
        rng=random.Random(492026);graphs=0;marks=0
        for n in range(13):
            for _ in range(50):
                e=random_graph(n,rng);assert count_all(n,e,table,sel)==brute(n,e);graphs+=1;marks+=n
        for n in (100,300):
            e=random_graph(n,rng);f,c=count_all(n,e,table,sel);assert all(3*f-x>=n-1 for x in c)
            print('LARGE',n,'count bits',f.bit_length(),'irrelevant',sum(not x for x in c))
        print('DIRECT PASS',graphs,'all-vertex comparisons',marks)

if __name__=='__main__':main()
