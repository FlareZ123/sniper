"""Exact checks supporting Guday--Sahin A5 (2026) recurrence results.
Proofs do not depend on these bounded checks. No external dependencies.
"""
from itertools import product
from collections import Counter
from math import gcd,lcm
from random import Random

def poly_add(f,g):
    out = f.copy()
    for i,c in g.items():
        out[i] = out.get(i,0)+c
    return {i:c for i,c in out.items() if c}

def poly_mul(f,g):
    out=Counter()
    for i,a in f.items():
        for j,b in g.items():
            out[i+j]+=a*b
    return {i:c for i,c in out.items() if c}

def denom(rows):
    r,m=len(rows),len(rows[0])-1
    p={0:1}
    for ds in product(range(m+1),repeat=r):
        if not any(ds):continue
        perm=[(i-k)%r for i,k in enumerate(ds)]
        if len(set(perm))!=r:continue
        visited=set(); cycles=0
        for i,k in enumerate(ds):
            if k and i not in visited:
                cycles+=1;j=i
                while j not in visited:
                    visited.add(j); j=perm[j]
        v=(-1)**cycles
        for i,k in enumerate(ds):v*=rows[i][k]
        p=poly_add(p,{sum(ds):v})
    return p

def recurrence(rows,init,N):
    r,m=len(rows),len(init)
    q=list(init)
    for n in range(m,N):q.append(sum(rows[n%r][k]*q[n-k] for k in range(1,m+1)))
    return q

def test_counts(max_m=18):
    cases=0
    for m in range(1,max_m+1):
        W=Counter();N=Counter();A=Counter();R=Counter();T=Counter()
        for a,b,c in product(range(m+1),repeat=3):
            d=a+b+c
            if d%3:continue
            W[d]+=1
            if len({a,b,c})==3:N[d]+=1
            if b%3!=(a+1)%3 and c%3!=(a+2)%3:A[d]+=1
            if len({a%3,b%3,c%3})==3:R[d]+=1
            if len({a,b,c})==3 and a%3==b%3==c%3:T[d]+=1
        for d in range(0,3*m+1,3):
            assert 2*A[d]==2*W[d]-R[d]
            assert 2*A[d]+N[d]-2*W[d]==T[d]
            if m<=5:assert T[d]==0
            if d==9 and m>=6:assert T[d]==6
            cases+=1
        if m==6:assert (W[9],N[9],A[9])==(37,30,25)
    return cases

def rank_mod(M,p):
    M=[list(map(lambda x:x%p,row)) for row in M]; row=0
    for col in range(len(M[0])):
        k=next((k for k in range(row,len(M)) if M[k][col]),None)
        if k is None:continue
        M[row],M[k]=M[k],M[row]
        v=pow(M[row][col],-1,p)
        M[row]=[(x*v)%p for x in M[row]]
        for k in range(row+1,len(M)):
            if M[k][col]:
                v=M[k][col]
                M[k]=[(x-v*y)%p for x,y in zip(M[k],M[row])]
        row+=1
        if row==len(M):break
    return row

def test_sharp(max_m=11,max_r=11):
    cases=0
    for m in range(1,max_m+1):
        for r in range(1,max_r+1):
            d=gcd(m,r);L=lcm(m,r);rho=r//d
            rows=[[1]+[0]*m for _ in range(r)]
            for i in range(r):rows[i][m]=i+2 if i<d else 1
            q=recurrence(rows,[int(j<d) for j in range(m)],3*m*r+1)
            den={0:1};num={}
            for j in range(d):
                p={0:1,L:-(j+2)};N={j+s*m:1 for s in range(rho)}
                num=poly_add(poly_mul(num,p),poly_mul(N,den));den=poly_mul(den,p)
            assert max(den)==m*r and max(num)<m*r
            for n,x in enumerate(q):
                assert sum(c*q[n-k] for k,c in den.items() if k<=n)==num.get(n,0)
            # Full rank mod a prime implies rational and real full rank.
            D=m*r
            assert rank_mod([q[i:i+D] for i in range(D)],1000000007)==D
            cases+=1
    return cases

def test_general():
    rng=Random(139);cases=0
    for r in range(1,6):
        for m in range(1,7):
            for _ in range(10):
                a=[[1]+[rng.randint(-3,3) for _ in range(m)] for _ in range(r)]
                init=[rng.randint(-3,3) for _ in range(m)]
                den=denom(a);q=recurrence(a,init,4*m*r+10)
                assert den[0]==1 and max(den)<=m*r and all(k%r==0 for k in den)
                for n in range(m*r,len(q)):
                    assert sum(c*q[n-k] for k,c in den.items())==0
                cases+=1
    return cases

if __name__=='__main__':
    print('Exact coefficient-count cases:',test_counts())
    print('Full-rank sharpness cases:',test_sharp())
    print('Random exact all-phase determinant recurrence cases:',test_general())
    a=[[1,0,0,0,0,2],[1,0,0,1,0,1],[1,0,0,0,0,1],[1,1,0,0,0,1]]
    assert denom(a)=={0:1,8:-1,16:-2,20:-2}
    print('Conjecture 1 independent witness verified; external priority acknowledged.')
