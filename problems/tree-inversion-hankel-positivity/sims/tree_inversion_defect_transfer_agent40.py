"""Exact low-edge coefficients using factorial Schur transition ratios."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import prod, factorial

@lru_cache(None)
def partitions(n, top=None):
    if n==0:return ((),)
    if top is None:top=n
    return tuple((d,)+p for d in range(1,min(top,n)+1) for p in partitions(n-d,d))

@lru_cache(None)
def subparts(mu):
    def go(i,top):
        if i==len(mu):yield ();return
        for d in range(min(mu[i],top)+1):
            if not d:yield ();continue
            for tail in go(i+1,d):yield (d,)+tail
    return tuple(go(0,mu[0] if mu else 0))

def cells(p):return ((i,j) for i,d in enumerate(p,1) for j in range(1,d+1))
def hooks(p):
    for i,j in cells(p):yield i,j,p[i-1]-j+sum(d>=j for d in p[i:])+1

def inside(p,q):return len(p)<=len(q) and all(x<=y for x,y in zip(p,q))
def horizontal(alpha,beta):
    if not inside(alpha,beta):return False
    return all((alpha[i] if i<len(alpha) else 0)>=beta[i+1] for i in range(len(beta)-1))

def strip_weight(alpha,beta,u):
    return prod(u-j+i for i,d in enumerate(beta,1) for j in range((alpha[i-1] if i<=len(alpha) else 0)+1,d+1))

@lru_cache(None)
def transitions(mu):
    ps=subparts(mu)
    return tuple((al,be) for be in ps for al in ps if horizontal(al,be))

@lru_cache(None)
def ratio(a,m,lam,mu):
    """det(1/(a+lam_i-mu_j-i+j)!)/det(1/(a-i+j)!), i,j<=m."""
    if len(lam)>m or len(mu)>m:return F(0)
    if any(d>a+(lam[i] if i<len(lam) else 0) for i,d in enumerate(mu)):return F(0)
    if not lam and not mu:return F(1)
    row=prod((F(m+j-i,h*(a+m+j-i)) for i,j,h in hooks(lam)),start=F(1))
    if not mu:return row
    N=m-len(lam)
    dp={p:prod((F((N+j-i)*(a-j+i),h) for i,j,h in hooks(p)),start=F(1)) for p in subparts(mu) if len(p)<=N}
    for d in reversed(lam):
        nxt={}
        for al,be in transitions(mu):
            if al not in dp:continue
            w=strip_weight(al,be,a+d)
            if w:nxt[be]=nxt.get(be,F(0))+dp[al]*w
        dp=nxt
    result=row*dp.get(mu,F(0))
    assert result>=0,(a,m,lam,mu,result)
    return result

def low_coeffs(I,J,K):
    assert len(I)==len(J)>0 and all(x<y for x,y in zip(I,I[1:])) and all(x<y for x,y in zip(J,J[1:]))
    parts=[(p,n) for n in range(K+1) for p in partitions(n)]
    start,end=-I[-1],J[-1]
    dp={((),0):F(1)}
    for t in range(start,end):
        left=sum(-i<=t<=j for i,j in zip(I,J));right=sum(-i<=t+1<=j for i,j in zip(I,J))
        m=sum(-i<=t and t+1<=j for i,j in zip(I,J));a=1+left-right
        assert m>=1 and 0<=a<=2
        free=sum(-i<t+1<j for i,j in zip(I,J))
        target=[(p,n) for p,n in parts if len(p)<=free]
        nxt={}
        for (lam,k),value in dp.items():
            for mu,n in target:
                if k+n>K:break
                c=ratio(a,m,lam,mu)
                if c:
                    key=(mu,k+n);nxt[key]=nxt.get(key,F(0))+value*c
        dp=nxt
    return [dp.get(((),k),F(0)) for k in range(K+1)]

def direct_ratio(a,m,lam,mu):
    """Independent small determinant via fraction elimination."""
    def f(n):return F(1,factorial(n)) if n>=0 else F(0)
    mat=[[f(a+(lam[i] if i<len(lam) else 0)-(mu[j] if j<len(mu) else 0)-i+j) for j in range(m)] for i in range(m)]
    d=F(1)
    for i in range(m):
        p=next((j for j in range(i,m) if mat[j][i]),None)
        if p is None:return F(0)
        if p!=i:mat[p],mat[i]=mat[i],mat[p];d=-d
        x=mat[i][i];d*=x
        for j in range(i+1,m):
            z=mat[j][i]/x
            for k in range(i+1,m):mat[j][k]-=z*mat[i][k]
    return d*prod(factorial(a+i) for i in range(m))/prod(factorial(i) for i in range(m))

if __name__=='__main__':
    import sys,random,time
    if len(sys.argv)>1:
        r,K,shift=map(int,sys.argv[1:]);I=J=tuple(range(shift,shift+r));t=time.monotonic();c=low_coeffs(I,J,K)
        print('r=',r,'K=',K,'shift=',shift,'LC=',all(c[k]**2>=c[k-1]*c[k+1] for k in range(1,K)),'seconds=',time.monotonic()-t,flush=True)
        print('relative coefficients:',[float(x/c[1]**k*factorial(k)) for k,x in enumerate(c)] if c[1] else c)
    else:
        ps=[p for n in range(5) for p in partitions(n)];count=0
        for a,m,lam,mu in product(range(3),range(1,7),ps,ps):
            if max(len(lam),len(mu))>m:continue
            x,y=ratio(a,m,lam,mu),direct_ratio(a,m,lam,mu);assert x==y,(a,m,lam,mu,x,y);count+=1
        print('transition ratios checked:',count,flush=True)
        from tree_inversion_support_agent40 import normalized,det,prediction
        rng=random.Random(4012);an=[normalized(n) for n in range(12)];count=0
        for _ in range(40):
            r=rng.randint(1,4);I=tuple(sorted(rng.sample(range(6),r)));J=tuple(sorted(rng.sample(range(6),r)));L,U,cL,cU=prediction(I,J)
            D=det(I,J,an);K=5;c=low_coeffs(I,J,K);expect=[D[L+k]/cL if L+k<=U else F(0) for k in range(K+1)];assert c==expect,(I,J,c,expect);count+=1
        print('full determinant comparisons:',count,flush=True)
