#!/usr/bin/env python3
"""Independent exact finite certificates for rooted half-radius clique gadgets.
No external packages. The augmenting search is only a witness generator:
all assigned forests, actual metric distances and interval covers are verified.
"""
from collections import deque
from itertools import combinations
from math import isqrt

def forest_path(edges, u, v):
    """Return the unique u-v path in a verified forest or None."""
    adj = {}
    for a,b in edges:
        adj.setdefault(a, []).append((b,(a,b)))
        adj.setdefault(b, []).append((a,(a,b)))
    prev={u:(None,None)}
    todo=[u]
    for w in todo:
        if w==v:
            out=[]
            while prev[w][0] is not None:
                w,e=prev[w];out.append(e)
            return out
        for x,e in adj.get(w,[]):
            if x not in prev:
                prev[x]=(w,e);todo.append(x)
    return None

def is_forest(n,edges):
    parent=list(range(n))
    def rep(v):
        while v!=parent[v]:
            v=parent[v]
        return v
    for u,v in edges:
        a,b=rep(u),rep(v)
        if a==b:return False
        parent[a]=b
    return True

def partition(c,b):
    n=c+b
    marks={(min(c+j,(j+1)%c),max(c+j,(j+1)%c)):j%c for j in range(b)}
    # The target is a_{(g(j)+1) mod c}, equal to (j+1) mod c.
    edges=[e for e in combinations(range(n),2) if e[1]>=c and e not in marks]
    groups=[i if i<c else (i-c)%c for i in range(n)]
    sets=[set() for _ in range(c)]
    owner={}
    for e in edges:
        queue=deque([e]);parent={e:None};end=None
        while queue and end is None:
            x=queue.popleft()
            for i in range(c):
                if i==groups[x[0]] or i==groups[x[1]] or owner.get(x)==i:
                    continue
                cycle=forest_path(sorted(sets[i]),*x)
                if cycle is None:
                    end=(x,i);break
                for y in cycle:
                    if y not in parent:
                        parent[y]=(x,i);queue.append(y)
        assert end is not None,(c,b,e)
        x,i=end
        updates={x:i}
        while parent[x] is not None:
            x,i=parent[x]
            updates[x]=i
        # All exchanges simultaneous, then independently check every forest.
        for x in updates:
            if x in owner:sets[owner[x]].remove(x)
        for x,i in updates.items():
            sets[i].add(x);owner[x]=i
        assert all(is_forest(n,F) for F in sets)
    assert set(owner)==set(edges)
    for e,i in marks.items():sets[i].add(e);owner[e]=i
    assert set(owner)==set(e for e in combinations(range(n),2) if e[1]>=c)
    assert all(is_forest(n,F) and all(i not in e for e in F) for i,F in enumerate(sets))
    return sets,marks


def rooted_centers(c,b):
    n=c+b;L=8*n;R=L//2
    sets,marks=partition(c,b)
    # (color, near endpoint, far endpoint, scaled offset), or vertex with v=w.
    balls=[(i,i,i,0) for i in range(c)]
    for i,F in enumerate(sets):
        adj=[[] for _ in range(n)]
        for u,v in sorted(F):adj[u].append(v);adj[v].append(u)
        marked={c+j for j in range(b) if j%c==i}
        for u in marked:
            assert len(adj[u])==1 and marks[tuple(sorted((u,adj[u][0])))]==i
        seen=set()
        for r in [0]+list(range(1,n)):
            if r in seen or not adj[r] or r in marked:continue
            stack=[(r,-1,0)];seen.add(r)
            while stack:
                v,p,d=stack.pop()
                if p>=0:
                    t=1 if v in marked else n+1-d
                    assert 0<t<R
                    balls.append((i,v,p,t))
                for w in adj[v]:
                    if w not in seen:seen.add(w);stack.append((w,v,d+1))
        assert all(not adj[v] or v in seen for v in range(n))
    assert all(not (v==0 and v!=w) for _,v,w,_ in balls)
    return balls,L


def verify(c,b,balls,L):
    n=c+b;R=L//2
    assert len(balls)==c+c*b+b*(b-1)//2
    interior=[(i,v,w,t) for i,v,w,t in balls if v!=w]
    assert sorted(tuple(sorted((v,w))) for _,v,w,_ in interior)==[e for e in combinations(range(n),2) if e[1]>=c]
    def vd(u,v):return 0 if u==v else L
    def tovertex(p,u):
        _,v,w,t=p
        if v==w:return vd(v,u)
        return min(vd(v,u)+t,vd(w,u)+L-t)
    def dist(p,q):
        _,v,w,t=p;_,x,y,s=q
        if v==w:return tovertex(q,v)
        if x==y:return tovertex(p,x)
        ans=min(tovertex(p,x)+s,tovertex(p,y)+L-s)
        if (v,w)==(x,y):ans=min(ans,abs(t-s))
        if (v,w)==(y,x):ans=min(ans,abs(L-t-s))
        return ans
    sep=min((dist(p,q) for p,q in combinations(balls,2) if p[0]==q[0]),default=L+1)
    assert sep>L
    def prefix(p,u,v):
        _,x,y,t=p
        if (x,y)==(u,v):return min(L,R+t)
        return max(0,R-tovertex(p,u))
    for u,v in combinations(range(n),2):
        a=max(prefix(p,u,v) for p in balls);b0=max(prefix(p,v,u) for p in balls)
        assert a+b0>=L,(u,v,a,b0)
    for p in balls:
        if p[1:]==(0,0,0):assert p[0]==0
        else:
            assert tovertex(p,0)>R
            if p[0]==0:assert tovertex(p,0)>L
    return sep


def main():
    for c in range(3,12):
        b=(1+isqrt(1+8*c*(c-2)))//2
        for j in range(b+1):
            balls,L=rooted_centers(c,j)
            sep=verify(c,j,balls,L)
        balls,L=rooted_centers(c,b)
        sep=verify(c,b,balls,L)
        print(f"c={c:2d} b={b:2d} n={c+b:2d} balls={len(balls):3d} separation={sep}/{L} rooted terminal PASS")
    print("All 76 positive-b and nine b=0 cases: exact rooted metric certificates PASS")

if __name__=='__main__':main()
