"""Finite diagnostics for the single-scalar odd-modulus construction.
The proof handles every prime power and all finite abelian groups; these
checks independently test the explicit arithmetic and Walsh ingredients.
Run from sims/: python3 test_single_scalar_odd43.py
"""
from itertools import product
from math import gcd, prod
from random import Random
from test_metabelian_odd_spectrum52 import incidence, rank, phi


def step(s,t,h,p,k):
    m=p**k
    if s%p==0:
        v,u=step(t,s,h,p,k)
        return u,v
    v=next(r for r in range(1,p) if r not in (t%p,h*pow(s,-1,m)%p))
    u=h*pow(v,-1,m)%m
    assert u*v%m==h and (u-s)%p and (v-t)%p and v%p
    return u,v


def two_factor(goal,p,k):
    s=[1];t=[1]
    for h in goal[1:]:
        u,v=step(s[-1],t[-1],h,p,k)
        s.append(u);t.append(v)
    m=p**k
    for a in (s,t):
        assert all((a[j]-a[j-1])%p for j in range(1,len(a)))
    assert [u*v%m for u,v in zip(s,t)]==goal
    return s,t


def ternary_two(goal):
    a=len(goal)-1
    seq=[]
    for parity in (0,1):
        s=[1]
        for j in range(1,a+1):
            zero=goal[j]==0 and j%2==parity
            s.append(next(r for r in range(3) if r!=s[-1] and (r==0)==zero))
        seq.append(s)
    s,t=seq
    b=[0]+[int(goal[j]!=0 and s[j]*t[j]%3!=goal[j]) for j in range(1,a+1)]
    dif=[(b[j]-b[j-1])%2 for j in range(1,a+1)]+[0]
    eps=[(dif[j]-dif[j+1])%2 for j in range(a)]
    assert [(s[j]*t[j]*(-1)**sum(eps[k-1]*min(j,k) for k in range(1,a+1)))%3 for j in range(a+1)]==goal
    return s,t,eps


def transition_checks():
    checks=0
    for p,k in [(5,1),(7,1),(5,2),(7,2)]:
        m=p**k
        for s,t,h in product(range(m),repeat=3):
            if s%p or t%p:
                u,v=step(s,t,h,p,k)
                assert u*v%m==h and (u-s)%p and (v-t)%p and (u%p or v%p)
                checks+=1
    rng=Random(43)
    for p,k in [(5,3),(7,4),(11,2),(13,3),(17,1)]:
        for _ in range(1000):
            two_factor([1]+[rng.randrange(p**k) for _ in range(12)],p,k)
            checks+=12
    return checks


def ternary_checks():
    n=0
    for a in range(1,11):
        for g in product(range(3),repeat=a):
            ternary_two([1]+list(g))
            n+=1
    return n


def sign_vectors(mods,M,rng):
    orders,I=incidence(mods)
    n=len(orders);levels=sorted(set(orders));a=len(levels)
    w=[1]+[rng.choice([x for x in range(M) if gcd(x,M)==1]) for _ in range(n-1)]
    # Enumerate image of I over F2 (rather than 2^n repetitions).
    masks={0}
    for col in zip(*I):
        mask=sum(x<<i for i,x in enumerate(col))
        masks |= {v^mask for v in masks}
    vecs=[]
    for f in masks:
        vecs.append(tuple(sum(w[i]*(-1 if f>>i&1 else 1) for i,d in enumerate(orders) if d==j)%M for j in levels))
    assert all(tuple(-x%M for x in v) in vecs for v in vecs)
    for p in (3,5,7,11):
        if M%p==0:
            assert rank(vecs,p)==a
    # Direct Walsh recovery of every basis vector, multiplicities handled
    # by summing over the distinct image of I (kernel factors cancel).
    for j in levels:
        i=orders.index(j)
        result=[sum((-1 if f>>i&1 else 1)*v[k] for f,v in zip(masks,vecs))%M for k in range(a)]
        assert result==[(len(masks)*w[i])%M if d==j else 0 for d in levels]
    return len(masks)


def weighted_checks():
    rng=Random(3143); n=0
    for mods in [(),(2,),(2,2),(2,2,2),(4,),(4,2),(4,4),(8,),(8,2)]:
        for M in [3,5,7,9,15,25,35,45,105]:
            for _ in range(5):
                n+=sign_vectors(mods,M,rng)
    return n


def padding_checks():
    for M in range(3,300,2):
        for n in range(M-1,4*M):
            a,b=(n//2,0) if n%2==0 else ((n-M)//2,1)
            assert a>=0 and 2*a+M*b==n
    return sum(3*M+1 for M in range(3,300,2))

if __name__=='__main__':
    print('prime-power transitions:',transition_checks())
    print('ternary target sequences:',ternary_checks())
    print('weighted Walsh masks checked:',weighted_checks())
    print('padding:',padding_checks())
