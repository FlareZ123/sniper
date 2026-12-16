#!/usr/bin/env python3
"""Independent literal checker of the full planar outward-tree profile recurrence."""
from collections import deque
from functools import lru_cache
from itertools import combinations, permutations, product

L = ()

def node(*children):
    return tuple(sorted(children))

C = node(L,L)

def parse(s):
    i = 0
    def go():
        nonlocal i
        assert s[i] == '('; i += 1
        ch = []
        while s[i] == '(':
            ch.append(go())
        assert s[i] == ')'; i += 1
        assert len(ch) <= 2
        return node(*ch)
    t = go(); assert i == len(s); return t

@lru_cache(None)
def size(t):
    return 1 + sum(map(size,t))

def choose2(a):
    return a*(a+1)//2

@lru_cache(None)
def trees(n):
    if n==1: return (L,)
    ts={node(x) for x in trees(n-1)}
    for i in range(1,n-1):
        j=n-1-i
        if i>j: break
        ts.update(node(x,y) for x in trees(i) for y in trees(j))
    return tuple(sorted(ts))


def literal(t):
    # Vertex numbers are preorder; build all rooted automorphisms independently
    # by matching the (at most two) children at each vertex.
    parent=[]; depth=[]; child=[]; typ=[]
    def go(t,p,d):
        i=len(parent);parent.append(p);depth.append(d);child.append([]);typ.append(t)
        child[i].extend(go(u,i,d+1) for u in t)
        return i
    go(t,-1,0); n=len(parent)
    E={tuple(sorted((i,p))) for i,p in enumerate(parent) if p>=0}
    @lru_cache(None)
    def iso(i,j):
        assert typ[i]==typ[j]
        ans=[]
        for perm in permutations(child[j]):
            if any(typ[x]!=typ[y] for x,y in zip(child[i],perm)):continue
            for gs in product(*(iso(x,y) for x,y in zip(child[i],perm))):
                ans.append(((i,j),)+sum(gs,()))
        return tuple(ans)
    autos=[]
    for g in iso(0,0):
        assert len(g)==n
        autos.append(tuple(dict(g)[i] for i in range(n)))
    H=[(i,j) for i in range(n) for j in range(i+1,n)
       if depth[i]==depth[j] and len(child[i])+int(i!=0)<3 and len(child[j])+int(j!=0)<3]
    hidx={e:k for k,e in enumerate(H)}
    perms=[tuple(hidx[tuple(sorted((g[i],g[j])))] for i,j in H) for g in autos]
    def transform(mask,pm):
        return sum(1<<j for k,j in enumerate(pm) if mask>>k&1)
    akeys=set(); bkeys=[set() for _ in range(max(depth)+1)]
    tested=0; geodetic_count=0; accepted=0
    adj=[set() for _ in range(n)]
    for i,j in E: adj[i].add(j);adj[j].add(i)
    def bfs(s):
        d=[-1]*n;num=[0]*n;d[s]=0;num[s]=1;q=deque([s])
        while q:
            v=q.popleft()
            for w in adj[v]:
                if d[w]<0:d[w]=d[v]+1;q.append(w)
                if d[w]==d[v]+1:num[w]=min(2,num[w]+num[v])
        return d,num
    def blocks():
        # Tarjan edge-stack decomposition, returning edge sets of blocks.
        tin=[-1]*n;low=[0]*n;stack=[];res=[];clock=0
        def dfs(v,p):
            nonlocal clock
            tin[v]=low[v]=clock;clock+=1
            for w in adj[v]:
                if w==p:continue
                if tin[w]<0:
                    stack.append((v,w));dfs(w,v);low[v]=min(low[v],low[w])
                    if low[w]>=tin[v]:
                        b=[]
                        while True:
                            e=stack.pop();b.append(e)
                            if e==(v,w):break
                        res.append(b)
                elif tin[w]<tin[v]:
                    stack.append((v,w));low[v]=min(low[v],tin[w])
        dfs(0,-1);assert not stack and clock==n;return res
    def block_type(b):
        if len(b)==1:return 1
        adjb={}
        for i,j in b:
            adjb.setdefault(i,set()).add(j);adjb.setdefault(j,set()).add(i)
        if len(adjb)%2 and all(len(v)==2 for v in adjb.values()):return 2
        # Independently suppress degree-two paths; require simple K4 kernel.
        branch={v for v in adjb if len(adjb[v])==3}
        if len(branch)!=4 or any(len(ns) not in (2,3) for ns in adjb.values()):return 0
        pairs=set()
        for v in branch:
            for w in adjb[v]:
                x,y=v,w
                while y not in branch:
                    x,y=y,next(iter(adjb[y]-{x}))
                if y==v:return 0
                pairs.add(tuple(sorted((v,y))))
        if len(pairs)!=6:return 0
        return 3
    def check(mask):
        nonlocal tested,geodetic_count,accepted
        tested+=1
        ds,ns=bfs(0)
        assert ds==depth and all(x==1 for x in ns)
        if any(any(x!=1 for x in bfs(s)[1]) for s in range(1,n)):return
        geodetic_count+=1
        bs=blocks();bt=[block_type(b) for b in bs]
        if 0 in bt:return
        accepted+=1
        masks=[transform(mask,pm) for pm in perms]
        akeys.add(min(masks))
        bridges={tuple(sorted(b[0])) for b in bs if len(b)==1}
        for v in range(n):
            if len(adj[v])> (1 if v==0 else 2):continue
            w=v
            while w and tuple(sorted((w,parent[w]))) in bridges:w=parent[w]
            if w:continue
            bkeys[depth[v]].add(min((m,g[v]) for m,g in zip(masks,autos)))
    def search(k,mask):
        if k==len(H):check(mask);return
        search(k+1,mask)
        i,j=H[k]
        if len(adj[i])<3 and len(adj[j])<3:
            adj[i].add(j);adj[j].add(i);search(k+1,mask|(1<<k));adj[i].remove(j);adj[j].remove(i)
    search(0,0)
    return (len(akeys),tuple(map(len,bkeys))), (tested,geodetic_count,accepted)

SEEDS=("((()())(()((()()))))", "((()(()))(()((()()))))", "((()())(()(((()())(()((()())))))))")


if __name__ == '__main__':
    import sys,time
    from planar_full_fast81 import profile
    N=int(sys.argv[1]) if len(sys.argv)>1 else 12
    t0=time.monotonic(); total=[0,0,0];count=0
    for n in range(1,N+1):
        for t in trees(n):
            ref,stats=literal(t)
            assert ref==profile(t),(n,t,ref,profile(t))
            total=[a+b for a,b in zip(total,stats)];count+=1
        print(n,count,total,round(time.monotonic()-t0,3),flush=True)
