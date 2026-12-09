#!/usr/bin/env python3
"""Subcubic C4-cactus signed domination seed constructor and independent block DP."""
from collections import Counter
from math import prod
import sys

def construct(q):
    if q % 2 != 1:
        raise ValueError('q must be odd')
    a,b=1,q-1
    steps=[]
    while b:
        c=b//2
        x=(-c,a-c)
        y=(c-a,c)
        u=(abs(x[0]),abs(x[1])) if x[0]%2 else (abs(x[1]),abs(x[0]))
        p=u
        for j in range(4):
            if p==x or p==y:
                steps.append((j,p==y and p!=x))
                break
            p=(-p[1],p[0])
        else:
            raise AssertionError((a,b,x,y,u))
        a,b=u
    assert (a,b)==(1,0)
    edges=[]
    n=1
    r=0
    def path(k):
        nonlocal n,r
        for _ in range(k):
            edges.append((r,n));r=n;n+=1
    def square(opposite):
        nonlocal n,r
        u,v,w=n,n+1,n+2;n+=3
        edges.extend([(r,u),(u,v),(v,w),(w,r)])
        r=v if opposite else u
        path(2 if opposite else 4)
    path(2)
    for j,use_s in reversed(steps):
        path(j)
        square(False)
        if use_s:
            square(True)
    assert n<=3+15*len(steps)
    return n,edges,r,len(steps)

def independent_states(n,edges,root):
    """Find blocks from the edge list, then sum exact local selections."""
    sys.setrecursionlimit(max(10000, 4*n+100))
    adj=[[] for _ in range(n)]
    assert len({tuple(sorted(e)) for e in edges})==len(edges)
    for u,v in edges:
        assert 0<=u<n and 0<=v<n and u!=v
        adj[u].append(v);adj[v].append(u)
    assert len(adj[root])==1 and max(map(len,adj))<=3
    colors={root:0};stack=[root]
    while stack:
        u=stack.pop()
        for v in adj[u]:
            if v in colors:
                assert colors[u]!=colors[v]
            else:
                colors[v]=1-colors[u];stack.append(v)
    assert len(colors)==n
    tin=[-1]*n;low=[-1]*n;clock=0;es=[];blocks=[]
    def dfs(u,parent):
        nonlocal clock
        tin[u]=low[u]=clock;clock+=1
        for v in adj[u]:
            if v==parent:continue
            if tin[v]==-1:
                es.append((u,v));dfs(v,u);low[u]=min(low[u],low[v])
                if low[v]>=tin[u]:
                    block=[]
                    while True:
                        e=es.pop();block.append(e)
                        if e==(u,v):break
                    blocks.append(block)
            elif tin[v]<tin[u]:
                es.append((u,v));low[u]=min(low[u],tin[v])
    dfs(root,-1)
    assert clock==n and not es
    memberships=[[] for _ in range(n)];local=[]
    for i,bl in enumerate(blocks):
        deg=Counter(v for e in bl for v in e)
        assert (len(bl)==1 and len(deg)==2) or (len(bl)==4 and len(deg)==4 and set(deg.values())=={2})
        nb={v:set() for v in deg}
        for u,v in bl:nb[u].add(v);nb[v].add(u)
        for v in deg:memberships[v].append(i)
        local.append(nb)
    assert sum(len(bl) for bl in blocks)==len(edges)
    assert len(edges)-n+1==sum(len(bl)==4 for bl in blocks)
    def vertex(v,parent):
        triples=[block(i,v) for i in memberships[v] if i!=parent]
        p=prod(t[0] for t in triples)
        q=prod(t[1]+t[2] for t in triples)
        r=prod(t[2] for t in triples)
        return -p,q-r,r
    def block(i,v):
        nb=local[i];others=sorted(set(nb)-{v});states={w:vertex(w,i) for w in others}
        sums=[0,0,0]
        for pick_v in (False,True):
            for m in range(1<<len(others)):
                sel={w for j,w in enumerate(others) if m>>j&1}
                if pick_v:sel.add(v)
                term=1
                for w in others:
                    A,B,C=states[w]
                    term*=A if w in sel else B+C if nb[w]&sel else B
                sums[0 if pick_v else 1 if nb[v]&sel else 2]+=term
        return sums
    return vertex(root,-1),sum(len(bl)==4 for bl in blocks)

def brute(n,edges,r):
    masks=[1<<i for i in range(n)]
    for u,v in edges:masks[u]|=1<<v;masks[v]|=1<<u
    cov=[0]*(1<<n);res=[0,0,0];full=(1<<n)-1
    for s in range(1<<n):
        if s:
            l=s&-s;cov[s]=cov[s-l]|masks[l.bit_length()-1]
        if cov[s]|1<<r==full:
            res[0 if s>>r&1 else 1 if cov[s]>>r&1 else 2]+=(-1)**s.bit_count()
    return tuple(res)

def main():
    targets=list(range(-1001,1002,2))+[2**k+d for k in (64,128,256,512,1024) for d in (-1,1)]+[-2**k+d for k in (64,128,256,512,1024) for d in (-1,1)]
    max_n=max_steps=max_cycles=small=0
    for q in targets:
        n,es,r,steps=construct(q)
        st,cycles=independent_states(n,es,r)
        assert st==(1,q-1,-1),(q,st)
        assert steps<=1+((abs(q-1)//2+1)-1).bit_length()
        assert cycles<=2*steps
        if n<=20:
            assert brute(n,es,r)==st;small+=1
        max_n=max(max_n,n);max_steps=max(max_steps,steps);max_cycles=max(max_cycles,cycles)
    print(f'{len(targets)} exact targets; {small} full subset checks; max order {max_n}; max steps {max_steps}; max cycles {max_cycles}; all passed')
    if len(sys.argv)>1:
        q=int(sys.argv[1]);n,e,r,s=construct(q);print(f'q={q}, order={n}, root={r}, steps={s}, edges={e}')

if __name__=='__main__':main()
