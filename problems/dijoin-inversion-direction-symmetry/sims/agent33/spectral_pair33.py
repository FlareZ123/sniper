"""Exact retained-kernel cross-rank distributions under rank corrections."""
from functools import lru_cache as cache
from math import prod
from joint_rho33 import G
from spectral132 import rankmap,hermmax,orth_order,sp_order,lag
from spectral_inventory33 import other_table,invbound
from spectral_profiles33 import profile_table,profile_masses
from spectral_weyr33 import nilmax2,invbound2
from spectral_rankone33 import correction as old_correction,restrict as old_restrict

@cache(None)
def sub_rank(a,r,d,t):
    if not (0<=r<=a and 0<=d<=a and max(0,d-(a-r))<=t<=min(d,r)):return 0
    return G(a-r,d-t)*G(r,t)*(1<<(t*(a-r-d+t)))

@cache(None)
def pairing_law(a,x,u,v):
    """#pairs of retained subspaces of codim u,v by cross rank r."""
    rho=a-x;d=a-u;e=a-v
    out=[]
    for r in range(min(rho,d,e)+1):
        c=sum(sub_rank(a,rho,d,alpha)*sub_rank(a,alpha,e,r)
              for alpha in range(max(0,d-x),min(d,rho)+1))
        if c:out.append((r,c))
    assert sum(c for r,c in out)==G(a,d)*G(a,e)
    return tuple(out)

@cache(None)
def inj(j,u):return prod((1<<j)-(1<<i) for i in range(u))

@cache(None)
def inv_pair(n,a,k,j,M,E,r,xcap):
    if min(a,k)<0 or a+k>n or r>a:return 0
    x=min(a-r,xcap,a,n-a-k)
    if x>=min(a,n-a-k):return invbound(n,a,k,j,M,E)
    other=other_table(n,j,M);best=0
    for b0 in (range(a,n-k+1) if a else (0,)):
        B0=nilmax2(2,b0,a,x)
        if not B0:continue
        for b2 in (range(k+k%2,n-b0+1,2) if k else (0,)):
            B2=hermmax(2,b2,k)
            if B2:
                row=other[n-b0-b2];best=max(best,B0*B2*row[min(E,len(row)-1)])
    return best

@cache(None)
def row_pair(n,a,klo,khi,j,M,E,r,xcap):
    return max((inv_pair(n,a,k,j,M,E,r,xcap) for k in range(klo,min(n-a,khi)+1)),default=0)

@cache(None)
def rect_pair(n,alo,ahi,klo,khi,j,M,E,r,xcap):
    return max((row_pair(n,a,klo,khi,j,M,E,r,xcap) for a in range(max(alo,r),min(n-klo,ahi)+1)),default=0)

@cache(None)
def common_num(n,a,k,j,p,x):
    """Common numerator for both correction types, with old x <= bound."""
    b=n-a-k;T=1<<(2*b*j);x=min(x,a,b)
    if p<=2:
        profiles=profile_table(n,j,p)[b]
        masses=[tuple(profile_masses(y,T)) for y in profiles]
    else:
        masses=[((p,n//2,T),)]
    grid={(M,E) for row in masses for M,E,c in row if c}
    vals={cell:0 for cell in grid}
    for u in range(min(a,j)+1):
        for v in range(u,min(a,j)+1):
            uv=inj(j,u)*inj(j,v)*(1 if u==v else 2)
            alo=a-u;ahi=min(n,a+j-u-v)
            for r,C in pairing_law(a,x,u,v):
                f=uv*C
                for w in range(min(k,j)+1):
                    c=f*rankmap(4,k,j,w);klo=k-w;khi=k+j-2*w
                    for M,E in grid:vals[M,E]+=c*rect_pair(n,alo,ahi,klo,khi,j,M,E,r,x+j)
    return max(sum(c*vals[M,E] for M,E,c in row if c) for row in masses)

@cache(None)
def correction(n,a,k,j,p,x=None):
    if min(a,k)<0 or a+k>n:return 0
    x=min(a,n-a-k) if x is None else min(x,a,n-a-k)
    if not j:return invbound2(n,a,k,p,x)
    den=1<<(n*j);U=common_num(n,a,k,j,p,x)//den
    # The old joint-character bound is already a valid sum of types.
    # Do NOT invert it as a common numerator: only minimize the total.
    val=U//orth_order(j)+(U//sp_order(j) if j%2==0 else 0)
    return min(val,old_correction(n,a,k,j,p))

@cache(None)
def restrict(n,a,k,cap,p,x=None):
    if min(a,k)<0 or a+k>n:return 0
    if cap>=n:return lag(n)
    if not cap:return correction(n,a,k,0,p,x)
    return min(lag(n),old_restrict(n,a,k,cap,p),restrict(n,a,k,cap-1,p,x)+correction(n,a,k,cap,p,x))

@cache(None)
def signed_bound(n,d,g,lo,hi,kcap=2,xcap=None):
    c=2*n-d;cap=c+g-1
    if c<0 or cap<0 or lo>hi:return 0
    p=max(1,kcap)
    return max((restrict(n,a,k,cap,p,None if xcap is None else xcap+c)
                for a in range(max(0,lo-c),min(n,max(1,hi))+1)
                for k in range(min(kcap,n-a)+1)),default=0)
