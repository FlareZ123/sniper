#!/usr/bin/env python3
"""Exact diagnostics for the monotone-flag/cofactor/long-row proof (stdlib only).
This is a finite diagnostic, not an exhaustive proof of the theorem.
"""
from fractions import Fraction as F
from math import comb, factorial
from itertools import product, permutations
from functools import lru_cache
import random

def add(a,b):
    return [x+y for x,y in zip(a+[0]*max(0,len(b)-len(a)),b+[0]*max(0,len(a)-len(b)))]
def scale(a,c): return [c*x for x in a]
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c
def pmul(xs):
    ans=[1]
    for x in xs: ans=mul(ans,x)
    return ans
def ev(a,t):
    v=0
    for x in reversed(a):v=v*t+x
    return v
def pad(a,n):
    assert not any(a[n:])
    return a[:n]+[0]*max(0,n-len(a))
def interp(vals):
    # Newton forward differences, exact.
    p=[0]; base=[1]; vals=list(map(F,vals))
    for j in range(len(vals)):
        p=add(p,scale(base,vals[0]))
        if len(vals)==1:break
        vals=[b-a for a,b in zip(vals,vals[1:])]
        base=scale(mul(base,[-j,1]),F(1,j+1))
    return p
def gbin(n,k):
    if k<0:return 0
    if n>=0:return comb(n,k) if n>=k else 0
    return (-1)**k*comb(k-n-1,k)
def det(M):
    n=len(M)
    if n==0:return 1
    # Fraction-free Bareiss with row pivoting.
    M=[list(r) for r in M]; sign=1; last=1
    for i in range(n-1):
        p=next((j for j in range(i,n) if M[j][i]),None)
        if p is None:return 0
        if p!=i:M[i],M[p]=M[p],M[i];sign=-sign
        cur=M[i][i]
        for j in range(i+1,n):
            for k in range(i+1,n):
                num=M[j][k]*cur-M[j][i]*M[i][k]
                assert num%last==0
                M[j][k]=num//last
            M[j][i]=0
        last=cur
    return sign*M[-1][-1]
def mat(lam,mu,t,flags=None):
    if flags is None:flags=[0]*len(lam)
    return [[gbin(t+l-m-1+flags[i],l-m+j-i) for j,m in enumerate(mu)] for i,l in enumerate(lam)]
def direct(lam,mu,t,flags):
    # Literal weak map enumeration by successive rows, retaining one row.
    # Row cap t+flags[i], and columns weakly increase.
    from itertools import combinations_with_replacement
    states={():1}
    for i,(l,m) in enumerate(zip(lam,mu)):
        nxt={}
        for cur in combinations_with_replacement(range(1,t+flags[i]+1),l-m):
            tot=0
            for prev,v in states.items():
                if i==0 or all(prev[c-mu[i-1]-1]<=cur[c-m-1]
                               for c in range(max(mu[i-1],m)+1,min(lam[i-1],l)+1)):
                    tot+=v
            if tot:nxt[cur]=tot
        states=nxt
    return sum(states.values())
def ideals(lam,mu,start=0):
    for nu in product(*(range(m,l+1) if i>=start else [l]
                        for i,(l,m) in enumerate(zip(lam,mu)))):
        if all(a>=b for a,b in zip(nu,nu[1:])):yield nu
@lru_cache(None)
def omega(lam,mu):
    d=sum(l-m for l,m in zip(lam,mu))
    return interp([det(mat(lam,mu,t)) for t in range(d+1)])
def shape(lengths,overlaps):
    mu=[0]*len(lengths)
    for i in range(len(lengths)-2,-1,-1):mu[i]=mu[i+1]+lengths[i+1]-overlaps[i]
    return tuple(m+l for m,l in zip(mu,lengths)),tuple(mu)
def suffix(lam,mu,next_outer,a):
    p=len(lam)
    if a==0:return list(omega(lam,mu)),[lam]
    i=p-a
    ext=lam+(next_outer,)
    la=lam[:i]+tuple(ext[j+1]-1 for j in range(i,p))
    assert all(l>=m for l,m in zip(la,mu))
    ns=list(ideals(la,mu,i))
    out=[0]
    for nu in ns:out=add(out,omega(nu,mu))
    assert all(x>=0 for x in out)
    assert ev(out,1)==len(ns)
    return out,ns
def reflected(lam,mu,prev_inner):
    C=max(lam+(prev_inner,))+1
    return tuple(C-m for m in reversed(mu)),tuple(C-l for l in reversed(lam)),C-prev_inner
def cofs(lam,mu,p):
    q=len(lam)-p-1
    U=lam[:p];Um=mu[:p]; V=lam[p+1:];Vm=mu[p+1:]
    rv,rvm,nxt=reflected(V,Vm,mu[p])
    uu=[suffix(U,Um,lam[p],a) for a in range(p+1)]
    vv=[suffix(rv,rvm,nxt,b) for b in range(q+1)]
    return uu,vv
def quotient(lam,mu,p,L,uv=None):
    q=len(lam)-p-1;k=sum(l-m for l,m in zip(lam,mu))-L
    if uv is None:uv=cofs(lam,mu,p)
    uu,vv=uv
    Q=[0];B=[0]
    for a,(u,_) in enumerate(uu):
        for b,(v,_) in enumerate(vv):
            s=lam[p-a]-mu[p+b]-L;m=a+b
            assert 0<=s and s+m<=k
            g=scale(pmul([[L+l,1] for l in range(s)] +
                         [[l,-1] for l in range(1,m+1)]),
                    prod_int(L+l for l in range(s+m+1,k+1)))
            w=mul(u,v)
            Q=add(Q,mul(g,w));B=add(B,scale(w,g[0]))
    return pad(Q,k+1),pad(B,k+1)
