#!/usr/bin/env python3
"""A132 exact quadratic-primary rank restriction bounds, Python stdlib only."""
from functools import lru_cache as cache
from math import prod

@cache(None)
def gaussian(q,n,k):
    if k<0 or k>n or n<0:return 0
    k=min(k,n-k)
    return prod(q**(n-i)-1 for i in range(k))//prod(q**(k-i)-1 for i in range(k))

@cache(None)
def hermiso(q,h,k):
    if not 0<=k<=h//2:return 0
    if k==0:return 1
    lines=(q**h-(-1)**h)*(q**(h-1)-(-1)**(h-1))//(q*q-1)
    num=lines*hermiso(q,h-2,k-1)
    den=gaussian(q*q,k,1)
    assert num%den==0
    return num//den

@cache(None)
def herm_bound(q,cols):
    b=sum(cols)
    if b%2:return 0
    if len(cols)<=1:return hermiso(q,b,b//2)
    h=cols[-1]
    return min(hermiso(q,b,b//2),
               sum(hermiso(q,h,h-j)*herm_bound(q,tuple(c for c in (*cols[:-2],cols[-2]+h-2*j) if c))
                   for j in range((h+1)//2,h+1)))

def parts(n,kmax):
    if n==0:
        yield ()
    else:
        for i in range(min(n,kmax),0,-1):
            for p in parts(n-i,i):
                yield (i,*p)

def fixed_parts(n,a):
    if a==0:
        if n==0:yield ()
        return
    if n<a:return
    for p in parts(n-a,a):yield (a,*p)

@cache(None)
def nilvec(q,cols):
    if not cols:return (1,)
    h=cols[0];tail=nilvec(q,cols[1:])
    return tuple(sum(v*gaussian(q,h-j,i-j)*q**(j*(h-i))
                     for j,v in enumerate(tail[:i+1]))
                 for i in range(h+1))

@cache(None)
def nilmax(q,b,a):
    if not 0<=a<=b or (a==0)!=(b==0):return 0
    return max(sum(nilvec(q,p)) for p in fixed_parts(b,a))

@cache(None)
def hermmax(q,b,k):
    if b%2 or not 0<=k<=b or (k==0)!=(b==0):return 0
    return max(herm_bound(q,p) for p in fixed_parts(b,k))

@cache(None)
def allsub(q,n):return sum(gaussian(q,n,i) for i in range(n+1))

@cache(None)
def other_block(b):
    ans=0
    for e in range(3,b+1):
        if b%e:continue
        ans=max(ans,allsub(2**e,b//e))
        if e%2==0:
            ans=max(ans,hermiso(2**(e//2),2*b//e,b//e))
    return ans

@cache(None)
def other_bound(b):
    if b==0:return 1
    return max((other_block(j)*other_bound(b-j) for j in range(3,b+1)),default=0)

@cache(None)
def invbound(n,a,k):
    if min(a,k)<0 or a+k>n:return 0
    best=0
    for b0 in (range(a,n-k+1) if a else (0,)):
        B0=nilmax(2,b0,a)
        if not B0:continue
        for b2 in (range(k+(k%2),n-b0+1,2) if k else (0,)):
            b=n-b0-b2
            B2=hermmax(2,b2,k)
            if B2:
                best=max(best,B0*B2*other_bound(b))
    return best

@cache(None)
def generic_other(b):
    if b==0:return 1
    return max(other_bound(b),max((hermiso(2,j,j//2)*other_bound(b-j) for j in range(2,b+1,2)),default=0))

@cache(None)
def inv_old(n,a):
    return max((nilmax(2,b,a)*generic_other(n-b) for b in (range(a,n+1) if a else (0,))),default=0)

@cache(None)
def rowmax(n,a,klo,khi):
    return max((invbound(n,a,k) for k in range(klo,min(n-a,khi)+1)),default=0)

@cache(None)
def rectmax(n,alo,ahi,klo,khi):
    return max((rowmax(n,a,klo,khi) for a in range(alo,min(n-klo,ahi)+1)),default=0)

@cache(None)
def rankmap(q,a,j,u):
    if not 0<=u<=min(a,j):return 0
    return gaussian(q,a,u)*prod(q**j-q**i for i in range(u))

@cache(None)
def sp_order(j):
    assert j%2==0
    s=j//2
    return 2**(s*s)*prod(2**(2*i)-1 for i in range(1,s+1))

@cache(None)
def orth_order(j):
    if j%2:return sp_order(j-1)
    if not j:return 1
    return 2**(j-1)*sp_order(j-2)

@cache(None)
def lag(n):return prod(2**i+1 for i in range(1,n+1))

@cache(None)
def correction_new(n,a,k,j):
    if j==0:return invbound(n,a,k)
    if a+k>n:return 0
    ans=0
    for u in range(min(a,j)+1):
        ru=rankmap(2,a,j,u)
        for v in range(u,min(a,j)+1):
            rv=rankmap(2,a,j,v)
            uv=ru*rv*(1 if u==v else 2)
            for w in range(min(k,j)+1):
                alo=a-u;ahi=min(n,a+j-u-v)
                klo=k-w;khi=k+j-2*w
                ans+=uv*rankmap(4,k,j,w)*rectmax(n,alo,ahi,klo,khi)
    numerator=ans << (2*(n-a-k)*j)
    den=1<<(n*j)
    total=numerator//(den*orth_order(j))
    if j%2==0:total+=numerator//(den*sp_order(j))
    return total

@cache(None)
def restrict_new(n,a,k,cap):
    if a+k>n:return 0
    if cap==0:return invbound(n,a,k)
    if cap>=n:return lag(n)
    return min(lag(n),restrict_new(n,a,k,cap-1)+correction_new(n,a,k,cap))

@cache(None)
def corr_old(n,a,j):
    if not j:return inv_old(n,a)
    ans=0
    for u in range(min(a,j)+1):
        for v in range(u,min(a,j)+1):
            ans+=(1 if u==v else 2)*rankmap(2,a,j,u)*rankmap(2,a,j,v)*max(inv_old(n,b) for b in range(a-u,min(n,a+j-u-v)+1))
    num=ans<<(2*(n-a)*j);den=1<<(n*j)
    return num//(den*orth_order(j))+(num//(den*sp_order(j)) if j%2==0 else 0)

@cache(None)
def restrict_old(n,a,cap):
    if cap==0:return inv_old(n,a)
    if cap>=n:return lag(n)
    return min(lag(n),restrict_old(n,a,cap-1)+corr_old(n,a,cap))

@cache(None)
def signed_bound(n,d,g,lo,hi,kcap=3):
    """All-Lagrangian upper bound for fixed signed-order perturbation."""
    c=2*n-d;cap=c+g-1
    if c<0 or cap<0 or lo>hi:return 0
    return max((restrict_new(n,a,k,cap)
                for a in range(max(0,lo-c),min(n,max(1,hi))+1)
                for k in range(min(kcap,n-a)+1)),default=0)

if __name__=="__main__":
    for n,d,g,a in [(45,77,2,18),(45,78,2,19),(45,81,2,17),
                    (45,84,2,14),(45,88,2,15),(45,90,2,12),
                    (45,77,2,30),(45,80,2,10),(45,82,2,20)]:
        cap=2*n-d+g-1
        old=restrict_old(n,a,cap)
        new=signed_bound(n,d,g,a,a)
        print(n,d,g,a,cap,old.bit_length(),new.bit_length(),flush=True)
