from math import isqrt
from collections import deque

def graph(m, square=False):
    N=4*m if square else 2*m+1
    n=N+2+(3 if square else 2)*m
    g=[set() for _ in range(n)]
    def add(a,b):
        g[a].add(b);g[b].add(a)
    if not square: add(0,1)
    for i in range(2,N+2): add(0,i);add(1,i)
    x=0
    for i in range(m):
        z=N+2+(3 if square else 2)*i
        if square:
            y,w,v=z,z+1,z+2
            add(x,y);add(y,v);add(v,w);add(w,x)
        else:
            v,y=z,z+1
            add(x,v);add(v,y);add(y,x)
        x=v
    return g,N

def distances(g):
    ds=[]
    for a in range(len(g)):
        d=[-1]*len(g);d[a]=0;q=deque([a])
        while q:
            u=q.popleft()
            for v in g[u]:
                if d[v]<0:d[v]=d[u]+1;q.append(v)
        assert min(d)>=0
        ds.append(d)
    return ds

def cover(g,k,centers):
    d=distances(g)
    return all(any(d[u][v]<=r for r,u in centers) for v in range(len(g)))

def tri_centers(m,k,N):
    assert k>=3 and m<=k*(k-1)
    def x(i): return 0 if i==0 else N+2+2*(min(i,m)-1)
    def y(i): return N+3+2*(i-1) if i<=m else x(m)
    r=k-1
    centers=[(r,x(r-1)),(0,y(2*r))]
    end=2*r
    for s in range(k-2,0,-1):
        centers.append((s,x(end+s)))
        end+=2*s
    assert end==k*(k-1)
    return centers

def square_centers(m,k,N):
    assert 2*m+3<=k*k and k>=3
    def level(i):
        i=min(i,2*m)
        if i==-2:return 1
        if i==-1:return 2
        if i==0:return 0
        return N+2+3*((i-1)//2)+(2 if i%2==0 else 0)
    start=-2; centers=[]
    for r in range(k):
        centers.append((r,level(start+r)))
        start+=2*r+1
    return centers

def exact(g,k):
    ds=distances(g);full=(1<<len(g))-1
    balls=[]
    for r in range(k):
        cand=set(sum(1<<j for j,x in enumerate(d) if x<=r) for d in ds)
        balls.append([a for a in cand if not any(a!=b and a&b==a for b in cand)])
    # enumerate larger balls, choose a remaining point, etc. Radius 0 handles singleton.
    from functools import lru_cache
    @lru_cache(None)
    def dfs(r,covered):
        if r==0:return (full^covered).bit_count()<=1
        if (full^covered).bit_count()<=1:return True
        return any(dfs(r-1,covered|b) for b in balls[r])
    return dfs(k-1,0)

if __name__=='__main__':
    ct=0
    for square in (False,True):
        for m in range(1 if square else 2,51):
            g,N=graph(m,square)
            k=next(k for k in range(3,30) if (2*m+3<=k*k if square else m<=k*(k-1)))
            centers=square_centers(m,k,N) if square else tri_centers(m,k,N)
            assert sorted(r for r,_ in centers)==list(range(k))
            assert cover(g,k,centers),(square,m,k,centers)
            assert sorted((len(a)+1 for a in g),reverse=True)[0]<len(g)
            assert sum(sorted((len(a)+1 for a in g),reverse=True)[:2])>=len(g)
            ct+=1
            if m<=10:
                assert not exact(g,k-1),(square,m,k)
                assert exact(g,k),(square,m,k)
    print('constructive covers:',ct,'; exhaustive independently checked:',19)
