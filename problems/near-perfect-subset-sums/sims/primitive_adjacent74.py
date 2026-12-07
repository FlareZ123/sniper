#!/usr/bin/env python3
"""Exact group-algebra incidence rows for mixed abelian exponent types."""
from itertools import product
from math import comb, lcm, prod


def prime_of_prime_power(n):
    p=next(d for d in range(2,n+1) if n%d==0)
    assert all(p%d for d in range(2,p))
    a=n
    while a%p==0:a//=p
    assert a==1
    return p


def run_one(moduli,D,delta):
    t=prod(moduli)
    m=t*D
    r=(m-delta)//2
    if r<2:return 0
    e=lcm(*moduli)
    c=m//e
    b=(c-1)//2
    lam=(-1)**(r-1+b)*comb(c-1,b)
    E=list(product(*(range(n) for n in moduli)))
    idx={x:i for i,x in enumerate(E)}
    zero=E[0]
    def add(x,y):return tuple((a+b)%n for a,b,n in zip(x,y,moduli))
    def scale(a,x):return tuple(a*b%n for b,n in zip(x,moduli))
    P=sorted(set(prime_of_prime_power(n) for n in moduli))
    assert delta<min(P) and delta<=D
    steps=[]
    for p in P:
        i=max((i for i,n in enumerate(moduli) if prime_of_prime_power(n)==p),key=lambda i:moduli[i])
        u=tuple(n//p if k==i else 0 for k,n in enumerate(moduli))
        steps.append(u)
    # DP for r-1 indexed selections after deleting one zero-fibre index.
    dp=[[0]*t for _ in range(r)]
    dp[0][0]=1
    used=0
    for x in E:
        for _ in range(D-(x==zero)):
            used+=1
            shifts=[idx[add(y,x)] for y in E]
            for k in range(min(r-1,used),0,-1):
                a=dp[k];brow=dp[k-1]
                for j,v in enumerate(brow):
                    a[shifts[j]]+=v
    f=dp[r-1]
    assert sum(f)==comb(m-1,r-1)
    count=0
    # Translate a checkerboard in the top-exponent p-direction of each
    # primary factor, and verify the integer incidence row at every x.
    for start in E:
        w={}
        for bits in product(range(2),repeat=len(P)):
            y=start
            for bit,u in zip(bits,steps):
                if bit:y=add(y,u)
            w[y]=(-1)**sum(bits)
        assert len(w)==2**len(P)
        if len(P)>=2:
            a=zero
            for y,v in w.items():a=add(a,scale(v,y))
            assert a==zero
        for x in E:
            actual=sum(v*f[idx[scale(r,add(y,scale(-1,x)))]] for y,v in w.items())
            assert actual==lam*w.get(x,0),(moduli,D,delta,start,x,actual,lam*w.get(x,0))
            count+=1
    return count


def main():
    cases=[(3,),(5,),(7,),(9,),(3,3),(3,9),(3,5),(3,3,5),(9,5),(3,7),(5,7)]
    count=rows=0
    for moduli in cases:
        for D in (1,3,5):
            for delta in (1,3):
                if delta>D or delta>=min(prime_of_prime_power(n) for n in moduli):continue
                if D*prod(moduli)-delta<4:continue
                rows+=run_one(moduli,D,delta)
                count+=1
    print('group/fibre/gap cases:',count,'exact integer incidence entries:',rows)


if __name__=='__main__':main()
