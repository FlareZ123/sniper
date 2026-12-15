#!/usr/bin/env python3
"""Sharp cap for (a+b-1,b,2)/(b-1), a>=2,b>=3."""
from math import comb, factorial, prod
from functools import lru_cache
from collections import Counter
import sys

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):z[i+j]+=x*y
    return z

def linprod(vals):
    p=[1]
    for v in vals:p=mul(p,[v,1])
    return p

def ev(p,c):
    a=0
    for v in reversed(p):a=a*c+v
    return a

def shiftprod(vals,K):
    p=[1]
    for v in vals:p=mul(p,[v,K-v])
    return p

def params(a,b):
    R=max(a,b);S=min(a,b);K=R if a==b and b%2 else R-1
    return R,S,K,a+b+2,S+1,comb(a+b+1,a)

def coeff(a,b):
    R,S,K,N,d,B=params(a,b)
    main=mul(linprod(range(S)),[2,b-1]);bad=mul(linprod(range(R,R+S-1)),[4,N-7,-(N-3)])
    # (1-t)*(4+(n-1)t) = 4+(n-5)t-(n-1)t²; n=N-2
    assert len(main)==len(bad)==d+1
    q=[N*(B*x+y) for x,y in zip(main,bad)]
    assert all(v%2==0 for v in q)
    return [v//2 for v in q]

def endpoints(a,b):
    R,S,K,N,d,B=params(a,b)
    main=mul(shiftprod(range(S),K),[2,K*(b-1)-2]);bad=mul(shiftprod(range(R,R+S-1),K),mul([1,-K-1],[4,K*(N-3)-4]))
    q=[N*(B*x+y) for x,y in zip(main,bad)]
    assert len(q)==d+1 and all(v%2==0 for v in q)
    return [v//2 for v in q]

def budget(a,b):
    R,S,K,N,d,B=params(a,b)
    if K<11:return None
    den=K**d;V0=factorial(S-1);U0=prod(range(R,R+S-1));
    A=2*N*U0
    # 2 Q1 integer, use U derivative without fractions
    twiceQ1=N*(2*B*V0+(N-7)*U0+4*sum(U0//i for i in range(R,R+S-1)))
    assert twiceQ1%2==0
    Q1=twiceQ1//2
    f1=K*Q1-d*A
    v0=K*(b-1)-2
    # for j>=2 except special top coordinate, guaranteed f_j >= high/(16 K^d)
    high=N*B*K*v0*V0
    if a==b and not b%2:
        Z=N*(K+1)*(K*(N-3)-4)*factorial(S-1)//2
        # both endpoint mixed-word congruence feasibility and remaining carry budget
        z=(K-1)**((d+1)//2+1)
        if min(A,Z)>=z and f1>=S*(K+1)*den and high>=16*S*(K+1)*den:return 'two-sided-bound'
    else:
        if f1>=d*(K-1)*den and high>=16*d*(K-1)*den:return 'direct-bound'
        if Q1>=d*A and high>=16*(d+(d-1)*(K-1))*den:return 'constant-bound'
    return None

def check_words(q,K,W):
    d=len(q)-1;z=[0]*(d+1)
    for sh,m in W.items():
        assert len(sh)==d and 0<=min(sh,default=0)<=max(sh,default=0)<=K and m>=0
        for i,v in enumerate(linprod(sh)):z[i]+=m*v
    assert z==q

def carry(q,K):
    d=len(q)-1
    # signed integral basis t^i(t+1)^(d-i), then K(t+1)=(K-1)t+(t+K).
    v=q[:];level=[0]*(d+1)
    for i in range(d+1):
        a=v[i];level[i]=a
        for j in range(i,d+1):v[j]-=a*comb(d-i,j-i)
    assert not any(v)
    # state keys (t count, (t+K) count); interior factor count inferred.
    work={(i,0):m for i,m in enumerate(level) if m};W=Counter()
    for b in range(d,0,-1):
        for i in range(d-b+1):
            j=d-b-i;z=work.pop((i,j),0)
            if not z:continue
            v,r=divmod(z,K)
            if r:W[(0,)*i+(1,)*b+(K,)*j]+=r
            if v:
                work[i+1,j]=work.get((i+1,j),0)+(K-1)*v
                work[i,j+1]=work.get((i,j+1),0)+v
    for (i,j),m in work.items():
        assert i+j==d
        if m<0:return None
        if m:W[(0,)*i+(K,)*j]+=m
    return W

def radix(a,n,K):
    if n==0:return [((),a)] if a else []
    q,a=divmod(a,K**n);out=[]
    if q:out.append(((K,)*n,q))
    for i in range(n):
        a,g=divmod(a,K)
        if g:out.append(((1,)*(n-i-1)+(g,)+(K,)*i,1))
    assert a==0
    return out

def subtract(q,terms):
    q=q[:]
    for sh,m in terms:
        for i,v in enumerate(linprod(sh)):q[i]-=m*v
    return q

def divlin(q,k):
    z=[0]*(len(q)-1);z[-1]=q[-1]
    for i in range(len(z)-2,-1,-1):z[i]=q[i+1]-k*z[i+1]
    assert q[0]==k*z[0]
    return z

def constant(q,K):
    d=len(q)-1
    terms=radix(q[0],d,K);r=subtract(q,terms)
    assert r[0]==0
    if r[1]<0:return None
    W=carry(r[1:],K)
    if W is None:return None
    ans=Counter({sh:m for sh,m in terms})
    for sh,m in W.items():ans[(0,)+sh]+=m
    return ans

def both(q,K):
    d=len(q)-1
    A=q[0];B=(-1)**d*ev(q,-K)
    if min(A,B)<0:return None
    terms=[]
    # try mixed unit residues, then small arbitrary internal shifts if necessary
    for j in sorted(range(d+1),key=lambda j:abs(2*j-d)):
        sh=(1,)*(d-j)+(K-1,)*j;x=prod(sh);y=prod(K-i for i in sh);m=(A*pow(x,-1,K))%K
        if m*x<=A and m*y<=B:
            if m:terms.append((sh,m));A-=m*x;B-=m*y
            break
    else:return None
    assert A%K==B%K==0
    terms+= [(sh+(K,),m) for sh,m in radix(A//K,d-1,K)]
    terms+= [(tuple(K-i for i in sh)+(0,),m) for sh,m in radix(B//K,d-1,K)]
    r=subtract(q,terms);assert r[0]==0 and ev(r,-K)==0
    W=carry(divlin(r[1:],K),K)
    if W is None:return None
    ans=Counter()
    for sh,m in terms:ans[tuple(sorted(sh))]+=m
    for sh,m in W.items():ans[tuple(sorted((0,K)+sh))]+=m
    return ans

def greedy(q,K):
    d=len(q)-1;z=q[:];W=Counter()
    for j in range(d):
        if z[j]<0:return None
        terms=[((0,)*j+sh,m) for sh,m in radix(z[j],d-j,K)]
        z=subtract(z,terms)
        for sh,m in terms:W[tuple(sorted(sh))]+=m
    if z[-1]<0:return None
    if z[-1]:W[(0,)*d]+=z[-1]
    return W

def exact(a,b):
    R,S,K,N,d,B=params(a,b);q=coeff(a,b);e=endpoints(a,b)
    if min(e)<0:return 'negative-endpoint',None
    for name,F in [('greedy',greedy),('carry',carry),('constant',constant),('both',both)]:
        W=F(q,K)
        if W is not None:
            check_words(q,K,W);return name,W
    # factor further allowed roots
    z=q[:];f=[]
    for i in range(K+1):
        while len(z)>1 and ev(z,-i)==0:z=divlin(z,i);f.append(i)
    if f:
        for name,F in [('factored-greedy',greedy),('factored-carry',carry),('factored-both',both)]:
            W=F(z,K)
            if W is not None:
                W={tuple(sorted(tuple(f)+sh)):m for sh,m in W.items()};check_words(q,K,W);return name,W
    return 'failed',None

def scan(Smax=135):
    counts=Counter();fail=[];need=[]
    for S in range(2,Smax+1):
        for R in range(S,16*S):
            for a,b in ([(R,S),(S,R)] if R>S else [(R,S)]):
                if b<3:continue
                x=budget(a,b)
                if x:counts[x]+=1
                else:need.append((a,b))
    print('scalar',counts,'remaining',len(need),'maxS',max((min(a,b) for a,b in need),default=0),flush=True)
    for a,b in need:
        name,W=exact(a,b);counts[name]+=1
        if W is None:fail.append((a,b,name))
    print('all',counts,'failures',fail,flush=True)
if __name__=='__main__':scan(int(sys.argv[1]) if len(sys.argv)>1 else 135)
