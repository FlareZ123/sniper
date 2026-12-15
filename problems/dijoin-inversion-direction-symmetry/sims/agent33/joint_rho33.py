"""Primary cross-pairing rank in joint kernel witness bounds."""
from functools import lru_cache as cache
from math import prod

@cache(None)
def G(n,k):
    if n<0 or not 0<=k<=n:return 0
    k=min(k,n-k)
    return prod((1<<(n-i))-1 for i in range(k))//prod((1<<(k-i))-1 for i in range(k))

@cache(None)
def SG(n):return 1<<(n*(n+1)//2) if n>=0 else 0

@cache(None)
def multiplicity(z,H,w):
    if not 0<=w<=H<=2*z:return 0
    return min(sum(G(u,x)*G(H-u,w-x) for x in range(w+1)) for u in range(max(0,H-z),min(z,H)+1))

@cache(None)
def orth_pairs(z,rho,x,y):
    """Ordered subspaces in paired z-spaces with cross pairing rank rho."""
    if not 0<=rho<=z or not 0<=x<=z or not 0<=y<=z:return 0
    q=z-rho
    return sum(G(q,x-alpha)*G(rho,alpha)*(1<<(alpha*(q-x+alpha)))*G(z-alpha,y)
               for alpha in range(max(0,x-q),min(x,rho)+1))

@cache(None)
def rho_graph_bound(n,a,s,g,rho):
    """Joint-witness count; ignore quotient form but retain cross rank."""
    if not 0<=s<=a or not 0<=rho<=a-s:return 0
    z=a-s;total=0
    for j0 in range(s+1):
        H=max(0,a-g+1-2*j0)
        if H>2*z:continue
        best=G(s,j0)*SG(n-j0)
        for w in range(1,min(H,n-j0)+1):
            den=multiplicity(z,H,w)
            if not den:continue
            pairs=sum(orth_pairs(z,rho,x,w-x) for x in range(max(0,w-z),min(z,w)+1))
            v=G(s,j0)*(1<<(w*(s-j0)))*pairs*SG(n-j0-w)//den
            best=min(best,v)
        total+=best
    return min(SG(n),total)

@cache(None)
def rho_lower(a,s,X):
    """X is a certified upper bound on the actual marked second column."""
    return max(0,a-X)

@cache(None)
def range_bound(n,d,r,g,lo,hi,slo,shi,X):
    if not 0<=r<=min(d,2*n-d) or (d-r)%2:return 0
    m=(d-r)//2;best=0
    for a in range(max(0,lo),min(hi,m+r)+1):
        for s in range(max(0,slo,a-m),min(shi,a,r)+1):
            z=a-s
            rho=max(rho_lower(a,s,X),2*z-m-(r-s),0)
            if rho<=z:best=max(best,rho_graph_bound(n,a,s,g,rho))
    return best
