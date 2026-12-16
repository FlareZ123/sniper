import networkx as nx
from math import comb
import time,sys

def facet_normals(H):
    n=len(H); root=0
    order=list(nx.bfs_tree(H,root));adj=[list(H[i]) for i in range(n)]
    f=[None]*n; f[root]=0
    def rec(k):
        if k==n:
            seen={root};q=[root]
            for i in q:
                for j in adj[i]:
                    if j not in seen and abs(f[i]-f[j])==1:
                        seen.add(j);q.append(j)
            if len(seen)==n: yield tuple(f)
            return
        i=order[k]; vals=[f[j] for j in adj[i] if f[j] is not None]
        for v in range(max(vals)-1,min(vals)+2):
            f[i]=v
            yield from rec(k+1)
        f[i]=None
    yield from rec(1)

def vectors(H):
    n=len(H);base=2*n+3;return [base**i for i in range(n-1)]+[0]

def hstar(H,steps):
    d=len(H)-1;v=vectors(H);R={v[i]-v[j] for i,j in H.edges};R|={-a for a in list(R)}
    S={0}; L=[1]
    for t in range(1,steps+1):
        S.update({x+a for x in S for a in R})
        L.append(len(S))
    return [sum((-1)**j*comb(d+1,j)*L[i-j] for j in range(i+1)) for i in range(len(L))]

def check(G,e,full=False):
    n=len(G);d=n-1; H=G.copy();H.remove_edge(*e);i,j=e
    vs=vectors(H); hs={}
    for f in facet_normals(H):
        h=f[i]-f[j]-1
        if h>0:
            R=tuple(sorted(vs[u]-vs[v] for u,v in H.edges for u,v in [(u,v),(v,u)] if f[u]-f[v]==1))
            hs.setdefault(h,[]).append(R)
    if not hs: raise ValueError('not visible')
    heights=sorted(hs,reverse=True)
    if len(heights)==1 and heights[0]==1:return None
    K=d if full else d//2+1
    points={R:{0} for RS in hs.values() for R in RS}
    layers=[[1] for h in heights]
    for t in range(1,K+1):
        S=set()
        for k,h in enumerate(heights):
            for R in hs[h]:
                points[R]={x+a for x in points[R] for a in R}
                S.update(points[R])
            layers[k].append(len(S))
    hls=[[sum((-1)**j*comb(d,j)*L[i-j] for j in range(i+1)) for i in range(K+1)] for L in layers]
    rhs=[0]*(K+1); last=[0]*(K+1); deltas=[]
    for h,v in zip(heights,hls):
        delta=[a-b for a,b in zip(v,last)];deltas.append(delta)
        for r in range(h):
            for i,x in enumerate(delta):
                if i+1+r<=K:rhs[i+1+r]+=2*x
        last=v
    hg=hstar(G,K);hh=hstar(H,K);lhs=[x-y for x,y in zip(hg,hh)]
    if lhs!=rhs or any(any(x<0 for x in p) for p in deltas):
        return {'n':n,'edges':list(G.edges),'e':e,'heights':heights,'L':layers,'h':hls,'delta':deltas,'lhs':lhs,'rhs':rhs}
    if full:
        for k,h in enumerate(heights):
            delta=deltas[k];target=d-h-1
            if any(x!=0 for x in delta[target+1:]) or delta[:target+1]!=delta[:target+1][::-1]:
                return {'symmetry':False,'edges':list(G.edges),'e':e,'heights':heights,'h':hls,'delta':deltas,'lhs':lhs,'rhs':rhs}
    return None

if __name__=='__main__':
    t=time.time();count=0
    limit=int(sys.argv[1]) if len(sys.argv)>1 else 7
    full='--full' in sys.argv
    for G in nx.graph_atlas_g():
        n=len(G)
        if n<3 or n>limit or not nx.is_biconnected(G):continue
        for e in G.edges:
            H=G.copy();H.remove_edge(*e)
            if nx.shortest_path_length(H,*e)<3:continue
            v=check(G,e,full)
            count+=1
            if v:print('FOUND',v,flush=True);raise SystemExit(1)
    G=nx.Graph();G.add_nodes_from(range(8))
    G.add_edges_from([(int(e[0])-1,int(e[1])-1) for e in '12 16 17 23 34 38 45 56 67 78'.split()])
    assert check(G,(0,1),True) is None
    print('PASS',count,'marked atlas edges and full source Example 6.3',time.time()-t)
