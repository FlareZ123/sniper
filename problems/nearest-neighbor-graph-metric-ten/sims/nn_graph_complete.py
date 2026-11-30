"""Exact graph completion for integer pair-distance bounds.
Usage: python nn_graph_complete.py N [--all] nn-survivors-N-*-1.txt
--all enumerates every compatible graph, rather than stopping after the
first witness per constraint system. All distance operations are integer.
"""
import sys,itertools,time
from functools import lru_cache
import numpy as np

def solve(n,L,A,allsol=False):
    es=list(itertools.combinations(range(n),2))
    edgebit=[[0]*n for _ in range(n)]
    for i,(u,v) in enumerate(es):edgebit[u][v]=edgebit[v][u]=1<<i
    allowed=[(u,v) for u,v in es if L[u][v]==1]
    allowedmask=sum(edgebit[u][v] for u,v in allowed)
    force=sum(edgebit[u][v] for u,v in es if A[u][v]==1)
    assert force&~allowedmask==0
    adj=[[] for _ in range(n)]
    for u,v in allowed:adj[u].append(v);adj[v].append(u)
    L=np.array(L);A=np.array(A);calls=0;seen=set();solutions=set()

    def dist(mask):
        D=np.full((n,n),100,dtype=np.int16);np.fill_diagonal(D,0)
        for i,(u,v) in enumerate(es):
            if mask>>i&1:D[u,v]=D[v,u]=1
        for k in range(n):D=np.minimum(D,D[:,k,None]+D[None,k,:])
        return D

    def add(D,u,v):
        # A shortest path uses the new positive-cost edge at most once.
        return np.minimum(D,np.minimum(D[:,u,None]+1+D[None,v,:],
                                      D[:,v,None]+1+D[None,u,:]))

    @lru_cache(None)
    def pathmasks(u,v,b):
        out=set()
        def rec(w,left,vis,mask):
            if w==v:out.add(mask);return
            if not left:return
            for x in adj[w]:
                if vis>>x&1:continue
                rec(x,left-1,vis|1<<x,mask|edgebit[w][x])
        rec(u,b,1<<u,0)
        return tuple(sorted(out,key=int.bit_count))

    def search(mask,D):
        nonlocal calls
        if mask in seen:return False
        seen.add(mask);calls+=1
        if np.any(D<L):return False
        fail=[(u,v) for u,v in es if D[u,v]>A[u,v]]
        if not fail:
            solutions.add(mask)
            if not allsol:return True
            # All extra edges are considered; lower bounds are monotone.
            for i,(u,v) in enumerate(es):
                if not ((allowedmask&~mask)>>i&1):continue
                DD=add(D,u,v)
                if np.all(DD>=L):search(mask|1<<i,DD)
            return False
        # A compatible supergraph must contain some allowed simple path
        # of length <=A[u,v] for every currently unmet upper bound.
        # Choose the smallest branching family; test every member.
        best=None
        for u,v in sorted(fail,key=lambda e:int(A[e])):
            opts=set(p&~mask for p in pathmasks(u,v,int(A[u,v])))
            good=[]
            for p in opts:
                DD=D
                for i,(a,b) in enumerate(es):
                    if p>>i&1:
                        DD=add(DD,a,b)
                        if np.any(DD<L):break
                else:good.append((p,DD))
            if not good:return False
            if best is None or len(good)<len(best):best=good
            if len(best)==1:break
        for p,DD in sorted(best,key=lambda x:x[0].bit_count()):
            if search(mask|p,DD) and not allsol:return True
        return False
    search(force,dist(force))
    return solutions,calls

def read(n,line):
    a=list(map(int,line.split()));m=n*(n-1)//2
    assert len(a)==2*m
    L=[[0]*n for _ in range(n)];A=[[0]*n for _ in range(n)]
    for i,(u,v) in enumerate(itertools.combinations(range(n),2)):
        L[u][v]=L[v][u]=a[i];A[u][v]=A[v][u]=a[m+i]
    return L,A

def tour(n,mask):
    es=list(itertools.combinations(range(n),2))
    D=np.full((n,n),100,dtype=np.int16);np.fill_diagonal(D,0)
    for i,(u,v) in enumerate(es):
        if mask>>i&1:D[u,v]=D[v,u]=1
    for k in range(n):D=np.minimum(D,D[:,k,None]+D[None,k,:])
    W=sum(int(D[i,i+1]) for i in range(n-1))+int(D[n-1,0])
    assert all(D[i,i+1]==min(D[i,j] for j in range(i+1,n)) for i in range(n-1))
    @lru_cache(None)
    def dp(s,v):
        if not s:return int(D[v,0])
        return min(int(D[v,u])+dp(s^(1<<u),u) for u in range(1,n) if s>>u&1)
    return W,dp((1<<n)-2,0),[(u,v) for i,(u,v) in enumerate(es) if mask>>i&1]

if __name__=='__main__':
    n=int(sys.argv[1]);assert 3<=n<=30
    allsol='--all' in sys.argv
    files=[f for f in sys.argv[2:] if f!='--all']
    start=time.time();total=calls=0;sol=set()
    for f in files:
        ct=win=0
        for line in open(f):
            L,A=read(n,line);s,c=solve(n,L,A,allsol)
            calls+=c;ct+=1;total+=1
            if s:
                win+=1;sol.update(s)
                print('FOUND',f,ct,'solutions',len(s),tour(n,next(iter(s))),flush=True)
        print('file',f,'cases',ct,'successful',win,'calls',calls,'sec',time.time()-start,flush=True)
    print('TOTAL',total,'calls',calls,'graphs',len(sol),'sec',time.time()-start,flush=True)
    if sol:
        open('nncomplete-solutions-%d.txt'%n,'w').write('\n'.join(map(str,sorted(sol)))+'\n')
