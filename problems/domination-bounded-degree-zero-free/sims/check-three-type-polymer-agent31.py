"""Exact replay of three-type deletion and weighted queue bound; depth-two formula.
Proof is analytic; these tests check only finite combinatorial identities.
"""
from fractions import Fraction as Q
from itertools import combinations
from random import Random

def bits(mask):
    while mask:
        a=mask&-mask; yield a.bit_length()-1; mask-=a

def neighborhoods(n, mask):
    N=[1<<i for i in range(n)]
    for i,(u,v) in enumerate(combinations(range(n),2)):
        if mask>>i&1: N[u]|=1<<v; N[v]|=1<<u
    return N

def unions(N):
    U=[0]*(1<<len(N))
    for s in range(1,len(U)):
        b=s&-s; U[s]=U[s-b]|N[b.bit_length()-1]
    return U

def connected(s,N2):
    seen=s&-s; todo=seen
    while todo:
        b=todo&-todo; todo-=b
        new=N2[b.bit_length()-1]&s&~seen
        seen|=new; todo|=new
    return seen==s

def verify(N, rng):
    n=len(N); full=(1<<n)-1; U=unions(N); N2=[U[b] for b in N]
    D=max(x.bit_count()-1 for x in N)
    p=[Q(rng.randrange(1,5),40*(D+1)) for _ in N]
    def prod(xs):
        y=Q(1)
        for x in xs: y*=x
        return y
    P=[prod(1+p[u] for u in bits(N[v]^(1<<v))) for v in range(n)]
    assert all(p[v]*(2+P[v])<=Q(1,2) for v in range(n))
    local=[Q(0)]*n; cnt=checks=0
    for s in range(1,1<<n):
        if not connected(s,N2): continue
        support=U[s]; B=support^s
        I=sum(1<<u for u in bits(s) if N[u]&s==N[u]); C=s^I
        assert all(N[u]&B for u in bits(C))
        assert all(not N[u]&B for u in bits(I))
        base=prod(p[u] for u in bits(support))
        for v in bits(support):
            seen=1<<v; queue=[v]
            for u in queue:
                new=N[u]&~seen
                if B>>u&1: new&=s; assert new&C==new
                if I>>u&1: assert new&B==0
                seen|=new; queue.extend(bits(new))
            assert seen==support
            remaining=full&~(B|I|(1<<v))
            for c in bits(C&remaining):
                assert not any(N[w]&remaining==N[w] for w in bits(N[c]&remaining))
            local[v]+=base*2**((B|I)&~(1<<v)).bit_count(); checks+=1
        cnt+=1
    assert all(local[v]<=p[v]*(2+P[v]) for v in range(n))
    return cnt,checks

def depth_formula(m,k):
    n=1+m*(k+1); N=[1<<v for v in range(n)]
    def edge(u,v): N[u]|=1<<v; N[v]|=1<<u
    for i in range(m):
        u=1+i*(k+1); edge(0,u)
        for j in range(1,k+1): edge(u,u+j)
    U=unions(N)
    for t in (Q(-1,5),Q(1,3),Q(-2,3)):
        A=1-t; B=t*(1-t)**k
        expected=(A+B)**m-t*B**m
        direct=sum(t**(n-s.bit_count())*(1-t)**s.bit_count() for s in range(1<<n) if U[s]==(1<<n)-1)
        assert direct==expected

def main():
    rng=Random(3112026); total=polymers=checks=0
    for n in range(1,10):
        m=n*(n-1)//2
        masks=range(1<<m) if n<=5 else [rng.getrandbits(m) for _ in range(100)]
        for mask in masks:
            a,b=verify(neighborhoods(n,mask),rng); total+=1; polymers+=a; checks+=b
    for m in range(1,4):
        for k in range(1,5): depth_formula(m,k)
    print(f'{total} graphs; {polymers} connected center sets; {checks} rooted three-type/deletion checks; 36 exact depth-two formula tests')
if __name__=='__main__': main()
