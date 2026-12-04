from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import lcm
import time

def clean(l):
    return tuple(i for i in l if i)

def hooks(l,i,j):
    a=l[i]-j-1
    leg=sum(row>j for row in l[i+1:])
    return 2*a+leg+1, 2*a+leg+2

@lru_cache(None)
def b(l):
    z=F(1)
    for i,r in enumerate(l):
        for j in range(r):
            x,y=hooks(l,i,j);z*=F(x,y)
    return z

def interlace(l):
    L=l+(0,)
    for m in product(*(range(L[i+1], L[i]+1) for i in range(len(l)))):
        yield clean(m)

@lru_cache(None)
def psi(l,m):
    # horizontal strip branching coefficient
    cols=set(j for i,r in enumerate(l) for j in range(m[i] if i<len(m) else 0,r))
    val=F(1)
    for i,r in enumerate(m):
        if r==l[i]:continue
        for j in range(r):
            if j in cols:continue
            p,q=hooks(m,i,j);r1,s=hooks(l,i,j)
            val*=F(p*s,q*r1)
    return val

# rescale all arguments to integer for exact arithmetic, homogeneity restores common power
T=F(11,5);a=F(999,1000);b0=F(1);c=F(2)
A=F(4,7);B=F(6,7)
z=(A*c+B*b0)/(A+B)
vs=[1/(T+a)]*2+[1/(T+b0)]*2+[1/(T+c)]*2
u=1/(T+z)
M=lcm(*(x.denominator for x in vs+[u]));V=tuple(int(x*M) for x in vs);U=int(u*M)

@lru_cache(None)
def jack(l,k):
    if not l:return F(1)
    if k==0 or len(l)>k:return F(0)
    if k==1:return F(V[0]**l[0]) if len(l)==1 else F(0)
    return sum((psi(l,m)*V[k-1]**(sum(l)-sum(m))*jack(m,k-1) for m in interlace(l) if len(m)<=k-1),F(0))

def vertical(l,m):
    d=len(l)
    rows={i for i in range(d) if l[i]!=(m[i] if i<len(m) else 0)}
    cols={l[i]-1 for i in rows}
    ans=F(1)
    for i,r in enumerate(m):
        if i in rows:continue
        for j in range(r):
            if j not in cols:continue
            x,y=hooks(l,i,j);p,q=hooks(m,i,j)
            ans*=F(x*q,y*p)
    return ans

if __name__=='__main__':
    start=time.monotonic()
    r=16;d=4;l=(r,)*d
    total=F(0)
    for k in range(d+1):
        mu=clean((r,)*(d-k)+(r-1,)*k)
        q=b(mu)*jack(mu,len(V))
        term=(-U)**k * vertical(l,mu)*q
        total+=term
        print('k',k,'term sign',term>0,'log10 magnitude digits',len(str(abs(term.numerator))),len(str(term.denominator)), 'time',time.monotonic()-start,flush=True)
    out=total/M**sum(l)
    print('coefficient',float(out),'sign',out<0,'cache',jack.cache_info(),psi.cache_info(),'time',time.monotonic()-start)
    assert out<0
    h=T+a
    f0=a/h*(A/(T+b0)+B/(T+c))
    scaled=out*(f0*h*(T+b0)/a)**d*h**sum(l)
    print('author scaling',float(scaled))
    assert -F(2,10**6)<scaled<-F(1,10**6)
    print('rectangular coefficient scans:')
    for r in range(1,17):
        l=(r,)*d
        coeff=sum((-U)**k * vertical(l,mu)*b(mu)*jack(mu,len(V)) for k in range(d+1) for mu in [clean((r,)*(d-k)+(r-1,)*k)])
        val=coeff/M**sum(l)*(f0*h*(T+b0)/a)**d*h**sum(l)
        print(r, 'negative' if val<0 else 'nonnegative',float(val))
