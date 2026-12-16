#!/usr/bin/env python3
"""Exact noncentral Q12 window r=27..40; inherited analytic lemmas in manuscript."""
from math import comb,isqrt,gcd,prod
from functools import lru_cache
from prime_quotient_digit_lift_agent52 import digit_lift
MAX=71*40
primes=[p for p in range(2,MAX+1) if all(p%d for d in range(2,isqrt(p)+1))]
spf=list(range(MAX+1))
for p in primes:
    for m in range(p,MAX+1,p):
        if spf[m]==m: spf[m]=p
@lru_cache(None)
def fac(n):
    f={}
    while n>1:
        p=spf[n]; f[p]=f.get(p,0)+1;n//=p
    return f
@lru_cache(None)
def divs(n):
    ds=[1]
    for p,e in fac(n).items():ds=[d*p**j for d in ds for j in range(e+1)]
    return sorted(ds)
def vpbin(m,r,p):
    a,b=r,m-r;v=0
    while m:
        m//=p;a//=p;b//=p;v+=m-a-b
    return v
def Jp(m,r,p):
    a,b=r,m-r;w=1;J=0
    while a or b:
        w*=p
        if a%p+b%p>=p:J=r%w+(m-r)%w+1-w
        a//=p;b//=p
    return J
def lucas(n,k,p):
    if not 0<=k<=n:return False
    while k:
        if k%p>n%p:return False
        n//=p;k//=p
    return True
def balanced(m,r,t,parity=False):
    return gcd(r,t)==1 and m%t==0 and all(d==1 or (parity and d==2) or any(lucas(m//d-1,r//d,p) for p in fac(d)) for d in divs(t))
def rough(m,r):
    if max(fac(m))<=r:return True
    d=prod(p**e for p,e in fac(m).items() if p<=r)
    return 2*d>r and all(max(fac(m-j))<=r for j in range(1,r))
def aug(m,r):
    return all(not (v:=vpbin(m,r,p)) or Jp(m,r,p)<p**v for p in primes if p*p<=m)
def common(m,r):
    return not any(p>2 and vpbin(m,r,p)==1 for p in fac(gcd(m,r)))
def order(x,p):
    d=p-1
    for q in fac(d):
        while d%q==0 and pow(x,d//q,p)==1:d//=q
    return d
def resonance(m,r):
    for p in fac(m-1):
        if p<=r:continue
        c=m//p
        if 1<=c<=min(p-2,r//2):
            L=order(r*pow(r-1,-1,p)%p,p);d=(p-1)//L
            if L>=3 and (d==1 or (L>=d>=2 and 2*(d-1)*m<d*L*(L-d+1))):return False
    return True
def coding(m,r):
    s=m//2
    if r>=s:return True
    if 4*(r+1)>m:
        K=4*(r+1)//(4*(r+1)-m)
        if 3*(r+1)>m:K=min(K,2)
        lhs,rhs=comb(m,s),comb(m,r)
        if lhs>K*rhs:return False
        if K<=2:
            e=m%2;Q=2**vpbin(m,r,2)
            if Q*sum(comb(m,2*t+e)*comb(2*t+e,t) for t in range(s-r))<lhs-rhs:return False
    for w in range(min(s,r+r*r//m),s+1):
        D=m*(r+1-w)+w*w
        if D<=0:break
        K=m*(r+1)//D;k=w-r
        if (m-w+1)**(2*k)>2*(w+1)*K*K*w**(2*k):return False
    return True
def parity_roots(m,r):
    roots=[]
    for b in range(m//2+1):
        x=m-2*b;a,u=1,x
        for k in range(1,r):a,u=u,x*u-k*(m-k+1)*a
        if u==0:roots.append(b)
    return roots
def sieve(r):
    counts=[0]*8;out=[]
    for m in range(2*r+2,71*r):
        counts[0]+=1
        for i,func in enumerate([rough,aug,common,resonance,coding],1):
            if not func(m,r):break
            counts[i]+=1
        else:
            roots=parity_roots(m,r) if vpbin(m,r,2) else []
            if vpbin(m,r,2) and not roots:continue
            counts[6]+=1
            parity=m%2==0 and roots==[m//2]
            if balanced(m,r,m,parity) or (m%2==0 and balanced(m,r,m//2,parity)):continue
            counts[7]+=1;out.append((m,parity))
    return counts,out
def first(m,r,p,d):
    L=[(-1)**l*comb(m//d,l)%p for l in range(r//d+1)]
    xs=[(r-l*d)%p for l in range(len(L))]
    for k in range(1,p):
        if sum(L)%p==0:return k
        L=[a*x%p for a,x in zip(L,xs)]
    return p
def scalar(m,r,p):
    j=m%p
    return next((k for k in range(j+1,p-1) if sum((-1)**l*comb(j,l)*pow(r-l,k-1,p) for l in range(j+1))%p==0),p-1)
def mixed_witness(m,r,parity=False,extra=()):
    ts=[t for t in divs(m) if t>1 and gcd(r,t)==1 and (balanced(m,r,t,parity) or t in extra)]
    for p in primes:
        if p<=r:continue
        if p>m:break
        c,j=divmod(m,p)
        if not (1<=c<p and 1<=j<r and vpbin(m,r,p)==1):continue
        A=scalar(m,r,p)
        for t in sorted(ts,reverse=True):
            M=m//t
            sparse=M+j-1<p-1 and A>M+j-1
            weighted=A==p-1 and c+j<p and (j==1 or 2*j*m<t*p*(p-j)) and t*(p-j)*(c*pow(t,-1,p)%p)>m
            if not(sparse or weighted):continue
            B=min(first(m,r,p,d) for d in divs(t) if d>1)
            if B!=p and not(M<p and B>M):continue
            return (p,t,'sparse' if sparse else 'weighted',A,B)
    return None
def main():
    expected=[33,5,36,1,39,44,37,15,15,7,34,4,27,9]
    expected9={(32,616),(32,1716),(33,1331),(33,2025),(34,1122),(34,1275),(36,1701),(37,1036),(37,1680)}
    extra={(32,1716):3,(33,2025):5,(34,1122):3,(34,1275):3,(37,1680):3}
    residual={};sizes=[]
    for r in range(27,41):
        counts,rows=sieve(r);sizes.append(len(rows))
        for m,parity in rows:
            w=mixed_witness(m,r,parity)
            if w: print('mixed',r,m,w)
            else:residual[r,m]=parity
        print('sieve',r,counts)
    assert sizes==expected and set(residual)==expected9
    for (r,m),q in extra.items():
        sols,stats=digit_lift(m,r,q)
        assert sols=={(m//q,)*q},(r,m,q,sols)
        w=mixed_witness(m,r,residual[r,m],extra=(q,))
        assert w is not None
        print('exact marginal',r,m,q,stats,w)
        del residual[r,m]
    assert set(residual)=={(32,616),(33,1331),(36,1701),(37,1036)}
    print('PASS 306 -> 9 -> 4',sorted(residual))
if __name__=='__main__':main()
