#!/usr/bin/env python3
"""Exact small-case identity checks; requires SymPy. Not a finite proof of TN."""
from functools import lru_cache
import sympy as s
q,B,X,r,y=s.symbols('q B X r y')
@lru_cache(None)
def ga(n,k):
    if n<0 or not 0<=k<=n:return s.S.Zero
    if n==0:return s.S.One
    return s.expand(q**k*ga(n-1,k)+ga(n-1,k-1))
@lru_cache(None)
def N(n):return s.prod(X-q**j for j in range(n))
def ratio(u,l):return s.prod(1+B*(q**j-1) for j in range(l,u))
def equal(a,b):return s.expand(a-b)==0
def require(x):
    if not x:raise ArithmeticError("identity failed")
def shifted(n,a):
    return s.expand(sum(ga(n,l)*B**l*q**(l*(l-1)//2)*ratio(n+a,l+a)*X**(l+a)*N(l+a)*N(n-l) for l in range(n+1)))
def ncoef(p,degree):
    p=s.Poly(p,X);out=[0]*(degree+1)
    for k in range(degree,-1,-1):
        out[k]=s.expand(p.nth(k));p-=s.Poly(out[k]*N(k),X)
    require(p.is_zero)
    return out
def span(u,k,l):
    t=k-l
    if not 0<=l<=u or not 0<=t<=u:return s.S.Zero
    return s.expand(sum(ga(u,v)*ga(v,l)*ga(l,k-v)*q**(v*(v-t))*s.prod(q**l-q**h for h in range(u-v)) for v in range(max(l,t,u-l),min(u,k)+1)))
S=[s.S.One,(X-1)*(1+B*X)];E=[s.S.Zero,X*(X-1)];R=s.S.One
n=5
for u in range(1,n):
    S.append(s.expand((X-q**u+B*(q**u*X**2-X-q**(2*u)+q**u-q**(u-1)*(q**u-1)))*S[u]+B*q**(u-1)*(q**u-1)*(1+B*(q**(u-1)-1))*(X**2-q**(u-1))*S[u-1]))
    E.append(s.expand(X*(X-1)*S[u]-B*q**(u-1)*(q**u-1)*E[u]))
num_span=num_rec=0
for u in range(n+1):
    require(equal(S[u],shifted(u,0)));num_rec+=1
    require(equal(R.subs(y,1),S[u]));num_rec+=1
    require(equal(S[u].subs(B,1),q**(u*(u-1)//2)*s.prod(X**2-q**j for j in range(u))));num_rec+=1
    K=ncoef(S[u],2*u)
    for k in range(2*u+1):
        rhs=sum(B**l*q**(l*(l-1)//2)*ratio(u,l)*span(u,k,l) for l in range(min(u,k)+1))
        require(equal(K[k],rhs));num_span+=1
    if u<n:
        R=s.expand(X*(1-B+B*y*X)*R.subs(y,q*y)-q**u*(1-B+B*q**u*y)*R)
shift_checks=0
for u in range(1,n+1):
    require(equal(E[u],shifted(u-1,1)));shift_checks+=1
for a in range(4):
    for v in range(4):
        require(equal(q**a*shifted(v+1,a),(1+B*(q**(v+a)-1))*(X**2-q**(v+a))*shifted(v,a)+(B-1)*shifted(v,a+1)));shift_checks+=1
for u in range(n+1):
    rhs=sum((B-1)**k*q**((u-k)*(u-k-1)//2)*ga(u,k)*ratio(u,k)*X**k*N(k)*s.prod(X**2-q**h for h in range(k,u)) for k in range(u+1))
    require(equal(q**(u*(u-1)//2)*S[u],rhs));shift_checks+=1
print('shifted auxiliary and closed expansion identities:',shift_checks)
print('central recurrence / difference / B=1 checks:',num_rec,'span identities:',num_span,'PASS')
checks=0
for d in (2,3,4):
    m=7
    P=[s.expand(s.prod(X**d-q**h for h in range(u))) for u in range(m+1)]
    for k in range(m+1):
        require(equal(P[k],s.prod(X**d-q**(d*i) for i in range(k))));checks+=1
        H=[h for h in range(d*k+1) if h not in [d*i for i in range(k)]]
        for u in range(min(m,k+len(H)-1),k,-1):
            mu=q**(d*k)-q**H[u-k-1]
            require(all(c>=0 for c in s.Poly(mu.subs(q,1+r),r).coeffs()))
            P[u]=s.expand(P[u]-mu*P[u-1]);checks+=1
print('power elimination exact checks:',checks)
