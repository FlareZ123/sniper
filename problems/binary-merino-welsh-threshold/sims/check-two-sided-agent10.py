#!/usr/bin/env python3
"""Exact replay of two-sided finite-field Merino--Welsh construction.
Includes exhaustive tiny GF(2), GF(3) subspaces and integer existence bound.
"""
from fractions import Fraction as F
from itertools import product,combinations
from math import comb
from random import Random

def rref(rows,q,n):
    B={}
    for row in rows:
        v=list(row)
        for i in sorted(B):
            c=v[i]
            if c:v=[(x-c*y)%q for x,y in zip(v,B[i])]
        if any(v):
            i=next(i for i,x in enumerate(v) if x);t=pow(v[i],-1,q)
            v=[x*t%q for x in v]
            for j in list(B):
                c=B[j][i]
                if c:B[j]=[(x-c*y)%q for x,y in zip(B[j],v)]
            B[i]=v
    return tuple(tuple(B[i]) for i in sorted(B))

def all_spaces(q,D,s):
    for piv in combinations(range(D),s):
        slots=[(i,j) for i in range(s) for j in range(piv[i]+1,D) if j not in piv]
        for vals in product(range(q),repeat=len(slots)):
            W=[[0]*D for _ in range(s)]
            for i,j in enumerate(piv):W[i][j]=1
            for (i,j),a in zip(slots,vals):W[i][j]=a
            yield W

def rows_C(W,q,k,m):
    n=2*k*m;R=[]
    for j in range(m):
        row=[0]*n
        for i in range(k):row[k*m+k*j+i]=1
        R.append(row)
    for w in W:
        row=[]
        for j in range(2*m):
            v=list(w[(k-1)*j:(k-1)*(j+1)])
            row+=v+[(-sum(v))%q if j<m else 0]
        R.append(row)
    return R

def rank_table(C,q):
    n=len(C[0]);r=len(C);cols=list(zip(*C))
    return [len(rref([cols[i] for i in range(n) if A>>i&1],q,r)) for A in range(1<<n)]

def tests(W,q,k,m):
    n=2*k*m;r=k*m;U=(1<<n)-1;R=rank_table(rows_C(W,q,k,m),q)
    assert R[-1]==r
    L=[((1<<k)-1)<<(k*j) for j in range(m)]
    H=[((1<<k)-1)<<(k*(m+j)) for j in range(m)]
    for A,d in enumerate(R):
        B=U^A;l=sum(A&c==c for c in L);h=sum(B&c==c for c in H)
        assert d<=min(A.bit_count()-l,r-h)
    bases=sum(A.bit_count()==r and d==r for A,d in enumerate(R))
    X=sum((-1)**(A.bit_count()-d) for A,d in enumerate(R))
    Y=sum((-1)**(r-R[U^A]) for A in range(U+1))
    assert 0<=X<=(2**k*(2**k-2))**m and 0<=Y<=(2**k*(2**k-2))**m
    return bases

def poly_power(k,m):
    c=[1];p=[comb(k,j) for j in range(k)]
    for _ in range(m):
        d=[0]*(len(c)+k-1)
        for i,x in enumerate(c):
            for j,y in enumerate(p):d[i+j]+=x*y
        c=d
    return c

def gauss(n,r,q):
    a=b=1
    for j in range(r):a*=q**(n-j)-1;b*=q**(r-j)-1
    assert a%b==0
    return a//b

def finite_bound(k,m,q):
    n=2*k*m;s=(k-1)*m;I=sum(x*x for x in poly_power(k,m))
    delta=F(2*sum(comb(n,j)*(q**j-1) for j in range(1,k)),(q-1)*(q**s+1))
    max_exp=-10**9
    for a in range(k-1,n//2+1):
        L=min(s,a-a//k)
        t=(L-k+3)//2
        assert t>=1 and q==2
        e=t*(t+max(0,s-a))
        max_exp=max(max_exp,3+comb(n,a).bit_length()-e)
    delta+=F(n//2)*F(2)**max_exp
    p=F(2,7);A=(2**k*(2**k-2))**m
    assert delta<F(2)**-400
    assert (p-delta)*I>A
    bound=F(A,I)/(p-delta)
    assert bound<F(991,1000)
    print('finite existence:',n,'elements; rank',n//2,'k',k,'bad probability <2^-400; both ratios <',float(bound))

def main():
    count=0
    for q in (2,3):
        for k in (2,3):
            m=1;s=k-1;D=2*s;I=sum(x*x for x in poly_power(k,m));total=0;num=0
            for W in all_spaces(q,D,s):
                total+=tests(W,q,k,m);num+=1
            assert num==gauss(D,s,q)
            assert total==I*q**(s*s),(q,k,total,I)
            count+=num;print('exhaustive',q,k,num,'subspaces; exact basis expectation passed')
    rng=Random(10)
    for q in (2,3):
        k=3;m=2;s=m*(k-1);D=2*s
        for i in range(12):
            while True:
                W=[[rng.randrange(q) for _ in range(D)] for _ in range(s)]
                if len(rref(W,q,D))==s:break
            tests(W,q,k,m);count+=1
    print('rank-sum checks:',count,'subspaces')
    finite_bound(3,238,2)
    print('PASS')

if __name__=='__main__':main()
