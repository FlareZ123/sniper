"""Exact rank-two enumeration and random structural checks.
Requires generic_exterior_agent30.py in the same directory.
"""
from itertools import product
from random import Random
from generic_exterior_agent30 import check


def formulas(n,q,s):
    m=1<<n
    if q%2==0:
        k0=q**(m-1)+(q**n-1)*q**(m-n)
        k1=(q**n-1)*(q**n-q)
        lost=(q**n-1)*(q-1)*q**(m-n-1)
    elif s==1:
        k0=q**(m-n-1)
        k1=(q**n-1)*q**(m-n-1)
        lost=(q**n-1)*(q-1)*q**(m-n-2)
    else:
        k0=q**(n*(n+1)//2)+(q**n-1)*q**n
        k1=(q**n-1)*(q**n-q)
        lost=(q**n-1)*q*(q-1) if n==2 else 0
    return k0,k1,q**(n*m)-q**(n*m-n)-lost,lost


def contraction_rank(n,q,inputs):
    m=1<<n
    basis={}
    def insert(u):
        u=list(u)
        for k,b in sorted(basis.items()):
            c=u[k]
            if c: u=[(x-c*y)%q for x,y in zip(u,b)]
        if any(u):
            k=next(i for i,x in enumerate(u) if x)
            inv=pow(u[k],-1,q)
            basis[k]=[inv*x%q for x in u]
    for ui in inputs:
        for S in range(m):
            u=list(ui)
            for i in range(n):
                bit=1<<i
                if S&bit:
                    u=[((-1)**((j&(bit-1)).bit_count())*u[j|bit])%q if not j&bit else 0 for j in range(m)]
            insert(u)
    return len(basis)


def run(n,q,s,trials,rng):
    m=1<<n
    data=product(range(q),repeat=n*m) if trials is None else (tuple(rng.randrange(q) for _ in range(n*m)) for _ in range(trials))
    k0=k1=full=lost=0
    for flat in data:
        inputs=[flat[i*m:(i+1)*m] for i in range(n)]
        k=check(n,q,s,inputs)
        top=any(u[-1] for u in inputs)
        k0+=k==0
        k1+=k==1
        full+=k==m
        lost+=top and k<2
        assert (k==m)==(k>=2 and top)
        if k>=2: assert k==contraction_rank(n,q,inputs)
    if trials is None:
        assert (k0,k1,full,lost)==formulas(n,q,s)
    print(n,q,s,(k0,k1,full,lost),'exhaustive' if trials is None else f'{trials} samples',flush=True)


if __name__=='__main__':
    rng=Random(301002)
    for n,q,trials in [(2,2,None),(2,3,None),(3,2,1000),(3,3,1000),(4,2,500),(5,2,100)]:
        for s in (1,-1): run(n,q,s,trials,rng)
    print('PASS exact formulas and split-contraction structure')
