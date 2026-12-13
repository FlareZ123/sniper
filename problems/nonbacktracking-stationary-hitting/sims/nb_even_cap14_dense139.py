"""Exact degree-14 rooted-cap bounds through order 27.

The analytic proof is in even-cap14-dense-agent139.md. This standard-library
script checks its finite scalar ranges and optionally enumerates the complement
path/cycle classes at order 17, solving grounded Laplacians by exact Bareiss.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
import sys

D = 14
LAM = F(13, 12)

def A(k):
    a = 15-k
    return (F(a*(a-1), 14*k*15)/(1+14*LAM)
            + F(a, a+1)/(1+(k-1)*LAM)
            + F(k*(k-2), 14*(a+1)*16)/(1+15*LAM))

c = (F(2, 3)-F(1, D)+A(12))/16
M = [F(0)] + [max(A(2*r)-15*c, r*(A(2)-15*c)) for r in range(1, 7)]
assert 14*c == F(19206689, 33197280)

def rhs(n, k):
    return (n-1)*(F(1, D)+c)+M[k//2]

def full_bound(n, k):
    N = n-1
    ell = 2*D+2-n
    a = F(n*k, N)
    v2 = F(n, N)*(k-F(k*k, N))
    z = a-v2/ell
    mu = (D*N-F(k, N))/(N-1)
    var = D*(D+1)*N-k-F(2*k, N)+F(k*k, N*N)-(N-1)*mu**2
    assert ell > 0 and z > 0 and mu > 0 and var >= 0
    uc = F(N-1)/mu**2+var*(2*ell+mu)/(mu**3*ell**2)
    U = (1+v2/ell**2)**2/z**2+2*v2/(ell**3*z)+uc
    H = F(1,k+1)+F(N,D+1)
    pen = (k+1)*max(F(0),F(N,n)/a-F(1,k+1))**2
    return H+U-pen

def kron_bound(n, k):
    N = n-1
    ell = 2*D+1-n
    mu = F(D*N-1,N-1)
    var = D*(D+1)*N-2*D+k-1-(N-1)*mu**2
    assert ell > 0 and mu > 0 and var >= 0
    U = F(N-1)/mu**2+var*(2*ell+mu)/(mu**3*ell**2)
    H = F(N-k,D+1)+F(k,D)
    return H+U+F(1,k)+F((k-1)**2,k*ell**2)-F(k-1,(N+1)**2)

def scalar_checks():
    a = [(rhs(n,k)-full_bound(n,k),n,k) for n in range(17,28) for k in range(4,14,2)]
    b = [(rhs(n,2)-kron_bound(n,2),n,2) for n in range(17,28)]
    assert min(a)[0] > F(1,40)
    assert min(b)[0] > F(7,1000)
    print('full spectral: 55 parameter pairs, min margin',min(a))
    print('Kron spectral: 11 parameter pairs, min margin',min(b))

@lru_cache(None)
def partitions(n, k, minimum):
    if k==0:
        return ((),) if n==0 else ()
    if k*minimum>n:
        return ()
    return tuple((i,)+p for i in range(minimum,n//k+1)
                 for p in partitions(n-i,k-1,i))

def caps17(k):
    """Complement after deleting root: a=(16-k)/2 paths, plus cycles."""
    a = (16-k)//2
    for j in range(2*a,17):
        for paths in partitions(j,a,2):
            for b in range((16-j)//3+1):
                for cycles in partitions(16-j,b,3):
                    edges=[]; s=1
                    for t in paths:
                        edges.extend([(0,s),(0,s+t-1)])
                        edges.extend((i,i+1) for i in range(s,s+t-1))
                        s+=t
                    for t in cycles:
                        edges.extend((i,i+1) for i in range(s,s+t-1))
                        edges.append((s,s+t-1)); s+=t
                    assert s==17
                    C={tuple(sorted(e)) for e in edges}
                    G=set(combinations(range(17),2))-C
                    assert sum(0 in e for e in G)==k
                    assert all(sum(v in e for e in G)==D for v in range(1,17))
                    yield paths,cycles,G

def solve(A,b):
    """Fraction-free Bareiss elimination, exact residual check."""
    n=len(b); mat=[row[:]+[bi] for row,bi in zip(A,b)];prev=1
    for k in range(n-1):
        piv=mat[k][k]
        assert piv>0  # grounded graph Laplacian is positive definite
        for i in range(k+1,n):
            u=mat[i][k]
            for j in range(k+1,n+1):
                num=piv*mat[i][j]-u*mat[k][j]
                q,r=divmod(num,prev);assert r==0
                mat[i][j]=q
            mat[i][k]=0
        prev=piv
    x=[F(0)]*n
    for i in range(n-1,-1,-1):
        assert mat[i][i]>0
        x[i]=(F(mat[i][-1])-sum(mat[i][j]*x[j] for j in range(i+1,n)))/mat[i][i]
    assert all(sum(a*y for a,y in zip(row,x))==bi for row,bi in zip(A,b))
    return x

def score(G):
    adj=[[] for _ in range(17)]
    for u,v in G:
        adj[u].append(v);adj[v].append(u)
    total=F(0)
    for v in range(1,17):
        ids=[i for i in range(17) if i!=v];ix={i:j for j,i in enumerate(ids)}
        currents=[]
        for mod in (False,True):
            # Multiply modified conductances by 13: target edges 12, others 13.
            L=[[0]*16 for _ in ids]
            for i in ids:
                for u in adj[i]:
                    w=(12 if u==v else 13) if mod else 1
                    L[ix[i]][ix[i]]+=w
                    if u!=v:
                        L[ix[i]][ix[u]]-=w
            x=solve(L,[int(i==0) for i in ids])
            p=[(12 if mod else 1)*x[ix[u]] for u in adj[v]]
            assert sum(p)==1 and min(p)>=0
            currents.append(p)
        total+=sum(a*b for a,b in zip(*currents))-F(1,D)
    return total

def enumerate_caps17():
    counts=[]
    for k in range(2,14,2):
        best=None;count=0
        for paths,cycles,G in caps17(k):
            S=score(G);count+=1
            gap=S-16*c-M[k//2]
            if best is None or gap>best[0]:
                best=(gap,paths,cycles,S)
        counts.append(count)
        assert best[0]<-F(39,1000)
        print('degree',k,'count',count,'max excess over M',best,flush=True)
    assert counts==[2,7,18,38,63,77] and sum(counts)==205

if __name__=='__main__':
    scalar_checks()
    if '--enumerate17' in sys.argv:
        enumerate_caps17()
