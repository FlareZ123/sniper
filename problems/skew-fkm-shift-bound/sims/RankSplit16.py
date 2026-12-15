#!/usr/bin/env python3
"""Independent exact tests for rank-split and flagged beta derivative theorem."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations_with_replacement
from math import comb, factorial

@lru_cache(None)
def binom_pair(n,m):
    if m<0:return (0,F(0))
    if 0<=n<m:
        return 0,F((-1)**(m-1-n)*factorial(n)*factorial(m-1-n),factorial(m))
    a=comb(n,m) if n>=0 else (-1)**m*comb(m-n-1,m)
    return a,F(a)*sum((F(1,n-j) for j in range(m)),F(0))

def det(A):
    A=[list(map(F,row)) for row in A]; n=len(A); ans=F(1)
    for i in range(n):
        p=next((j for j in range(i,n) if A[j][i]),None)
        if p is None:return F(0)
        if p!=i:A[i],A[p]=A[p],A[i];ans=-ans
        d=A[i][i];ans*=d
        for j in range(i+1,n):
            v=A[j][i]/d
            if v:
                for k in range(i+1,n):A[j][k]-=v*A[i][k]
    return ans

def det_pair(A):
    V=[[x[0] for x in row] for row in A];D=[[x[1] for x in row] for row in A]
    return det(V),sum(det(V[:i]+[D[i]]+V[i+1:]) for i in range(len(V)))

def kreweras(lam,mu,t):
    n=len(lam);mu=mu+(0,)*(n-len(mu))
    A=[[binom_pair(lam[i]-mu[j]+t-1,lam[i]-mu[j]-i+j) for j in range(n)] for i in range(n)]
    return det_pair(A)

def weak(lam,mu,t):
    n=len(lam);mu=mu+(0,)*(n-len(mu))
    return det([[binom_pair(lam[i]-mu[j]+t-1,lam[i]-mu[j]-i+j)[0] for j in range(n)] for i in range(n)])

def strict(lam,mu,t):return (-1)**(sum(lam)-sum(mu))*weak(lam,mu,-t)

def ideals(lam,mu=()):
    mu=mu+(0,)*(len(lam)-len(mu))
    def go(i,prev):
        if i==len(lam):yield ();return
        for a in range(mu[i],min(prev,lam[i])+1):
            for b in go(i+1,a):yield (a,)+b
    yield from go(0,lam[0] if lam else 0)

def cells(lam,mu=()):
    mu=mu+(0,)*(len(lam)-len(mu))
    return tuple((i,j) for i,a in enumerate(lam,1) for j in range(mu[i-1]+1,a+1))

def literal_bounds(C,lo,hi):
    # Row-major assignment, check every predecessor, not a determinant.
    if any(lo(p)>hi(p) for p in C):return 0
    C=sorted(C);preds=[[j for j,q in enumerate(C[:i]) if q[0]<=p[0] and q[1]<=p[1]] for i,p in enumerate(C)]
    def go(vals):
        i=len(vals)
        if i==len(C):return 1
        p=C[i];a=max([lo(p)]+[vals[j] for j in preds[i]])
        return sum(go(vals+[v]) for v in range(a,hi(p)+1))
    return go([])

@lru_cache(None)
def B_terms(B,k):
    out=[]
    for mu in ideals(B):
        # The complement is an upper ideal. For a fixed row all entries
        # are at most the rightmost bound; enforce vertical inequalities.
        @lru_cache(None)
        def go(i,prev):
            if i==len(B):return 1
            a,b=mu[i],B[i];width=b-a
            if not width:return go(i+1,())
            bound=k-(i+b)
            if bound<0:return 0
            old_start=mu[i-1]+1 if i else 1
            ans=0
            for row in combinations_with_replacement(range(bound+1),width):
                if all(not(0<=j-old_start<len(prev)) or row[j-a-1]>=prev[j-old_start]
                       for j in range(a+1,b+1)):
                    ans+=go(i+1,row)
            return ans
        cnt=go(0,())
        if cnt:out.append((tuple(a for a in mu if a),cnt))
    return tuple(out)

def beta(a,b):
    # integral x^a (1-x)^b dx
    return F(factorial(a)*factorial(b),factorial(a+b+1))

def deriv_formula(r,c,nu,k):
    B=(c+1,)+nu;D=c+r-k-1;assert D>=0
    terms=B_terms(B,k)
    base=sum((n*beta(mu[0]-1,len(mu)-1) for mu,n in terms if mu),F(0))
    sb=sum(n for mu,n in terms if not mu)
    v,d=binom_pair(k,r)
    corr=sum((n*beta(k+1,D+len(mu)-1) for mu,n in terms if mu and mu[0]==c+1),F(0))
    return v*base+d*sb-(-1)**D*corr,base,sb,corr

def flagged_count(lam,T,x):
    return det([[binom_pair(lam[i]+x-(T if i==0 else 0)-1,lam[i]-i+j)[0]
                 for j in range(len(lam))] for i in range(len(lam))])

def parts(maxw,l):
    if l==0:yield ();return
    for a in range(1,maxw+1):
        for b in parts(a,l-1):yield (a,)+b

def all_parts(n,limit=None):
    if n==0:yield ();return
    for a in range(min(n,limit or n),0,-1):
        for b in all_parts(n-a,a):yield (a,)+b

def coeff_from_values(vals):
    # Newton forward interpolation into ordinary monomials.
    p=[F(0)]*len(vals);b=[F(1)];d=list(map(F,vals))
    for j in range(len(vals)):
        for i,z in enumerate(b):p[i]+=d[0]*z
        d=[d[i+1]-d[i] for i in range(len(d)-1)]
        b=[(-j*b[i] if i<len(b) else 0)+(b[i-1] if i else 0) for i in range(len(b)+1)]
        b=[z/(j+1) for z in b]
    return p

def run():
    ncase=nformula=nlower=ndiag=nwrong=0
    for c in range(1,5):
      for l in range(0,5):
        for nu in parts(c+1,l):
          B=(c+1,)+nu;H=max(a+i for i,a in enumerate(B))
          for r in range(1,H+3):
            k=max(H,r)-1;D=c+r-k-1
            lam=(r+c,c+1)+nu;mu=(c,);N=sum(lam)-c
            v,d=kreweras(lam,mu,-k);actual=(-1)**(N-1)*d
            assert v==0 and actual!=0,(r,c,nu,k,v,d)
            wrong=r==H and c%2==0
            assert (actual<0)==wrong,(r,c,nu,actual)
            nwrong+=wrong;ncase+=1
            if H>c+1 and r<H:nlower+=1
            if D>=0:
                pred,base,sb,corr=deriv_formula(r,c,nu,k)
                assert actual==pred,(r,c,nu,actual,pred)
                if r<=k:
                    assert corr<=F(c+1,c+2)*base
                    assert actual>= (comb(k,r)-F(c+1,c+2))*base
                if r>H:
                    assert corr<=F(sb,(k+1)*comb(k,c))
                nformula+=1
            elif N<=17:
                p=coeff_from_values([strict(lam,mu,k+x) for x in range(N+1)])
                assert p[0]==0 and p[1]==actual and all(z>=0 for z in p),(r,c,nu,p)
                ndiag+=1
    # Independent literal flagged counting, not merely a differentiated determinant.
    nflag=0
    for w in range(1,5):
      for l in range(1,4):
        for lam in parts(w,l):
          C=cells(lam)
          for x in range(1,5):
            for D in range(x):
              a=flagged_count(lam,D,x)
              b=literal_bounds(C,lambda p:0,lambda p:x-D-1 if p[0]==1 else x-1)
              assert a==b,(lam,D,x,a,b);nflag+=1
    # Test the general three-zone split on skew shapes, including multiple
    # minimal ranks and disconnected middle differences.
    nsplits=npoly=0
    for n in range(1,9):
      for lam in all_parts(n):
        for mu in ideals(lam):
          C=cells(lam,mu)
          if not C:continue
          lo=min(i+j for i,j in C);rank=lambda p:p[0]+p[1]-lo+1
          K=max(map(rank,C))-1
          # Independent ordinary coefficient computation for every shape.
          vals=[strict(lam,mu,K+x) for x in range(len(C)+1)]
          p=coeff_from_values(vals);assert all(z>=0 for z in p),(lam,mu,K,p);npoly+=1
          if len(C)>6 or n>6:continue
          terms=[]
          for J in ideals(lam,mu):
            U=cells(lam,J);b=literal_bounds(U,lambda p:0,lambda p:K-rank(p))
            if not b:continue
            for I in ideals(J,mu):
              L=cells(I,mu);a=literal_bounds(L,lambda p:1-rank(p),lambda p:-1)
              if a:terms.append((I,J,a*b))
          for x in range(1,4):
            pred=sum(a*weak(J,I,x) for I,J,a in terms)
            assert pred==strict(lam,mu,K+x),(lam,mu,x,pred);nsplits+=1
    print(dict(endpoint_cases=ncase,exact_beta_derivatives=nformula,new_lower_dominant=nlower,
               wrong_ties=nwrong,negative_D_coefficients=ndiag,literal_flagged=nflag,
               skew_coefficient_polynomials=npoly,literal_three_zone_splits=nsplits))

if __name__=='__main__':run()
