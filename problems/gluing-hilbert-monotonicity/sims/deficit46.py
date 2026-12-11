from heapq import heappush, heappop

def cert(G):
    m=min(G); L=max(G); ds=[g-m for g in G if g>m]
    dist=[None]*m; dist[0]=(0,0); pq=[(0,0,0)]
    while pq:
        d,c,r=heappop(pq)
        if dist[r]!=(d,c): continue
        for x in ds:
            nr=(r+x)%m; cand=(d+x,c+1)
            if dist[nr] is None or cand<dist[nr]:
                dist[nr]=cand; heappush(pq,(*cand,nr))
    assert all(x is not None for x in dist)
    J=max(c for d,c in dist)
    maxd=max((J-1)*(L-m),max(d for d,c in dist))
    cost=[0]+[None]*maxd
    for d in range(1,maxd+1):
        opts=[cost[d-x]+1 for x in ds if x<=d and cost[d-x] is not None]
        if opts: cost[d]=min(opts)
    assert all(cost[d]==c and all(cost[e] is None for e in range(r,d,m)) for r,(d,c) in enumerate(dist))
    def layer(j):
        a=[]
        for d in range(j*(L-m)+1):
            if cost[d] is None or cost[d]>j: continue
            if any(cost[d-t*m] is not None and cost[d-t*m]<=j+t for t in range(1,d//m+1)): continue
            a.append(m*j+d)
        return a
    H=[len(layer(j)) for j in range(J)]
    print('G=',G,'J=',J,'maxd=',maxd,'H=',H+[m]); print('dist=',dist)
    return dist,J,H

if __name__=="__main__":
    A=cert([40,41,64,67,72,75])
    T=cert([113,120,123,192,201,216,225])
    assert A[2]+[40]==[1,6,18,30,36,38]+[39]*17+[40]
    assert T[2]+[113]==[1,7,24,50,76,94,101,104,103,106,109,112,113]
