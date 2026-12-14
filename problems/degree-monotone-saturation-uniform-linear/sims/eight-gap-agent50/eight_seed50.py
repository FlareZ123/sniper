#!/usr/bin/env python3
"""8-saturated seed family: b>=4 even, four cubics per block, two paired lows,
one quartic per block. Exact tests recompute degrees after every insertion."""
from itertools import combinations

def seed(b=4):
    assert b>=4 and b%2==0
    E=set()
    def add(x,y):
        assert x!=y and tuple(sorted((x,y))) not in E
        E.add(tuple(sorted((x,y))))
    # labels P4: 4i+0,...,4i+3; anomalies 4b+i; lows 5b+2i,5b+2i+1.
    for i in range(b):
        for j in range(3):add(4*i+j,4*i+j+1)
        for j in range(3):add(4*i+j,4*b+i)
        add(4*i+3,4*b+(i+1)%b)
        add(4*i,5*b+2*i);add(4*i+3,5*b+2*i+1)
    for i in range(b//2):
        for j in range(2):add(5*b+2*i+j,5*b+2*(i+b//2)+j)
    return 7*b,sorted(E)

def mask_graph(n,m):return n,[(i,j) for j in range(1,n) for i in range(j) if m>>(j*(j-1)//2+i)&1]
def union(g,h):
    n,E=g;m,F=h;return n+m,E+[(u+n,v+n) for u,v in F]
def check(g,k=8):
    n,E=g;a=[0]*n
    for u,v in E:
        assert not a[u]>>v&1;a[u]|=1<<v;a[v]|=1<<u
    d=[x.bit_count() for x in a]
    def path():
        arcs=[sum(1<<j for j in range(n) if a[i]>>j&1 and d[i]<=d[j]) for i in range(n)]
        def dfs(x,used,r):
            if r==0:return True
            avail=arcs[x]&~used
            while avail:
                y=(avail&-avail).bit_length()-1;avail&=avail-1
                if dfs(y,used|1<<y,r-1):return True
            return False
        return any(dfs(i,1<<i,k-1) for i in range(n))
    assert not path(),('old path',n)
    count=0
    for u,v in combinations(range(n),2):
        if a[u]>>v&1:continue
        a[u]|=1<<v;a[v]|=1<<u;d[u]+=1;d[v]+=1
        ok=path()
        a[u]^=1<<v;a[v]^=1<<u;d[u]-=1;d[v]-=1
        if not ok:return False,(u,v),[x.bit_count() for x in a]
        count+=1
    return True,count
if __name__=='__main__':
    S=seed(4);T=mask_graph(9,65743380511);U=mask_graph(10,31115059402324)
    for name,g,expected in [('S',S,338),('T',T,17),('U',U,29),('SS',union(S,S),1460),('ST',union(S,T),607),('SU',union(S,U),647),('TT',union(T,T),115),('TU',union(T,U),136),('UU',union(U,U),158)]:
        ans=check(g)
        print(name,g[0],len(g[1]),ans,flush=True)
        assert ans==(True,expected)
