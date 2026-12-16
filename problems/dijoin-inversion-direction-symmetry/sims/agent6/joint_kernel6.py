#!/usr/bin/env python3
"""Exact joint kernel witness counts for bilinear forms over F_2.

The formula counts P,Q in the right and left kernels with P cap C = Q cap C
of dimension j0, and with Omega(P,Q)=0.  Keys (j,alpha,beta,chi) record
radical intersection and the three ranks in the quotient-nullity theorem.
No sampling, and no external dependencies.  A caller may substitute a sharper
certified graph-count callback for elementary_graph_bound.
"""
from collections import defaultdict
from functools import lru_cache as cache
from math import prod

@cache(None)
def G(n, k):
    if n < 0 or k < 0 or k > n:
        return 0
    k = min(k, n-k)
    return prod((1 << (n-i))-1 for i in range(k)) // prod((1 << (k-i))-1 for i in range(k))

@cache(None)
def sub_rank(n, p, k, j):
    """k-subspaces of n-space on which a fixed rank-p map has rank j."""
    if not (0 <= p <= n and 0 <= j <= min(k,p) and 0 <= k-j <= n-p):
        return 0
    return G(n-p,k-j)*G(p,j)*(1 << (j*(n-p-k+j)))

@cache(None)
def pair_core(z, rho, kappa, sigma, x, y):
    """Exact pair counts after quotienting the common kernel C.

    z = dimension of each projected kernel; rho = primary cross rank;
    kappa = dimension of intersection of their images modulo polar radical;
    sigma = rank of secondary pairing modulo that intersection.
    x,y = dimensions of projected witnesses, NOT including j0 common vectors.
    Returns tuples (eta,alpha,beta,chi,count), eta = projected intersection.
    """
    q = z-rho
    D = q-kappa
    if not (0 <= rho <= z and 0 <= kappa <= q and 0 <= sigma <= D and 0 <= x <= z and 0 <= y <= z):
        return ()
    cells = defaultdict(int)
    for alpha in range(max(0,x-q),min(x,rho)+1):
        rx = x-alpha
        cx = G(rho,alpha)*(1 << (alpha*(q-rx)))
        for beta in range(max(0,y-q),min(y,rho-alpha)+1):
            ry = y-beta
            cy = G(rho-alpha,beta)*(1 << (beta*(q-ry)))
            # Choose kernel pieces, including their intersections with T.
            for i in range(max(0,rx-D),min(rx,kappa)+1):
                px = rx-i
                for j in range(max(0,ry-D),min(ry,kappa)+1):
                    py = ry-j
                    lift = 1 << (px*(kappa-i)+py*(kappa-j))
                    # Distribution of secondary pairing rank on the pieces
                    # modulo T.  First choose px-space, then py-space.
                    dist = defaultdict(int)
                    for theta in range(min(px,sigma)+1):
                        b = sub_rank(D,sigma,px,theta)
                        if not b: continue
                        for chi in range(min(theta,py)+1):
                            v = sub_rank(D,theta,py,chi)
                            if v: dist[chi] += b*v
                    for eta in range(max(0,i+j-kappa),min(i,j)+1):
                        tcnt = G(kappa,i)*G(i,eta)*G(kappa-i,j-eta)*(1 << ((j-eta)*(i-eta)))
                        if not tcnt: continue
                        f = cx*cy*lift*tcnt
                        for chi, count in dist.items():
                            cells[eta,alpha,beta,chi] += f*count
    return tuple((*key,cnt) for key,cnt in sorted(cells.items()))


def pair_cells(a,s,rho,kappa,sigma,j0,x,y):
    """Actual witness-pair counts, with j0 = dim(P cap C)=dim(Q cap C).

    We count all pairs with the SAME common subspace J0, over every choice of
    that J0; P,Q have dimensions j0+x,j0+y.  The intersection with the polar
    radical of P+Q has dimension j=j0+eta.
    """
    if not 0 <= j0 <= s <= a: return ()
    f = G(s,j0)*(1 << ((x+y)*(s-j0)))
    return tuple((j0+eta,alpha,beta,chi,f*cnt) for eta,alpha,beta,chi,cnt in pair_core(a-s,rho,kappa,sigma,x,y))

