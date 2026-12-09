"""Exact/sparse Hodge diagnostic for shifted (Schubert) basis graphs.
Requires Python 3, numpy, scipy. Run --exact-dyck 4 or --numeric-schubert 9.
Numerical eigenvalues are heuristic only. Integer symmetric elimination is exact.
"""
import argparse
from itertools import combinations
import numpy as np
from scipy.sparse import coo_matrix, diags
from scipy.sparse.linalg import eigsh

def matrix(N, w):
    r=len(w)
    bases=[sum(1<<j for j in c) for c in combinations(range(N),r)
           if all(x<=y for x,y in zip(c,w))]
    if len(bases)<2:
        return None
    S=set(bases)
    b=[sum(j<k for j in w) for k in range(N+1)]
    W=set(w)
    tau=min(p-b[p]+r-b[p] for p in range(1,N)
            if p-1 not in W and p in W)
    edges=[]
    down={}
    for x in bases:
        down[x]=[]
        H=[(x&((1<<k)-1)).bit_count()-b[k] for k in range(N+1)]
        for i in range(N):
            if not x>>i&1: continue
            for j in range(i+1,N):
                if x>>j&1: continue
                y=x^(1<<i)^(1<<j)
                if y not in S: continue
                L=max(k for k in range(i+1) if H[k]==0)
                R=min(k for k in range(j+1,N+1) if H[k]==0)
                e=(x,i,j)
                cuts=frozenset(k for k in range(1,N)
                               if i<k<=j and H[k]==1)
                down[x].append((e,cuts))
                edges.append((e,R-b[R]+r-b[L]-tau))
    ix={e:i for i,(e,_) in enumerate(edges)}
    D=np.array([v for _,v in edges],dtype=np.int64)
    row=[]; col=[]; val=[]
    for a,((x,i,j),_) in enumerate(edges):
        for p in range(N):
            if p in (i,j) or not x>>p&1: continue
            for q in range(N):
                if q in (i,j) or x>>q&1: continue
                y=x^(1<<p)^(1<<q)
                z=ix.get((y,i,j))
                if z is None: continue
                row.append(a); col.append(z); val.append(-1); D[a]+=1
    for moves in down.values():
        for (e,U),(f,V) in combinations(moves,2):
            if e[1]!=f[1] and e[2]!=f[2] and U&V:
                a,z=ix[e],ix[f]
                row.extend([a,z]); col.extend([z,a]); val.extend([1,1])
    M=coo_matrix((np.array(val,dtype=np.int64),(row,col)),
                 shape=(len(edges),)*2).tocsr()+diags(D,dtype=np.int64)
    assert (M-M.T).nnz==0
    return M

def exact_psd(M):
    A=[[int(x) for x in row] for row in M.toarray()]
    n=len(A); prev=1; rank=0
    for k in range(n):
        p=A[k][k]
        if p<0 or (p==0 and any(A[k][j] for j in range(k+1,n))):
            return False,rank
        if p==0: continue
        rank+=1
        for i in range(k+1,n):
            x=A[i][k]
            for j in range(i,n):
                q,rem=divmod(p*A[i][j]-x*A[j][k],prev)
                assert rem==0
                A[i][j]=A[j][i]=q
        prev=p
    return True,rank

def numeric_min(M):
    if M.shape[0]<=120 or M.nnz==0:
        return np.linalg.eigvalsh(M.toarray())[0]
    return eigsh(M.astype(float),k=1,which="SA",return_eigenvectors=False,
                 tol=1e-6,v0=np.random.default_rng(42).normal(size=M.shape[0]))[0]

if __name__=="__main__":
    p=argparse.ArgumentParser()
    p.add_argument("--exact-dyck",type=int,default=0)
    p.add_argument("--numeric-dyck",type=int,default=0)
    p.add_argument("--numeric-schubert",type=int,default=0)
    a=p.parse_args()
    for m in range(1,a.exact_dyck+1):
        M=matrix(2*m,tuple(range(1,2*m,2)))
        print("EXACT",m,M.shape[0],exact_psd(M),flush=True)
    for m in range(1,a.numeric_dyck+1):
        M=matrix(2*m,tuple(range(1,2*m,2)))
        if M.shape[0]<10:
            ev=np.linalg.eigvalsh(M.toarray())
        else:
            ev=np.sort(eigsh(M.astype(float),k=5,which="SA",
                             return_eigenvectors=False,tol=1e-8))
        print("NUMERIC DYCK",m,M.shape[0],ev,flush=True)
    for N in range(3,a.numeric_schubert+1):
        count=0;bad=0;worst=0.
        for r in range(1,N):
            for w in combinations(range(N),r):
                M=matrix(N,w)
                if M is None: continue
                count+=1
                e=numeric_min(M)
                if e<-1e-7: bad+=1;worst=min(worst,e)
        print("NUMERIC SCHUBERT",N,count,bad,worst,flush=True)
