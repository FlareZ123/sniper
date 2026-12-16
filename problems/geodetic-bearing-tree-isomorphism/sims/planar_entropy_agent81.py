#!/usr/bin/env python3
"""Exact restricted-planar outward-tree recurrence and independent literal graph check.
Python >=3.10, standard library only. Default checks the three proof seeds and
all binary rooted shapes through 9 vertices. No search heuristic is a premise.
"""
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
def profile(t):
    if not t:
        return 1, (1,)
    if len(t) == 1:
        a,b = profile(t[0]); return a, (a,)+b
    u,v = t
    a,b = profile(u); c,e = profile(v)
    same = u == v
    A = (choose2(a)+sum(map(choose2,b)) if same else
         a*c+sum(x*y for x,y in zip(b,e)))
    B = (0,) + tuple((c*(b[d] if d<len(b) else 0) +
                    (0 if same else a*(e[d] if d<len(e) else 0)))
                   for d in range(max(len(b),len(e))))
    # The additional block is K4 with the three edges incident to one
    # branch subdivided once; entry is one of its degree-2 vertices.
    near,far = (u,v) if u == C else (v,u)
    if near == C and len(far) == 2 and all(len(w)<=1 for w in far):
        x,y = far
        p = profile(x[0])[0] if x else 1
        q = profile(y[0])[0] if y else 1
        A += choose2(p) if x==y else p*q
    return A,B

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
        if len(adjb)!=7 or len(b)!=9:return 0
        d2={v for v in adjb if len(adjb[v])==2};d3=set(adjb)-d2
        if len(d2)!=3 or len(d3)!=4 or any(len(adjb[v])!=3 for v in d3):return 0
        # All three mediators share exactly one common branch vertex, and
        # each has a different second branch neighbor; other three form K3.
        common=set.intersection(*(adjb[v] for v in d2))
        if len(common)!=1:return 0
        f=next(iter(common)); other=d3-{f}
        if f not in d3 or adjb[f]!=d2:return 0
        if {next(iter(adjb[v]-{f})) for v in d2}!=other:return 0
        if not all(other-{v} <= adjb[v] for v in other):return 0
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

def main():
    import sys
    N=int(sys.argv[1]) if len(sys.argv)>1 else 9
    totals=[0,0,0];count=0
    for n in range(1,N+1):
        for t in trees(n):
            ref,stats=literal(t)
            assert ref==profile(t),(n,t,ref,profile(t))
            count+=1
            totals=[x+y for x,y in zip(totals,stats)]
    print('All small rooted trees PASS:',count,'tree shapes; degree-feasible / geodetic / restricted labeled completions',totals)
    prod=1;mass=0
    for s in SEEDS:
        t=parse(s); a,b=profile(t);ref,stats=literal(t)
        assert (a,b)==ref
        print('Seed',size(t),a,b,'literal counts',stats)
        prod*=a+b[2];mass+=size(t)+1
    assert (prod,mass)==(151424,41)
    assert prod*10000**mass > 13353**mass
    print('Strict comparison PASS:',prod,'^(1/',mass,') > 13353/10000',sep='')
if __name__=='__main__': main()
