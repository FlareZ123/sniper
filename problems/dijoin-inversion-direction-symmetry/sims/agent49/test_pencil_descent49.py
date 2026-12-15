#!/usr/bin/env python3
"""Exact finite-field diagnostics for the A49 pencil quotient lemma.
No external packages.  Analytic proof is in the companion manuscript.
"""
from itertools import product
from random import Random

def dot(a,b):return (a&b).bit_count()%2
def lin(rows,x):
    return sum(dot(row,x)<<i for i,row in enumerate(rows))
def transpose(rows,n):
    return [sum(((row>>i)&1)<<j for j,row in enumerate(rows)) for i in range(n)]
def span(b):
    ans=[0]
    for x in b:ans += [x^y for y in ans]
    return ans
def basis(v):
    b=[];s={0}
    for x in v:
        if x not in s:
            b.append(x);s |= {y^x for y in s}
    return b
def mul(x,y,e,mod):
    z=0
    while y:
        if y&1:z^=x
        y>>=1;x<<=1
        if x>>e:x^=mod
    return z
def rank(A,e,mod):
    A=[list(row) for row in A];n=len(A);r=0
    if not n:return 0
    for j in range(len(A[0])):
        i=next((i for i in range(r,n) if A[i][j]),None)
        if i is None:continue
        A[r],A[i]=A[i],A[r]
        z=next(z for z in range(1,1<<e) if mul(A[r][j],z,e,mod)==1)
        A[r]=[mul(x,z,e,mod) for x in A[r]]
        for i in range(r+1,n):
            v=A[i][j]
            if v:A[i]=[x^mul(v,y,e,mod) for x,y in zip(A[i],A[r])]
        r+=1
        if r==n:break
    return r
def pencil_nullity(rows,e,mod,lam):
    n=len(rows);tr=transpose(rows,n)
    A=[[(rows[i]>>j&1)^mul(lam,(rows[i]^tr[i])>>j&1,e,mod)
         for j in range(n)] for i in range(n)]
    return n-rank(A,e,mod)
def run(rows,rng,tries=3):
    n=len(rows);tr=transpose(rows,n);o=[a^b for a,b in zip(rows,tr)]
    E=[x for x in range(1<<n) if lin(rows,x)==0]
    F=[x for x in range(1<<n) if lin(tr,x)==0]
    rad={x for x in range(1<<n) if lin(o,x)==0}
    cnt=0
    for _ in range(tries):
        P=basis(rng.sample(E,rng.randrange(len(E)+1)))
        allowed=[y for y in F if all(dot(x,lin(o,y))==0 for x in P)]
        Q=basis(rng.sample(allowed,rng.randrange(len(allowed)+1)))
        S=basis(P+Q);ell=len(S)
        j=(len(set(span(S))&rad)).bit_length()-1
        W0=[x for x in range(1<<n) if all(dot(s,lin(o,x))==0 for s in S)]
        B=basis(S+W0)[ell:]
        assert len(B)==n-2*ell+j
        for s in S:
            assert all(not dot(s,lin(rows,w)) and not dot(w,lin(rows,s)) for w in W0)
        hq=[sum(dot(x,lin(rows,y))<<i for i,y in enumerate(B)) for x in B]
        for e,mod in ((2,0b111),(3,0b1011)):
            for lam in range(2,1<<e):
                k=pencil_nullity(rows,e,mod,lam)
                kp=pencil_nullity(hq,e,mod,lam)
                assert kp==k-j,(rows,P,Q,e,lam,k,kp,j)
                cnt+=1
    return cnt
def main():
    rng=Random(49);cnt=0
    for n in range(4):
        for rows in product(range(1<<n),repeat=n):cnt+=run(rows,rng)
    for n in range(4,10):
        for _ in range(200):cnt+=run([rng.randrange(1<<n) for i in range(n)],rng)
    print('PASS pencil nullity descent:',cnt,'exact finite-field comparisons',flush=True)
if __name__=='__main__':main()
