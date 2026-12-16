#!/usr/bin/env python3
"""Generate every sparse link (d=7,8,9) and small component p=4,5,6.
No external modules. Link types use suppression of degree-two paths; component
representatives use the lexicographically least degree-sorted adjacency tuple.
"""
from itertools import combinations, permutations, product

def graph(n,edges):
    g=[0]*n
    for a,b in edges:g[a]|=1<<b;g[b]|=1<<a
    return tuple(g)

def cyc(k,s=0): return [(s+i,s+(i+1)%k) for i in range(k)]

def sparse_links():
    links=[]
    def add(name,n,edges):
        g=graph(n,edges); assert min(x.bit_count() for x in g)>=2
        assert all(not(g[i]&g[j]) for i,j in edges)
        assert len(edges) in (n,n+1)
        links.append((name,g))
    for d in (7,8,9):
        add(f'C{d}',d,cyc(d))
        if d>=8:add(f'C4+C{d-4}',d,cyc(4)+cyc(d-4,4))
        if d==7:continue # A40 root has eps=0 when d=7.
        for a in range(4,d):
            b=d+1-a
            if b<a:continue
            es=cyc(a)+[(0,a)]+[(a+i,a+i+1) for i in range(b-2)]+[(d-1,0)]
            add(f'fig{a}+{b}',d,es)
        for a in range(1,d):
            for b in range(a,d):
                c=d+1-a-b
                if c<b or a+b<4:continue
                es=[];m=2
                for length in (a,b,c):
                    path=[0]+list(range(m,m+length-1))+[1];m+=length-1
                    es+=list(zip(path,path[1:]))
                add(f'th{a},{b},{c}',d,es)
        for a in range(4,d+1):
            for b in range(a,d+1):
                length=d-a-b+1
                if length<1:continue
                path=[0]+list(range(a+b,d))+[a]
                add(f'bar{a},{b},{length}',d,cyc(a)+cyc(b,a)+list(zip(path,path[1:])))
        if d==9:add('C4+K23',9,cyc(4)+[(a,b) for a in (4,5) for b in (6,7,8)])
    return links

def comps(p):
    pairs=list(combinations(range(p),2));seen=set()
    for m in range(1<<len(pairs)):
        g=graph(p,[e for j,e in enumerate(pairs) if m>>j&1])
        deg=[s.bit_count() for s in g]
        if min(deg)<1 or max(deg)>=p-1:continue
        reach=1
        while True:
            nr=reach
            for i in range(p):
                if reach>>i&1:nr|=g[i]
            if nr==reach:break
            reach=nr
        if reach!=(1<<p)-1:continue
        tri=0;bad=False
        for i,j,k in combinations(range(p),3):
            if g[i]>>j&1 and g[i]>>k&1 and g[j]>>k&1:
                tri+=1
                if g[i]&g[j]&g[k]:bad=True;break
        if bad or m.bit_count()-tri<p:continue # beta >=1, H2=0
        groups=[[i for i in range(p) if deg[i]==d] for d in sorted(set(deg))]
        def perm_key(perm):return tuple(sum(1<<j for j in range(p) if g[i]>>perm[j]&1) for i in perm)
        key=min(perm_key(tuple(i for t in ps for i in t)) for ps in product(*(permutations(G) for G in groups)))
        seen.add(key)
    return sorted(seen)

if __name__=='__main__':
    for name,g in sparse_links():print('L',name,len(g),*g)
    for p in (4,5,6):
        for i,g in enumerate(comps(p)):print('C',f'p{p}-{i}',p,*g)