def prod_int(xs):
    z=1
    for x in xs:z*=x
    return z
def endpoints(Q,A):
    k=len(Q)-1
    return [sum(F((-1)**(j-i)*comb(k-i,j-i))*Q[i]*A**i
                for i in range(j+1))/A**k for j in range(k+1)]
def word(a,b,c,A):
    return pmul([[0,1]]*a+[[1,1]]*b+[[A,1]]*c)
def carry(P,A):
    # Signed triangular basis, then integral carries.
    d=len(P)-1
    P=list(P); coeff={}
    for a in range(d+1):
        z=P[a]
        assert int(z)==z
        z=int(z);coeff[a,d-a]=z
        P=add(P,scale(word(a,d-a,0,A),-z))
    assert not any(P)
    for b in range(d,0,-1):
        for a in range(d-b+1):
            q,r=divmod(coeff.get((a,b),0),A)
            coeff[a,b]=r
            coeff[a+1,b-1]=coeff.get((a+1,b-1),0)+(A-1)*q
            coeff[a,b-1]=coeff.get((a,b-1),0)+q
    assert min(coeff.values())>=0
    return [(v,a,b,d-a-b) for (a,b),v in coeff.items() if v]
def monoid(Q,A):
    # Handle the low endpoint exactly using base-A digits, then carry.
    k=len(Q)-1; assert all(x==int(x) for x in Q)
    n=int(Q[0]);assert n>=0
    W=[];R=list(Q)
    for i in range(k):
        n,d=divmod(n,A)
        if d:W.append((d,0,k-i,i))
    if n:W.append((n,0,0,k))
    for v,a,b,c in W:R=add(R,scale(word(a,b,c,A),-v))
    assert R[0]==0
    W += [(v,a+1,b,c) for v,a,b,c in carry(R[1:],A)]
    out=[0]
    for v,a,b,c in W:
        assert v>=0 and a+b+c==k
        out=add(out,scale(word(a,b,c,A),v))
    assert pad(out,k+1)==Q
    return len(W)
def run(seed=704441):
    rng=random.Random(seed)
    nflag=ncof=nextend=nquot=nm=0
    # Independent row-map counts for arbitrary nondecreasing flags.
    for z in range(180):
        n=rng.randint(1,4)
        ls=[rng.randint(1,3) for _ in range(n)]
        ov=[rng.randint(1,min(a,b)) for a,b in zip(ls,ls[1:])]
        la,mu=shape(ls,ov)
        fl=sorted(rng.randint(0,2) for _ in ls)
        for t in range(1,5):
            assert det(mat(la,mu,t,fl))==direct(la,mu,t,fl)
            nflag+=1
    # Cofactor tests + polynomial bounds + literal quotient + constructive monoid.
    for z in range(230):
        p=rng.randint(0,4);q=rng.randint(0,4)
        if p+q==0:p=1
        ls=[rng.randint(1,4) for _ in range(p+q)]
        k=sum(ls);L0=2*max(ls)
        small=ls[:p]+[L0]+ls[p:]
        ov=[rng.randint(1,min(a,b)) for a,b in zip(small,small[1:])]
        la,mu=shape(small,ov);uv=cofs(la,mu,p)
        uu,vv=uv
        for t in range(0,5):
            M=mat(la,mu,t)
            U0=[r[:p] for r in M[:p]]
            V0=[r[p+1:] for r in M[p+1:]]
            for a in range(1,p+1):
                N=[r[:] for r in U0];N[p-a]=M[p][:p]
                assert det(N)==(-1)**(a-1)*ev(uu[a][0],t);ncof+=1
            for b in range(1,q+1):
                N=[r[:] for r in V0]
                for i in range(q):N[i][b-1]=M[p+1+i][p]
                assert det(N)==(-1)**(b-1)*ev(vv[b][0],t);ncof+=1
        for side in uv:
            base=side[0][0]
            for a,(w,ns) in enumerate(side):
                assert len(ns)<=comb(k,a)
                for e in range(1,a+1):
                    for j,v in enumerate(w):
                        b=base[j+e] if j+e<len(base) else 0
                        assert v<=k**(a+e)*b;nextend+=1
        Q0,_=quotient(la,mu,p,L0,uv)
        for t in (1,2,4,7):
            assert ev(Q0,t)*prod_int(t+i for i in range(L0))==factorial(k+L0)*det(mat(la,mu,t));nquot+=1
        if k<2:continue
        L=256*k**4;A=2*k*k
        big=ls[:p]+[L]+ls[p:]
        lb,mb=shape(big,ov)
        Q,B=quotient(lb,mb,p,L)
        assert all(int(x)==x for x in Q)
        assert all(3*b<=4*x<=5*b for x,b in zip(Q,B))
        assert all((k-j)*Q[j]<=k*k*Q[j+1] for j in range(k))
        f=endpoints(Q,A)
        assert f[0]>=0 and min(f[1:])>=(2*k-1)*(A-1)
        nm+=monoid(Q,A)
    print("PASS flags",nflag,"cofactors",ncof,"extension inequalities",nextend,
          "literal quotients",nquot,"nonnegative words",nm)

if __name__=="__main__":run()
