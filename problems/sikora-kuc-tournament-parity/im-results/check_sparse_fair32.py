#!/usr/bin/env python3
"""Exact finite checks of A32 sparse fair-interior reduction; no third-party deps."""
from fractions import Fraction as F
from math import comb, factorial
from itertools import product, combinations
import random

def compositions(n, k):
    if k == 1:
        yield (n,)
    else:
        for i in range(n+1):
            for rest in compositions(n-i,k-1):
                yield (i,)+rest

def mul(xs):
    a=1
    for x in xs: a*=x
    return a

def convolve(a,b,J):
    return [sum(a[k]*b[j-k] for k in range(j+1)
                if k<len(a) and j-k<len(b)) for j in range(J+1)]

def exp_series(a,J):
    f=[F(1)]
    for j in range(1,J+1):
        f.append(sum(k*a[k]*f[j-k] for k in range(1,j+1))/j)
    return f

def random_kernel(n,rng):
    s=[[F(0) for _ in range(n)] for _ in range(n)]
    for i,j in combinations(range(n),2):
        s[i][j]=rng.choice([F(-1),F(-1,2),F(0),F(1,2),F(1)])
        s[j][i]=-s[i][j]
    w=[rng.randint(1,4) for _ in range(n)]
    p=[F(x,sum(w)) for x in w]
    return s,p

def b_table(s,p,nmax):
    n=len(p)
    mom={}
    for d in range(nmax+1):
        a=[]
        for cnt in compositions(d,n):
            prob=F(factorial(d),mul(factorial(c) for c in cnt))*mul(p[i]**cnt[i] for i in range(n))
            R=sum(p[i]*mul(s[i][j]**cnt[j] for j in range(n)) for i in range(n))
            a.append((prob,R))
        for k in range(nmax-d+1):
            mom[d,k]=sum(pr*R**k for pr,R in a)
    b={}
    for k in range(nmax+1):
        for c in (0,1):
            b[k,c]=sum(comb(k,j)*(-1)**(j*(j-1)//2+c*j)*mom[k-j,j]
                       for j in range(k+1))
            assert 0<=b[k,c]<=2**k
            if (k*c-k*(k-1)//2)%2: assert b[k,c]==0
    v=sum(p[i]*sum(p[j]*s[i][j] for j in range(n))**2 for i in range(n))
    if nmax>=4:
        assert F(0)<=v<=F(1,3)
        assert b[3,1]==2*(1-3*v)
        assert b[4,0]<=2*(1+4*v) and b[4,1]<=2*(1+4*v)
        assert mom[1,1]==0 and mom[1,2]==mom[2,1]==v
    return b,v

def direct_b(s,p,k,c):
    ans=F(0)
    edges=list(combinations(range(k),2))
    for lab in product(range(len(p)),repeat=k):
        lp=mul(p[x] for x in lab)
        for orient in product((0,1),repeat=len(edges)):
            deg=[0]*k
            pr=lp
            for (i,j),bit in zip(edges,orient):
                deg[i]+=bit;deg[j]+=1-bit
                pr*= (1+(-1)**bit*s[lab[i]][lab[j]])/2
                if pr==0:break
            else:
                if all(d%2==c for d in deg): ans+=pr
    return 2**k*ans

def fair(k,t):
    if not k:return 1
    return 2 if (k*t-k*(k-1)//2)%2==0 else 0

def check_quotient(bvs,A,J,nmax):
    q=len(bvs)
    tests=0
    for c in (0,1):
        direct=[F(0)]*(nmax+1)
        for n in range(nmax+1):
            for ks in compositions(n,q):
                ts=[(c+sum(A[i][j]*ks[j] for j in range(q)))%2 for i in range(q)]
                direct[n]+=mul(bvs[i][0][ks[i],ts[i]]/factorial(ks[i])
                               for i in range(q))
        reconstructed=[F(0)]*(nmax+1)
        for bits in product((0,1),repeat=q):
            U=[i for i in range(q) if bits[i]]
            ts=[(c+sum(A[i][j]*bits[j] for j in range(q)))%2 for i in range(q)]
            rs=[1+2*ts[i] if bits[i] else 0 for i in range(q)]
            base=mul(F(2,factorial(rs[i])) for i in U)
            P=[F(1)]+[F(0)]*J
            Pf=P[:]
            coef=F(0)
            for i,(b,v) in enumerate(bvs):
                r=rs[i];den=F(2,factorial(r)) if r else F(1)
                a=[b[r+4*j,ts[i]]/factorial(r+4*j)/den for j in range(J+1)]
                af=[F(fair(r+4*j,ts[i]),factorial(r+4*j))/den for j in range(J+1)]
                P=convolve(P,a,J);Pf=convolve(Pf,af,J)
                coef+=64 if r else (1+4*v)/12
            H=exp_series([F(0),coef]+[F(q*64**j) for j in range(2,J+1)],J)
            assert all(x<=y for x,y in zip(P,H))
            assert P[0]<=Pf[0]==1
            for j in range(J+1):
                if j<=q-len(U): assert Pf[j]>=F(comb(q-len(U),j),12**j)
                n=sum(rs)+4*j
                if n<=nmax: reconstructed[n]+=base*P[j]
            tests+=1
        assert direct==reconstructed,(direct,reconstructed)
    return tests

def main():
    rng=random.Random(320261215)
    local=literal=quot=0
    for idx in range(45):
        s,p=random_kernel(rng.randint(1,3),rng)
        b,v=b_table(s,p,15)
        local+=1
        if idx<12:
            for k in range(1,5):
                for c in (0,1):
                    assert b[k,c]==direct_b(s,p,k,c)
                    literal+=1
    for _ in range(14):
        q=rng.randint(2,4)
        bvs=[b_table(*random_kernel(rng.randint(1,3),rng),15) for i in range(q)]
        A=[[0]*q for i in range(q)]
        for i,j in combinations(range(q),2):
            A[i][j]=rng.randrange(2);A[j][i]=1-A[i][j]
        quot+=check_quotient(bvs,A,3,12)
    print(f"PASS: {local} local score/triple/quartet tests, {literal} literal parity comparisons, {quot} odd-support factorizations/envelopes.")

if __name__=="__main__":main()
