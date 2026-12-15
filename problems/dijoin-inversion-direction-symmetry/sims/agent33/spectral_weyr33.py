"""Invariant counts and correction bounds with a binary second-Weyr cap."""
from functools import lru_cache as cache
from spectral132 import parts,nilvec,hermmax,orth_order,sp_order,rankmap,lag
from spectral_inventory33 import other_table,invbound
from spectral_rankone33 import transition, restrict as old_restrict
from spectral_budget33 import correction as budget_correction
from spectral_incidence33 import pullback_upper_from_combined

@cache(None)
def nilmax2(q,b,a,x):
    if not 0<=a<=b or (a==0)!=(b==0):return 0
    if not a:return 1
    return max((sum(nilvec(q,(a,*t))) for t in parts(b-a,min(a,x))),default=0)

@cache(None)
def invbound2(n,a,k,p,x):
    if min(a,k,x)<0 or a+k>n:return 0
    if x>=min(a,n-a-k):return invbound(n,a,k,p,0,0)
    other=other_table(n,p,0);best=0
    for b0 in (range(a,n-k+1) if a else (0,)):
        B0=nilmax2(2,b0,a,x)
        if not B0:continue
        for b2 in (range(k+k%2,n-b0+1,2) if k else (0,)):
            B2=hermmax(2,b2,k)
            if B2:best=max(best,B0*B2*other[n-b0-b2][0])
    return best

@cache(None)
def transfer2(n,a,k,j,p,x):
    if min(a,k,x)<0 or a+k>n:return 0
    x=min(x,a,n-a-k)
    if not j:return invbound2(n,a,k,p,x)
    best=0;b=n-a-k
    for xx in range(x+1):
        for yy in range(min(k,b-xx)+1):
            for sigma in (-1,1):
                d=transition(n,a,k,xx,yy,sigma)
                if d is not None:
                    best=max(best,sum(m*transfer2(n,a1,k1,j-1,p+1,min(xx+1,a1,n-a1-k1)) for (a1,k1),m in d))
    return best

@cache(None)
def rowmax2(n,a,klo,khi,p,x):
    return max((invbound2(n,a,k,p,x) for k in range(klo,min(n-a,khi)+1)),default=0)

@cache(None)
def rectmax2(n,alo,ahi,klo,khi,p,x):
    return max((rowmax2(n,a,klo,khi,p,x) for a in range(alo,min(n-klo,ahi)+1)),default=0)

@cache(None)
def joint_num(n,a,k,j,p,x):
    # Common numerator for both correction types; only the second-column
    # and uniform higher-primary caps are used here, then minimize with
    # the stronger previous common primary-excess numerator.
    ans=0
    for u in range(min(a,j)+1):
        ru=rankmap(2,a,j,u)
        for v in range(u,min(a,j)+1):
            rv=rankmap(2,a,j,v);uv=ru*rv*(1 if u==v else 2)
            for w in range(min(k,j)+1):
                alo=a-u;ahi=min(n,a+j-u-v)
                klo=k-w;khi=k+j-2*w
                ans+=uv*rankmap(4,k,j,w)*rectmax2(n,alo,ahi,klo,khi,p+j,x+j)
    return ans<<(2*(n-a-k)*j)

@cache(None)
def correction2(n,a,k,j,p,x):
    if min(a,k,x)<0 or a+k>n:return 0
    x=min(x,a,n-a-k)
    if not j:return invbound2(n,a,k,p,x)
    U=pullback_upper_from_combined(j,budget_correction(n,a,k,j,p))
    den=1<<(n*j)
    U=min(U,joint_num(n,a,k,j,p,x)//den)
    nonalt=min(U//orth_order(j),transfer2(n,a,k,j,p,x)//(den*orth_order(j)))
    return nonalt+(U//sp_order(j) if j%2==0 else 0)

@cache(None)
def restrict2(n,a,k,cap,p,x):
    if min(a,k,x)<0 or a+k>n:return 0
    if cap>=n:return lag(n)
    if not cap:return invbound2(n,a,k,p,x)
    if x>=min(a,n-a-k):return old_restrict(n,a,k,cap,p)
    return min(lag(n),old_restrict(n,a,k,cap,p),restrict2(n,a,k,cap-1,p,x)+correction2(n,a,k,cap,p,x))

@cache(None)
def signed_bound2(n,d,g,lo,hi,kcap,xcap):
    """xcap bounds original pencil's second column before ambient extension."""
    c=2*n-d;cap=c+g-1
    if c<0 or cap<0 or lo>hi:return 0
    p=max(1,kcap)
    return max((restrict2(n,a,k,cap,p,xcap+c)
                for a in range(max(0,lo-c),min(n,max(1,hi))+1)
                for k in range(min(kcap,n-a)+1)),default=0)
