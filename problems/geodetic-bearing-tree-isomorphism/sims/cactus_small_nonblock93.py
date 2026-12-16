#!/usr/bin/env python3
"""Exact bounded-order weighted cactus descriptor comparison, no graph-generation oracle.
For rank 2, the all-order ell<=4 theorem removes those leaf counts.
For other ranks, use all ell. Full deck comparison only for repeated coarse keys.
"""
from cactus_symbolic93 import *
import sys

def comps(n,k):
    if k==1:
        if n>=0:yield (n,)
        return
    for a in range(n+1):
        for b in comps(n-a,k-1):yield (a,)+b

def descriptors(T,n):
    # Weights of cycle arcs (in cyclic order), then bridges; exact total n+rank-1.
    D=len(T.edges());budget=n+len(T.cycles)-1-D
    if budget<0:return
    idx={};m=0
    for C in T.cycles:
        for i,u in enumerate(C):idx.setdefault(edge(u,C[(i+1)%len(C)]),[]).append(m);m+=1
    for u,v in T.bridges:idx[edge(u,v)]=[m];m+=1
    assert m==D
    # For 2 parallel arcs choose shorter first; isomorphism maps sorted parallel weights.
    loops=[];start=0
    for C in T.cycles:loops.append(tuple(range(start,start+len(C))));start+=len(C)
    maps=[]
    for p in topo_isos(T,T):
        q=list(range(D))
        for e,I in idx.items():
            J=idx[edge(p[e[0]],p[e[1]])]
            for i,j in zip(I,J):q[i]=j
        maps.append(tuple(q))
    maps=tuple(set(maps))
    for z in comps(budget,D):
        w=tuple(x+1 for x in z)
        lens=[sum(w[i] for i in I) for I in loops]
        if any(s<3 or s%2==0 for s in lens) or max(lens)<5:continue
        if any(len(I)==2 and w[I[0]]>w[I[1]] for I in loops):continue
        if any(tuple(w[j] for j in q)<w for q in maps):continue
        yield w

def graph(T,w):
    G=[[] for i in range(T.n)];p=0
    def e(u,v):G[u].append(v);G[v].append(u)
    def path(u,v,l):
        for _ in range(l-1):
            x=len(G);G.append([]);e(u,x);u=x
        e(u,v)
    for C in T.cycles:
        for i,u in enumerate(C):path(u,C[(i+1)%len(C)],w[p]);p+=1
    for u,v in T.bridges:path(u,v,w[p]);p+=1
    return G

def code(G,full=False):
    # Exact distance profiles at special roots, plus full deck on residuals.
    ans=[];n=len(G)
    for r in (range(n) if full else (i for i in range(n) if len(G[i])!=2)):
        D=[-1]*n;D[r]=0;Q=[r];children=[[] for i in G]
        for u in Q:
            for v in G[u]:
                if D[v]<0:D[v]=D[u]+1;Q.append(v);children[u].append(v)
        if not full:
            H=[0]*(max(D)+1)
            for d in D:H[d]+=1
            ans.append(bytes([len(G[r])]+H))
        else:
            def f(u):return b'('+b''.join(sorted(f(v) for v in children[u]))+b')'
            ans.append(f(r))
    return tuple(sorted(ans))

def unicyclic_topologies(ell):
    assert ell>=1
    tops=[decompose(((0,0),(0,1)))]
    for k in range(1,ell):
        new={}
        for T in tops:
            E=list(T.edges());q=T.n;w=q+1
            for i,(u,v) in enumerate(E):
                F=E[:i]+E[i+1:]+[edge(u,q),edge(v,q),edge(q,w)]
                U=decompose(tuple(sorted(F)));new.setdefault(topcode(U),U)
        tops=list(new.values())
    return tops

def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--rank',type=int,default=2);p.add_argument('--min-leaves',type=int,default=5);p.add_argument('--min-order',type=int,default=1);p.add_argument('--max-order',type=int,default=17);a=p.parse_args();t=time.time()
    r=a.rank
    for ell in range(a.min_leaves,min((a.max_order-2*r+2)//2,a.max_order-3*r-2)+1):
        if r==1 and ell==0:continue # pure odd cycles are unique at each order
        T=topologies(r,ell) if r>=2 else unicyclic_topologies(ell);print('rank',r,'leaves',ell,'topologies',len(T),flush=True)
        for n in range(max(a.min_order,2*ell+2*r-2,3*r+ell+2),a.max_order+1):
            S={};repeat=0;coll=[];N=0;fullcache={}
            for j,X in enumerate(T):
                for w in descriptors(X,n):
                    N+=1;G=graph(X,w);assert len(G)==n
                    key=code(G);z=(j,w)
                    if key not in S:S[key]=[z];continue
                    repeat+=1;F=code(G,True)
                    for y in S[key]:
                        if y not in fullcache:fullcache[y]=code(graph(T[y[0]],y[1]),True)
                        if fullcache[y]==F:coll.append((y,z));print('COLL',r,ell,n,y,z,flush=True)
                    S[key].append(z);fullcache[z]=F
            print('n',n,'descriptors',N,'repeated coarse',repeat,'full collisions',len(coll),'seconds',round(time.time()-t,2),flush=True)
if __name__=='__main__':main()
