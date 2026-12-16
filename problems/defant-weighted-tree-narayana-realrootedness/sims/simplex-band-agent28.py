from fractions import Fraction as F
from math import comb
from functools import lru_cache
from itertools import product
import random

def trim(a):
    a=list(a)
    while a and not a[-1]:a.pop()
    return a
def add(a,b):
    c=list(a)+[F(0)]*max(0,len(b)-len(a))
    for i,x in enumerate(b):c[i]+=x
    return trim(c)
def scale(a,s):return trim([x*s for x in a])
def mul(a,b):
    if not a or not b:return []
    c=[F(0)]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
def lin(a,b):return [F(b),F(a)]
def norm(a):
    a=trim(a)
    return scale(a,1/a[-1])
@lru_cache(None)
def p(n,r=1):
    if n==0:return [F(1)]
    if n==1:return [F(0),F(1)]
    return scale(add(scale(mul([0,1],p(n-1,r)),2*n+2*r-1),scale(p(n-2,r),-(n-1))),F(1,n+2*r))
def beta(n,r):
    if n<=0:return F(0)
    return F(n*(n+2*r),(2*n+2*r+1)*(2*n+2*r-1))
def delta(n,r):
    if n<2:return F(0)
    return F(n*(n-1),(2*n+2*r-1)*(2*n+2*r-3))
@lru_cache(None)
def A(r,n):
    a=F(comb(n+r-1,r-1))
    for i in range(n):a*=F(2*i+2*r+1,2*(i+2*r+1))
    return a
def dictadd(a,b,s=1):
    c=dict(a)
    for i,x in b.items():c[i]=c.get(i,F(0))+s*x
    return {i:x for i,x in c.items() if x}
def wmul(a,r):
    c={}
    for n,x in a.items():
        c[n+1]=c.get(n+1,F(0))+x/2
        if n>0:c[n-1]=c.get(n-1,F(0))+2*beta(n,r)*x
    return {i:x for i,x in c.items() if x}
def polymul(a,q,r):
    c={};v=a
    for x in q:
        if x:c=dictadd(c,v,x)
        v=wmul(v,r)
    return c
def band(r,D,d):
    c={D:F(1)}
    for choice in product(*[[-1]+list(range(x)) for x in d]):
        S=[n for n in choice if n>=0];k=len(S)
        if not k:continue
        q=r-k;K=sum(S)
        if q==0:
            assert D>K
            continue
        if D<K:continue
        x={D-K:F(1)}
        for t in range(q+1,r+1):
            y={}
            for n,f in x.items():
                y[n]=y.get(n,F(0))+f
                if n>=2:y[n-2]=y.get(n-2,F(0))-4*delta(n,t)*f
            x=y
        for n in S:x=polymul(x,p(n),r)
        c=dictadd(c,x,(-1)**k*A(q,D-K)/A(r,D))
    assert all((D-i)%2==0 and 0<=i<=D for i in c)
    s=sum(d)
    assert all(D-2*s<=i<=D for i in c)
    return [c.get(D-2*j,F(0)) for j in range(s+1)]
def B(n):
    c=[F(1)]
    for k in range(n):c.append(c[-1]*F(2*k+1,2*k+2)*F(2*(n-k),2*(n-k)+1))
    return scale(c,1/sum(c))
def limit(d):
    r=len(d);z=[]
    for i in range(r):
        a=[F(1)]
        for j,x in enumerate(d):
            if i!=j:a=mul(a,B(x))
        z=add(z,scale(a,F(1,r)))
    return z+[F(0)]*(sum(d)+1-len(z))
def alpha(i,r,eps):
    n=2*i+eps
    return beta(n+1,r)+beta(n,r)
def beta2(i,r,eps):
    n=2*i+eps
    return beta(n,r)*beta(n-1,r)
def tail(r,D,bs):
    s=len(bs)-1;n=D//2;k=n-s;eps=D%2
    assert k>=1
    U=[[F(1)]];V=[[]]
    U.append(lin(4,-4*alpha(k,r,eps)));V.append([F(1)])
    for l in range(1,s):
        L=lin(4,-4*alpha(k+l,r,eps));c=16*beta2(k+l,r,eps)
        U.append(add(mul(L,U[-1]),scale(U[-2],-c)))
        V.append(add(mul(L,V[-1]),scale(V[-2],-c)))
    u=[];v=[]
    for j,b in enumerate(bs):
        u=add(u,scale(U[s-j],b));v=add(v,scale(V[s-j],b))
    return u,v
def interlace(u,v):
    u=norm(u);v=norm(v);count=0
    while len(v)>1:
        r=u[:]
        while len(r)>=len(v):
            k=len(r)-len(v);f=r[-1]/v[-1]
            for i,x in enumerate(v):r[i+k]-=f*x
            r=trim(r)
        if len(r)!=len(v)-1 or r[-1]>=0:return False,count
        u,v=v,norm(r);count+=1
    return True,count
def literal(r,D,d):
    if r==0:return [F(1)] if D==0 else []
    c=[]
    for k in range(d[0],D-sum(d[1:])+1):c=add(c,mul(p(k),literal(r-1,D-k,d[1:])))
    return c
def reconstruct(r,D,bs):
    c=[]
    for j,b in enumerate(bs):
        n=D-2*j
        if n<0 or not b:continue
        q=p(n,r);c=add(c,scale(q,b*2**n/q[-1]))
    return scale(c,A(r,D))
if __name__=='__main__':
    rng=random.Random(28);count=0;worst=F(0)
    for r in range(2,5):
        for _ in range(12):
            d=tuple(rng.randrange(4) for _ in range(r));s=sum(d)
            if s==0:continue
            D=2*s+2+rng.randrange(6)
            bs=band(r,D,d);assert reconstruct(r,D,bs)==literal(r,D,d),(r,D,d)
            D2=1000+2*s;bs2=band(r,D2,d);lim=limit(d)
            e=sum(abs(x-y) for x,y in zip(bs2,lim));worst=max(worst,e)
            assert e<F(1,10),(r,d,e)
            u,v=tail(r,D2,bs2);ok,k=interlace(u,v);assert ok,(r,d,k)
            count+=1
    print('PASS',count,'literal band reconstructions, exact limiting approximants and strict Jacobi tail interlacings; maximum L1 error',float(worst))
