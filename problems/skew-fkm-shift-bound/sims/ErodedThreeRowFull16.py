#!/usr/bin/env python3
"""Finite complement for sharp cap (a+b-1,b,p)/(b-1), 2<=a,3<=b,3<=p<=b.
Analytic cases S>=136 or R>=16*S excluded by theorem. p=2 is previous theorem.
Exact integer/rational scalar bounds cover parameter intervals; all residuals are
verified by explicit integer words. No floating point or unverified searches.
"""
from ErodedThreeRow16 import *
from fractions import Fraction

def params(a,b,p):
    n=a+b;R=max(a,b);S=min(a,b);h=max(a,b,p+1);K=h-1+(a==max(b,p+1) and b%2==1)
    return R,S,K,S+1,comb(n+1,a)

def coeff3(a,b,p):
    R,S,K,d,B=params(a,b,p);n=a+b;A=Fraction(comb(n+p,p),n+1)
    m=mul(linprod(range(S)),[p,b+1-p]);u=mul(linprod(range(R,R+S-1)),[2*p,n+1-3*p,-(n+1-p)])
    q=[A*(B*x+y) for x,y in zip(m,u)];assert all(x.denominator==1 for x in q)
    return list(map(int,q))

def exact(a,b,p):
    R,S,K,d,B=params(a,b,p);q=coeff3(a,b,p);z=q[:];f=[]
    for i in range(K+1):
        while len(z)>1 and ev(z,-i)==0:z=divlin(z,i);f.append(i)
    for zz,ff in [(q,[]),(z,f)]:
        for name,F in [('greedy',greedy),('carry',carry),('constant',constant),('both',both)]:
            W=F(zz,K)
            if W is not None:
                W={tuple(sorted(tuple(ff)+sh)):m for sh,m in W.items()};check_words(q,K,W);return name,W
    return 'failed',None

