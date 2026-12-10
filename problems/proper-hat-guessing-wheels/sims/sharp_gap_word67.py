"""Exact omission-gap reduction for paired forward interval words."""
from collections import deque

def gap_word(s,w,d,D):
    if w%2:return None
    m=2*s;L=w//2;h=m-d;k=m-D;J=m-L;a=h-(L-s);b=h-k-1
    assert 0<d<m and 0<D<m and s<L<m and 0<h<m
    if a<1:return None
    assert 0<=b<h-1 and a<h
    for own in ((1,) if d%2 else (1,0)):
        adj=[[] for _ in range(h)]
        def edge(i,j,c):adj[i%h].append((j%h,c+m*(i//h-j//h)))
        for i in range(h):
            edge(i+1,i,-(2 if own and i==0 else 1))
            edge(i+a,i,-J)
            if b:edge(i,i+b,k)
        for i in (range(-b,1) if own else range(-b,0)):
            edge(i,i+b+1,k)
        dist=[m*i//h for i in range(h)];dep=[0]*h;inq=[True]*h;q=deque(range(h));fail=False
        while q and not fail:
            i=q.popleft();inq[i]=False;di=dist[i]
            for j,c in adj[i]:
                v=di+c
                if v<dist[j]:
                    dist[j]=v;dep[j]=dep[i]+1
                    if dep[j]>=h:fail=True;break
                    if not inq[j]:
                        if q and v<dist[q[0]]:q.appendleft(j)
                        else:q.append(j)
                        inq[j]=True
        if fail:
            # Exact Bellman-Ford fallback, so a failed heuristic is not a verdict.
            dist=[0]*h
            for _ in range(h):
                changed=False
                for i in range(h):
                    for j,c in adj[i]:
                        if dist[j]>dist[i]+c:dist[j]=dist[i]+c;changed=True
                if not changed:break
            else:
                continue
        gaps=[dist[(i+1)%h]-dist[i]+m*(i+1==h) for i in range(h)]
        assert min(gaps)>=1 and sum(gaps)==m and (not own or gaps[0]>=2)
        R=[1]*m;p=-1 if own else 0
        for g in gaps:R[p%m]=0;p+=g
        assert R[0]==own and sum(R)==d
        pref=[0]
        for v in R*2:pref.append(pref[-1]+v)
        assert max(pref[i+L]-pref[i] for i in range(m))<=s
        assert all(pref[i+D]-pref[i]>=2*D-m-(i==0 or i+D>m) for i in range(m))
        return R
    return None
