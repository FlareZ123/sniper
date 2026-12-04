#!/usr/bin/env python3
"""Exact degree/monicity check for fixed-total prefix matrix B_n(q).

Use the reciprocal-normalized positive generating-function recurrence and
packed integer arithmetic modulo a power of 2. A minor with predicted degree
loss d is tested through reciprocal degree d inclusive. The base is greater
than twice a rigorous absolute coefficient bound, so the modular test
certifies all lower coefficients are zero and the next coefficient is one.
"""
from itertools import combinations
from math import comb, factorial, prod
from random import Random

def expected_loss(n, H, J):
    if any(j>h for h,j in zip(H,J)): return None
    chains={}
    for i,(h,j) in enumerate(zip(H,J)):
        for x in range(j,h): chains.setdefault(x-i,[]).append((i,x))
    loss=0
    for ch in chains.values():
        x=ch[0][1]; k=len(ch)
        assert ch==[(ch[0][0]+r,x+r) for r in range(k)]
        e=max(k-x,0)
        loss+=k*(k-1)+e*(n-2*x)-e*(e-1)//2
    return loss

def reciprocal_matrix(n,b,D):
    modulus=1<<(b*(D+1)); mask=modulus-1
    def sh(x,e): return ((x<<(b*e))&mask) if e<=D else 0
    P={}
    for N in range(1,n+1):
        P[N,1,1]=sum(sh(1,a+2*c) for a in range(N) for c in range(N-a))&mask
    for h in range(2,n+1):
        for j in range(1,h+1):
            c=0
            for N in range(h,n+1):
                c=(sh(c,2*h-1)+P.get((N-1,h-1,j-1),0))&mask
                P[N,h,j]=(P.get((N-1,h,j),0)+sh(P.get((N-1,h-1,j),0),2*(N-h))+sh(c,N-j))&mask
    O=1; B=[]
    for h in range(1,n+1):
        O=(O*sum(sh(1,i) for i in range(2*h-1)))&mask
        B.append([(O*P[n,h,j])&mask if j<=h else 0 for j in range(1,n+1)])
    return B

def det_mod(A,mask):
    # Expansion by the last selected column, using only additions/products.
    m=len(A); dp={0:1}
    for i in range(m):
        nxt={}
        for old,v in dp.items():
            if not v: continue
            for j,a in enumerate(A[i]):
                if old>>j&1 or not a:continue
                new=old|(1<<j); s=-1 if (old>>(j+1)).bit_count()%2 else 1
                nxt[new]=(nxt.get(new,0)+s*v*a)&mask
        dp=nxt
    return dp.get((1<<m)-1,0)

def check(n,exhaustive=True,samples=200):
    M=max(prod(2*s-1 for s in range(1,h+1))*comb(h-1,j-1)*comb(n+j,h+j) for h in range(1,n+1) for j in range(1,h+1))
    b=(factorial(n)*M**n).bit_length()+2
    if exhaustive:
        pairs=((H,J) for m in range(1,n+1) for H in combinations(range(1,n+1),m) for J in combinations(range(1,n+1),m))
    else:
        rng=Random(n)
        pairs=[]
        for t in range(samples):
            m=rng.randint(1,n); H=tuple(sorted(rng.sample(range(1,n+1),m))); J=tuple(sorted(rng.sample(range(1,n+1),m)));pairs.append((H,J))
    pairs=[(H,J,expected_loss(n,H,J)) for H,J in pairs]
    pairs=[(H,J,d) for H,J,d in pairs if d is not None]
    D=max(d for H,J,d in pairs); B=reciprocal_matrix(n,b,D)
    for H,J,d in pairs:
        mask=(1<<(b*(d+1)))-1
        val=det_mod([[B[h-1][j-1]&mask for j in J] for h in H],mask)
        assert val==1<<(b*d),(n,H,J,d)
    print(n,len(pairs),'PASS',flush=True)
    return len(pairs)
if __name__=='__main__':
    print('exhaustive',sum(check(n,True) for n in range(1,9)))
    print('random',sum(check(n,False,250) for n in (9,10,12,14)))
