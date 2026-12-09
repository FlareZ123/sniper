#!/usr/bin/env python3
"""Exact r=42..81 exclusion, using A70 generic sieve (adapted bound)."""
from math import comb,isqrt,gcd,prod
from functools import lru_cache
MAX=5892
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
    for p in primes:
        if p*p>m:break
        v=vpbin(m,r,p)
        if v and Jp(m,r,p)>=p**v:return False
    return True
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
    for m in range(2*r+2,min(71*r,MAX+1)):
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
@lru_cache(None)
def first(m,r,p,d):
    L=[(-1)**l*comb(m//d,l)%p for l in range(r//d+1)]
    xs=[(r-l*d)%p for l in range(len(L))]
    for k in range(1,p):
        if sum(L)%p==0:return k
        L=[a*x%p for a,x in zip(L,xs)]
    return p
@lru_cache(None)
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

from fractions import Fraction

def valuation(n,q):
    assert n!=0
    e=0
    while n%q==0:
        n//=q;e+=1
    return e

def certify(m,r,q):
    assert q>=5 and all(q%d for d in range(2,q)) and m%q==0 and r%q!=0
    c=m//q
    B=[comb(m-k,r-k) for k in range(r+1)]
    assert B[0]%(q*q)==0
    J=next(k for k in range(r+1) if B[k]%q)
    assert J>=2*(q-1)
    L=[sum((B[k]//q)*(-1)**(k-1)*pow(k,-1,q)*sum((-1)**(k-j)*comb(k,j)*pow(j,E,q) for j in range(1,k+1)) for k in range(1,q-1))%q for E in range(1,q-1)]
    assert all(L)
    C=sum((Fraction((-1)**l*comb(c,l),r-q*l) for l in range(r//q+1)),Fraction(0))
    assert valuation(C.numerator,q)-valuation(C.denominator,q)==1
    Q=sum((-1)**(a+b-2)*pow(a*b,q-2,q)*comb(c-2,(r-a-b)//q) for a in range(1,q) for b in range(1,q) if r>=a+b and (r-a-b)%q==0)%q
    assert Q==0
    return J,L,C,Q


def phase_excludes(m,r,R):
    # A15 finite Newton certificate and Cauchy bound; exact A9 completion refinement.
    a,b=1,R
    assert R>0
    for n in range(2,r+1):
        a,b=b,(R+n-1)*b-2*R*(n-1)*a
        assert b>0
    assert m>=4*r
    h=r//2+1; u=r-1
    Q=Fraction((r-h)*(m-r+1),r*(m-r+1-h))
    beta=Q+(1-Q)*Fraction(4*r,m)
    assert (1-beta)*comb(m,u) > Fraction(37,4)**(2*u)*Fraction(1071,1000)**(2*R)


def main():
    import pathlib, subprocess, tempfile
    total=[0]*8; residual={}; nw=0
    for r in range(42,82):
        counts,rows=sieve(r); total=[a+b for a,b in zip(total,counts)]
        for m,parity in rows:
            w=mixed_witness(m,r,parity)
            if w:
                nw+=1
                print('mixed',r,m,w)
            else:residual[r,m]=parity
    assert total==[169660,61519,6560,6402,3219,804,477,395]
    assert nw==385 and set(residual)=={(43,2520),(46,2926),(47,1716),(64,3432),(64,3808),(64,4032),(66,4455),(68,3927),(80,5500),(80,5590)}
    print('sieve',total,'residual',sorted(residual))
    for r,m,R in [(66,4455,329),(80,5500,406),(80,5590,406)]:
        phase_excludes(m,r,R);del residual[r,m];print('phase',r,m,R)
    for r,m,q in [(46,2926,7),(64,3808,7)]:
        print('cyclotomic',r,m,q,certify(m,r,q))
        w=mixed_witness(m,r,residual[r,m],extra=(q,))
        assert w and w[1]==q
        print('extra',r,m,w);del residual[r,m]
    # Additional demonstration of the new lemma at an already excluded parameter.
    print('cyclotomic companion',80,5500,11,certify(5500,80,11))
    # Exhaustive C3 sorted triples; both modular fields are checked in C++.
    with tempfile.TemporaryDirectory() as tmp:
        src=pathlib.Path(__file__).with_name('upper_c3_agent9.cpp')
        exe=str(pathlib.Path(tmp)/'c3')
        subprocess.run(['g++','-std=c++17','-O3',str(src),'-o',exe],check=True)
        output=subprocess.check_output([exe],text=True)
    print(output,end='')
    counts=[tuple(map(int,l.split()[1:])) for l in output.splitlines() if l.startswith('counts ')]
    assert counts==[(2520,43,530461,1,1),(1716,47,246247,1,1),(3432,64,983269,1,1),(4032,64,1356769,1,1),(3927,68,1287075,1,1)]
    for m,r,*_ in counts:
        assert vpbin(m,r,3)>0 and m%3==0
        w=mixed_witness(m,r,residual[r,m],extra=(3,))
        assert w and w[1]==3
        print('extra',r,m,w);del residual[r,m]
    assert not residual
    print('PASS: all noncentral effective radii 42..81 excluded, conditional on cited analytic lemmas')

if __name__=='__main__':main()