def scalar(a,b,l,h,R,S,K,d,B,V0):
    """Use proved uniform margin, for S>=20, for entire interval [l,h]."""
    assert S>=20 and l<=h
    n=a+b;den=n+1;D=d-1 if l==h==b and a<=b else d
    # Endpoint exceptional top, positive but may be too small for ordinary carry.
    special=(K==S-1 and a==b) or (l==h==b and a==b+1 and b%2==0)
    vmin=K*(b+1-h)-h
    assert vmin>=0
    low=l if vmin==0 else min(l,vmin)
    # for p=b large, avoid giant binomial where a lower degree suffices.
    for apdegree in sorted(set([min(l,6),l])):
        An=comb(n+apdegree,apdegree)
        mass=An*B*V0*low; scale=8*den*K**S
        if not special and mass>=D*(K-1)*scale:return 'margin-direct'
        if special and mass>=(d-1)*(K+1)*scale:
            # Q0 >= 2*l*A*R^(S-1); Z >= A*beta_min*(S-1)!
            beta=(K*(n+1-h)-2*h)*(K+1);need=(K-1)**((d+1)//2+1)*den
            if An*2*l*R**(S-1)>=need and An*beta*V0>=need:return 'margin-both'
        if not special and D==d and l==h and vmin>0:
            # Q1 >= d*Q0, use simple bound (n+1-3p)/(2p).
            if (n+1-3*l)>=2*l*d and An*B*V0*vmin>=(S*K+1)*scale:return 'margin-constant'
    return None

def interval(a,b,l,h,counts,need,R,S,K,d,B,V0):
    # Build affine endpoint bracket G(p)=(n+1)*K^d*f(p)/binom(n+p,p).
    # This is exact and reused in all recursive subintervals.
    n=a+b;V=shiftprod(range(S),K);U=shiftprod(range(R,R+S-1),K)
    def bracket(p):
        m=mul(V,[p,K*(b+1-p)-p]);u=mul(U,mul([1,-K-1],[2*p,K*(n+1-p)-2*p]));return [B*x+y for x,y in zip(m,u)]
    E=bracket(0);F=[x-y for x,y in zip(bracket(1),E)];scale=(n+1)*K**d
    def rec(l,h):
        X=[x+l*y for x,y in zip(E,F)];Y=[x+h*y for x,y in zip(E,F)]
        D=d-1 if l==h==b and a<=b else d
        if D<d:assert X[-1]==Y[-1]==0
        Z=[min(x,y) for x,y in zip(X[:D+1],Y[:D+1])];An=comb(n+l,l)
        assert min(Z)>=0,(a,b,l,h,K,Z)
        size=h-l+1
        if all(An*z>=D*(K-1)*scale for z in Z[1:]):counts['interval-direct']+=size;return
        if (min(X[1]-D*(K-1)*X[0],Y[1]-D*(K-1)*Y[0])>=0 and all(An*z>=(D+(D-1)*(K-1))*scale for z in Z[2:])):
            counts['interval-constant']+=size;return
        endpointneed=(K-1)**((D+1)//2+1)*(n+1)*K**(d-D)
        if An*min(Z[0],Z[-1])>=endpointneed and all(An*z>=(D-1)*(K+1)*scale for z in Z[1:-1]):counts['interval-both']+=size;return
        if l==h:need.append((a,b,l));return
        m=(l+h)//2;rec(l,m);rec(m+1,h)
    rec(l,h)

def determinant_diagnostics(M=10):
    from itertools import permutations
    count=0
    for a in range(2,M+1):
        for b in range(3,M+1):
            for p in range(3,b+1):
                R,S,K,d,B=params(a,b,p);q=coeff3(a,b,p);N=a+b+p
                lam=(a+b-1,b,p);mu=(b-1,0,0)
                for t in (1,2,3,7):
                    def entry(i,j):
                        u=t+lam[i]-mu[j]-1;v=lam[i]-mu[j]-i+j
                        return comb(u,v) if 0<=v<=u else 0
                    det=sum((-1)**sum(pi[i]>pi[j] for i in range(3) for j in range(i+1,3))*prod(entry(i,pi[i]) for i in range(3)) for pi in permutations(range(3)))
                    assert factorial(N)*det==ev(q,t)*prod(t+i for i in range(R))*prod(t+i for i in range(1,p)),(a,b,p,t)
                    count+=1
    print('independent determinant evaluations',count,flush=True)

def scan(Smax=135):
    counts=Counter();need=[];total=0;blocks=0
    for S in range(2,Smax+1):
        V0=factorial(S-1)
        for R in range(S,16*S):
            for a,b in ([(R,S),(S,R)] if R>S else [(R,S)]):
                if b<3:continue
                # The cap is fixed on each interval, and p=b is handled separately.
                groups=[]
                if b>=4:groups.append((3,3))
                if b>=5:groups.append((4,b-1))
                groups.append((b,b))
                for l,h in groups:
                    _,_,K,d,B=params(a,b,l);assert params(a,b,h)[2]==K
                    total+=h-l+1;blocks+=1
                    cert=scalar(a,b,l,h,R,S,K,d,B,V0) if S>=20 else None
                    if cert:counts[cert]+=h-l+1
                    else:interval(a,b,l,h,counts,need,R,S,K,d,B,V0)
        if S%10==0 or S==Smax:print('S',S,'total',total,'blocks',blocks,'need',len(need),'counts',dict(counts),flush=True)
    print('scalar',counts,'remaining',len(need),'maxS',max((min(a,b) for a,b,p in need),default=0),flush=True)
    fail=[]
    for a,b,p in need:
        name,W=exact(a,b,p);counts[name]+=1
        if W is None:fail.append((a,b,p,name))
    assert sum(counts.values())==total
    print('all',counts,'total',total,'blocks',blocks,'failures',fail,flush=True)
    assert not fail
if __name__=='__main__':
    determinant_diagnostics()
    scan(int(sys.argv[1]) if len(sys.argv)>1 else 135)
