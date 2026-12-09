#!/usr/bin/env python3
"""Exhaustive tree diagnostics for WOWII 138; Python 3 + NetworkX."""
import networkx as nx

def data(G):
    n=len(G)
    A=[list(G[v]) for v in range(n)]
    sq=[sum(len(A[w]) for w in A[v]) for v in range(n)]
    mx=max(sq)
    M=[i for i in range(n) if sq[i]==mx]
    if len(M)<2:
        return None
    def distances(u):
        d=[-1]*n
        d[u]=0
        q=[u]
        for x in q:
            for w in A[x]:
                if d[w]<0:
                    d[w]=d[x]+1
                    q.append(w)
        return d
    s=n
    q=M.copy()
    owner=[-1]*n
    ds=[-1]*n
    for v in M:
        owner[v]=v
        ds[v]=0
    for v in q:
        for w in A[v]:
            if owner[w]<0:
                owner[w]=owner[v]
                ds[w]=ds[v]+1
                q.append(w)
            elif owner[w]!=owner[v]:
                s=min(s,ds[v]+ds[w]+1)
    d=distances(0)
    v=max(range(n),key=lambda i:d[i])
    D=max(distances(v))
    par=[-2]*n
    par[0]=-1
    q=[0]
    for v in q:
        for w in A[v]:
            if par[w]==-2:
                par[w]=v
                q.append(w)
    inc=[1]*n
    exc=[0]*n
    ci=[1]*n
    ce=[1]*n
    for v in reversed(q[1:]):
        p=par[v]
        inc[p]+=exc[v]
        ci[p]=min(2,ci[p]*ce[v])
        if inc[v]>exc[v]:
            exc[p]+=inc[v]
            ce[p]=min(2,ce[p]*ci[v])
        elif exc[v]>inc[v]:
            exc[p]+=exc[v]
            ce[p]=min(2,ce[p]*ce[v])
        else:
            exc[p]+=inc[v]
            ce[p]=2
    u=int((inc[0]>exc[0] and ci[0]==1) or
          (exc[0]>inc[0] and ce[0]==1))
    return D+1,s,u,M,mx

def main():
    expected={11:(1,0),12:(2,0),13:(7,0),14:(11,0),15:(32,0),
              16:(68,0),17:(202,0),18:(406,3)}
    total=0
    for n in range(2,19):
        counts=[0,0]
        size=0
        for G in nx.nonisomorphic_trees(n):
            size+=1
            z=data(G)
            if z is None:
                continue
            p,s,u,M,mx=z
            for j,d in enumerate((s,(s+1)//2)):
                if p<(2+u)*d:
                    counts[j]+=1
                    if j==1:
                        print("square witness",nx.to_graph6_bytes(
                            G,header=False).strip().decode(),z)
        assert tuple(counts)==expected.get(n,(0,0)),(n,counts)
        total+=size
        print(n,size,counts)
    assert total==205003
    print("PASS",total)
if __name__=="__main__":
    main()