@cache(None)
def SG(n):
    return (1 << (n*(n+1)//2)) if n >= 0 else 0

@cache(None)
def I(m,b):
    if not 0 <= b <= m: return 0
    return prod((1 << (2*m-i))- (1 << i) for i in range(b)) // prod((1 << b)-(1 << i) for i in range(b))

@cache(None)
def Iso(d,r,t):
    if not (0 <= r <= d and (d-r)%2 == 0 and 0 <= t <= d):return 0
    m=(d-r)//2
    return sum(G(r,j)*I(m,t-j)*(1 << ((t-j)*(r-j))) for j in range(max(0,t-m),min(t,r)+1))

@cache(None)
def L(n):
    return prod((1 << i)+1 for i in range(1,n+1)) if n>=0 else 0

@cache(None)
def Avoid(n,d,r):
    if not (0 <= r <= min(d,2*n-d) and (d-r)%2 == 0): return 0
    ans=sum((-1)**i*(1 << (i*(i-1)//2))*Iso(d,r,i)*L(n-i) for i in range(min(n,(d+r)//2)+1))
    assert ans>=0
    return ans

@cache(None)
def elementary_graph_bound(n,d,r,g,a=None):
    """Safe graph cap from intersection dimension only; ignores a and rank.

    Counts polar-isotropic t-spaces in W and exact-intersection Lagrangian
    extensions, also using the elementary symmetric graph cap.
    """
    if not (0<=r<=min(d,2*n-d) and (d-r)%2==0): return 0
    m=(d-r)//2
    if a is not None and not 0<=a<=m+r:return 0
    tmin=max(0,(d-g+2)//2)
    ans=0
    for t in range(tmin,min(n,m+r)+1):
        for ar in range(max(0,t-m),min(t,r)+1):
            c=G(r,ar)*I(m,t-ar)*(1 << ((t-ar)*(r-ar)))
            if c:
                ans+=c*min(SG(n-t),Avoid(n-t,d-2*t+ar,r-ar))
    return min(SG(n),ans)

@cache(None)
def multiplicity(z,H,w):
    """Minimum witness-pair multiplicity with projected dimensions sum >= H."""
    if not 0<=w<=H<=2*z:return 0
    return min(sum(G(u,x)*G(H-u,w-x) for x in range(w+1)) for u in range(max(0,H-z),min(z,H)+1))


def joint_fixed(n,d,r,g,a,s,rho,kappa,sigma,cap=elementary_graph_bound,witness_sizes=None):
    """Upper count of bad symmetric graph Lagrangians for one exact profile.

    cap(n',d',r',g',a') must upper-count bad quotient graph Lagrangians.
    The default elementary cap is weak but independent of repository helpers.
    For each j0 stratum, minimize over chosen witness total sizes w<=H.
    witness_sizes=None tries all w, or give e.g. lambda H: (0,H//2,H).
    """
    if not (0<=r<=min(d,2*n-d) and (d-r)%2==0):return 0
    m=(d-r)//2;z=a-s
    if not (0<=s<=min(a,r) and 0<=z<=m and 0<=rho<=z and 0<=kappa<=min(z-rho,r-s)
            and 2*z-kappa-rho<=m and 0<=sigma<=z-rho-kappa):return 0
    total=0
    for j0 in range(s+1):
        H=max(0,a-g+1-2*j0)
        if H>2*z:continue
        best=G(s,j0)*SG(n-j0)
        for w in (range(H+1) if witness_sizes is None else sorted(set(witness_sizes(H)))):
            if not 0<=w<=H:continue
            ell=j0+w
            if ell>n:continue
            den=multiplicity(z,H,w)
            if not den:continue
            num=0
            for x in range(max(0,w-z),min(z,w)+1):
                y=w-x
                for j,alpha,beta,chi,cnt in pair_cells(a,s,rho,kappa,sigma,j0,x,y):
                    nn=n-ell;dd=d-2*ell+j;rr=r-j;gg=g+j
                    aa=a-j-alpha-beta-chi
                    if not (0<=rr<=min(dd,2*nn-dd) and (dd-rr)%2==0 and 0<=aa<=(dd+rr)//2):
                        # Impossible geometry for actual h; cannot occur in a realizable profile.
                        continue
                    num+=cnt*min(SG(nn),cap(nn,dd,rr,gg,aa))
            best=min(best,num//den)
        total+=best
    return min(SG(n),total)


def joint_range(n,d,r,g,a,s,cap=elementary_graph_bound,witness_sizes=None):
    """Uniform count when only (d,r,a,s) is known; maximize whole profiles."""
    if not (0<=r<=min(d,2*n-d) and (d-r)%2==0):return 0
    m=(d-r)//2;z=a-s
    if not (0<=s<=min(a,r) and 0<=z<=m):return 0
    return max((joint_fixed(n,d,r,g,a,s,rho,kappa,sigma,cap,witness_sizes)
                for rho in range(z+1)
                for kappa in range(max(0,2*z-rho-m),min(z-rho,r-s)+1)
                for sigma in range(z-rho-kappa+1)),default=0)


def one_sided_coarse(n,d,r,g,a,s,cap=elementary_graph_bound):
    """A49's one-sided incidence with the SAME supplied quotient cap."""
    h=max(0,(a-g+2)//2)
    best=SG(n)
    for q in range(1,h+1):
        num=0
        for j in range(max(0,q-a+s),min(q,s)+1):
            c=G(s,j)*G(a-s,q-j)*(1 << ((q-j)*(s-j)))
            nn=n-q;dd=d-2*q+j;rr=r-j
            val=max((cap(nn,dd,rr,g+j,aa) for aa in range(max(0,a-q),min(a-j,(dd+rr)//2)+1)),default=0)
            num+=c*val
        best=min(best,2*num//G(h,q))
    return best

if __name__=='__main__':
    # Exact comparisons for fixed profiles, not an all-rank certificate.
    for n,d,r,g,a,s in [(8,12,4,2,5,1),(12,18,6,2,8,2),(47,76,18,2,18,3),(47,85,9,2,17,3),(45,76,14,1,17,2)]:
        m=(d-r)//2;z=a-s
        old=one_sided_coarse(n,d,r,g,a,s)
        base=elementary_graph_bound(n,d,r,g,a)
        prof=(max(0,2*z-m),0,max(0,z-max(0,2*z-m)))
        val=joint_fixed(n,d,r,g,a,s,*prof,witness_sizes=lambda H:(0,H//2,H))
        print((n,d,r,g,a,s),prof,'base',base.bit_length(),'one-sided',old.bit_length(),'joint',val.bit_length(),flush=True)
