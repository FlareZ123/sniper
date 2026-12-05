"""Exact rational certificate for Gamma(K11), using integer units of 1/100."""
from itertools import combinations
from collections import deque
N, L, C = 11, 100, 5
TREES = [
 [(1,5),(1,10),(2,7),(3,5),(3,6),(4,5),(4,8),(7,8),(7,9)],
 [(0,6),(0,9),(2,10),(3,8),(4,6),(4,7),(5,8),(8,9),(8,10)],
 [(0,7),(0,8),(1,7),(3,10),(4,9),(5,9),(6,9),(7,10),(9,10)],
 [(0,5),(1,8),(1,9),(2,6),(2,8),(4,10),(5,6),(5,7),(5,10)],
 [(0,10),(1,6),(2,5),(2,9),(3,7),(3,9),(6,7),(6,8),(6,10)],
]
LEAVES = [{6,10},{7},{8},{9},{5}]

def edge(u,v): return tuple(sorted((u,v)))

def make_balls():
    balls=[]
    supports=[]
    for i,T in enumerate(TREES):
        adj=[[] for _ in range(N)]
        for u,v in T:
            assert 0<=u<v<N and i not in (u,v)
            adj[u].append(v); adj[v].append(u); supports.append((u,v))
        root=5+i; par={root:None}; depth={root:0}; q=deque([root])
        while q:
            u=q.popleft()
            for v in adj[u]:
                if v not in par: par[v]=u; depth[v]=depth[u]+1; q.append(v)
        assert len(T)==N-2 and set(par)==set(range(N))-{i}
        balls.append((i,i,i,0))  # (color, near endpoint, far endpoint, offset)
        for u in par:
            if u==root: continue
            v=par[u]
            if u in LEAVES[i]:
                assert len(adj[u])==1 and v<5
                t=1
            else: t=20-depth[u]
            assert 0<t<50
            balls.append((i,u,v,t))
    assert sorted(supports)==[(u,v) for u,v in combinations(range(N),2) if v>=5]
    return balls

def endpoints(ball):
    _,u,v,t=ball
    return [(u,0)] if u==v else [(u,t),(v,L-t)]

def dist(a,b):
    z=min(x+y+(0 if u==v else L) for u,x in endpoints(a) for v,y in endpoints(b))
    _,u,v,t=a; _,w,z2,s=b
    if u!=v and edge(u,v)==edge(w,z2):
        z=min(z,abs(t-(s if u==w else L-s)))
    return z

def intervals(ball,u,v):
    # Every route to the interior of uv either stays on that edge or enters at an endpoint.
    d0=min(d+(0 if w==u else L) for w,d in endpoints(ball))
    d1=min(d+(0 if w==v else L) for w,d in endpoints(ball))
    if d0<=50:yield (0,50-d0)
    if d1<=50:yield (L-(50-d1),L)
    _,a,b,t=ball
    if a!=b and edge(a,b)==edge(u,v):
        x=t if a==u else L-t
        yield max(0,x-50),min(L,x+50)

def verify(balls):
    mind=min(dist(a,b) for a,b in combinations(balls,2) if a[0]==b[0]); assert mind>100
    for u,v in combinations(range(N),2):
        spans=sorted(s for b in balls for s in intervals(b,u,v)); end=0
        for x,y in spans:
            assert x<=end,(u,v,x,end);end=max(end,y)
        assert end==L,(u,v,end)
    print('PASS:',len(balls),'balls;',N*(N-1)//2,'complete edges; minimum same-color distance',f'{mind}/100')
if __name__=='__main__':verify(make_balls())
