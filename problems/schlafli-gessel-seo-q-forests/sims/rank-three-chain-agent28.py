#!/usr/bin/env python3
"""Exact replay of rank-three reflection, short-chain signs, and obstructions.
Standard library only. Unbounded proofs are in the accompanying manuscript.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb, prod

@lru_cache(None)
def qi(n,q):
    return n if q==1 else (q**n-1)//(q-1)

@lru_cache(None)
def gauss(n,k,q):
    if n<0 or k<0 or k>n: return 0
    if q==1: return comb(n,k)
    if n==0: return 1
    return q**k*gauss(n-1,k,q)+gauss(n-1,k-1,q)

@lru_cache(None)
def odd(n,q): return prod(qi(2*i-1,q) for i in range(1,n+1))
@lru_cache(None)
def even(n,q): return prod(qi(2*i,q) for i in range(1,n+1))

@lru_cache(None)
def H(u,k,q):
    d=u-k
    if d<0 or 2*d>u: return 0
    return q**(d*d)*gauss(u,2*d,q)*odd(d,q)

@lru_cache(None)
def DH(l,t,k,q):
    if t<0:return 0
    if l==0:return H(t,k,q)
    return q**t*DH(l-1,t,k,q)+(q**(t-1)*qi(t,q)*DH(l-1,t-1,k,q) if t else 0)

@lru_cache(None)
def R(u,n,l,q):
    return gauss(u,l,q)*DH(l,u-l,n-l,q) if u>=l else 0

def det(U,J,q):
    a=[[R(u,n,l,q) for n,l in J] for u in U];n=len(a);sign=1;prev=1
    for k in range(n-1):
        if a[k][k]==0:
            for i in range(k+1,n):
                if a[i][k]:a[k],a[i]=a[i],a[k];sign=-sign;break
            else:return 0
        p=a[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                num=p*a[i][j]-a[i][k]*a[k][j]
                assert num%prev==0
                a[i][j]=num//prev
            a[i][k]=0
        prev=p
    return sign*a[-1][-1]

def powq(q,e): return F(q)**e

def NP(n,j,q):
    # Normalized N_j/r and P_j/r, with absent endpoints zero.
    N=F(0);P=F(0)
    if 1<=j<=n-2:
        N=powq(q,3*n-9-j)*F(odd(j+1,q)*odd(n-j,q),qi(2,q)*qi(3,q)*even(j-1,q)*even(n-2-j,q))
    if 2<=j<=n-1:
        P=powq(q,5*n-10-3*j)*F(odd(j+1,q)*odd(n-j,q),qi(2,q)*even(j-2,q)*even(n-1-j,q))
    return N,P

def ddN(u,nodes,q):
    # Newton polynomial N_u[X_0,...,X_s] by ordinary exact barycentric evaluation.
    return sum(F(prod(x-q**i for i in range(u)),prod(x-y for y in nodes if y!=x)) for x in nodes)

count=0
for n in range(3,12):
    for q in (2,3,5):
        E=[q**(2*i) for i in range(n+1)]
        for u in range(n,2*n+3):
            c=q**(3*(n-3))*gauss(n,3,q)
            z=c*ddN(u,E,q)
            for j in range(1,n):
                N,P=NP(n,j,q)
                z+=(q-1)*(P-N)*ddN(u,E+[q**(2*j+1)],q)
            assert z==(q-1)**(u-n)*R(u,n,3,q),(n,q,u,z)
            count+=1
print('rank-three single-insertion identities:',count)

# Sparse polynomial arithmetic in q, exact Taylor-shift coefficient signs.
def plus(a,b):
    c=a.copy()
    for e,z in b.items(): c[e]=c.get(e,0)+z
    return {e:z for e,z in c.items() if z}

def minus(a,b): return plus(a,{e:-z for e,z in b.items()})
def shift(a,e): return {f+e:z for f,z in a.items()}
def mul(a,b):
    c={}
    for e,z in a.items():
        for f,w in b.items(): c[e+f]=c.get(e+f,0)+z*w
    return {e:z for e,z in c.items() if z}
def qint(n): return {e:1 for e in range(n)}
def nonneg_taylor(p):
    assert all(e>=0 for e in p)
    return all(sum(z*comb(e,k) for e,z in p.items() if e>=k)>=0 for k in range(max(p,default=0)+1))

count=0
for n in range(3,26):
    for j in range(1,(n-1)//2+1):
        jstar=n-1-j;h=n-j
        Ep=2*n-10+3*j
        for i,extra in [(j,0)]+([(jstar,1)] if jstar!=j else []):
            En=3*n-9-i
            p=shift(qint(2*h+1),1+Ep+extra)
            z=shift(qint(2*j+1),1+En)
            assert nonneg_taylor(minus(p,z))
            v=shift(qint(2*(n+1-h)-1),2*h+1)
            w=shift(qint(2*(n+1-i)-1),2*i+1)
            assert nonneg_taylor(minus(mul(p,v),mul(z,w)))
            count+=2
print('reflection allocations (no-right and one-right block):',count)

for d in range(1,7):
    p=minus(shift(mul(qint(3),{0:1,2:1}),2*d+1),{2*j:1 for j in range(d)})
    assert nonneg_taylor(p)
print('sharp n=3 short-chain bracket signs:',6)

# Exact minimal-row chain identity, direct determinant recurrence independent of node deletion.
def chain_rank3(n,d,q):
    z=F(0)
    for j in range(1,n):
        N,P=NP(n,j,q)
        z+=(P-N)*prod(q**(2*j+1)*qi(2*a-2*j-1,q) for a in range(n+1,n+d+1))
    return z

def chain_full(n,d,q):
    t=(n+1)//2;j0=n//2
    z=F(0)
    if q==1:
        for j in range(j0,n):
            A=F(prod(2*j+1-2*i for i in range(t)),prod(2*(j-k) for k in range(j0,n) if k!=j))
            z+=A*prod(2*a-2*j-1 for a in range(n+1,n+d+1))
    else:
        for j in range(j0,n):
            x=q**(2*j+1)
            A=F(prod(x-q**(2*i) for i in range(t)),(q-1)*prod(x-q**(2*k+1) for k in range(j0,n) if k!=j))
            z+=A*prod(q**(2*j+1)*qi(2*a-2*j-1,q) for a in range(n+1,n+d+1))
    return z

count=0
for n in range(3,13):
    for d in range(0,11):
        U=tuple(range(n,n+d+2))
        for l,formula in [(3,chain_rank3),(n,chain_full)]:
            J=tuple(sorted([(n,l)]+[(s,0) for s in range(n,n+d+1)]))
            for q in (1,2,3):
                assert det(U,J,q)==formula(n,d,q),(n,d,l,q)
                count+=1
print('minimal-row chain determinant identities:',count)

for d in range(0,21):
    z=(6-d)*prod(2*k+1 for k in range(1,d+1))
    assert chain_rank3(3,d,1)==z
for n in range(3,101):
    assert chain_full(n,1,1)==n*(n+1)*(n+2)*(5-n)//8
print('closed first-chain signs:',21+98)

for n,d in [(3,7),(4,3),(5,2),(6,1),(7,1)]:
    print('full-rank obstruction n,d,q=1:',n,d,chain_full(n,d,1))
    assert chain_full(n,d,1)<0
for n in range(8,101):
    a,b=3,4;U=(n+a,n+b);J=((n,n),(n+1,0))
    assert det(U,J,1)<0
    assert F(R(n+a,n,n,1),H(n+a,n+1,1))==F(2**(a-1)*(n-a+1)*(n-a+2),a)
    assert F(R(n+b,n,n,1),H(n+b,n+1,1))==F(2**(b-1)*(n-b+1)*(n-b+2),b)
print('rank >=8 order-two obstructions:',93)

n=3;d=7;m=n+d
J=tuple(sorted([(n,3)]+[(s,0) for s in range(n,m+1)]))
U=tuple(range(3,m+2));V=(3,)+tuple(range(5,m+3))
x,y=det(U,J,1),det(V,J,1)
assert x==-2027025 and y==2351620570674375
# normalized weights at q=1: g_3(q)/r^3 = 3!, g_s(q^2)/r^s = 2^s s!
from math import factorial
W=factorial(3)*prod(2**s*factorial(s) for s in range(3,m+1))
valuation=sum(n for n,l in J)+sum(U)-sum(n for n,l in J)+sum(V)-sum(n for n,l in J)
assert valuation==3+sum(range(3,m+1))+(d+1)+(2*d+2)
print('single rank-three cross-term:', 'U',x,'V',y,'r-degree',valuation,'coefficient',W*x*y)
