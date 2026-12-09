"""Exact diagnostics for the repeated-common-target midpoint theorem.
Finite checks are not a premise of the general analytic proof.
"""
from collections import Counter
from functools import reduce
from itertools import combinations_with_replacement
from math import gcd, lcm, isqrt
from random import Random


def divisors(n):
    return sorted(d for j in range(1,isqrt(n)+1) if n%j==0
                  for d in ([j] if j*j==n else [j,n//j]))


def regular(C,W):
    a,b=Counter(),Counter()
    for w in W:
        a.update(divisors(w)); b.update(divisors(C-w))
    return all(b[t]>=v for t,v in a.items())


def quotient(C,W,cap):
    p=[1]+[0]*cap
    for w in W:
        for j in range(w,cap+1): p[j]+=p[j-w]
    for w in W:
        for j in range(cap,C-w-1,-1): p[j]-=p[j-C+w]
    return p


def geom_mult(p,w,n):
    if n==0: return [0]*len(p)
    q=p.copy(); L=w*n
    for j in range(w,len(q)):
        q[j]+=q[j-w]
        if j>=L:q[j]-=p[j-L]
    return q


def tail_check(C,E,d,m,V):
    W=(*E,*([d]*m),*V);T=C-d;k=len(E);r=len(V)
    assert all(0<a<C and C%a and T%a==0 for a in E)
    assert all(0<v<C and C%v==0 for v in (d,*V))
    assert regular(C,W)
    degree=len(W)*C-2*sum(W); assert degree>=0
    K=degree//2
    exact=quotient(C,W,degree);assert min(exact)>=0 and exact==exact[::-1]
    assert k<=m or 2*(sum(sorted(E)[:k-m-1])+sum(V))>(k+r-m-2)*C
    out=[0]*(K+1)
    for mask in range(1<<k):
        S=[i for i in range(k) if mask>>i&1]
        D=sum(T-E[i] for i in S)
        if D>K: continue
        p=[0]*(K+1);p[D]=1
        # First min(m,|S|) tail denominators cancel against copies of the d factor.
        paired=set(S[:m]); unpaired=set(S[m:])
        for i,a in enumerate(E):
            if i in paired:p=geom_mult(p,a,T//a)
            elif i in unpaired:p=geom_mult(p,a,K//a+1)
            else:p=geom_mult(p,a,T//a-1)
        for _ in range(m-len(paired)): p=geom_mult(p,d,T//d)
        for v in V:p=geom_mult(p,v,C//v-1)
        for _ in unpaired:
            for j in range(K,d-1,-1): p[j]-=p[j-d]
        assert min(p)>=0
        for i,v in enumerate(p):out[i]+=v
    assert out==exact[:K+1]
    return degree+1,K+1


def generated(N=120):
    # Select cores directly rather than enumerate irrelevant full divisor multisets.
    for C in range(3,N+1):
        ds=[d for d in divisors(C) if d*2<C]
        for d in ds:
            T=C-d;es=[a for a in divisors(T) if C%a and 2*a<C]
            for k in range(2,5):
                for E in combinations_with_replacement(es,k):
                    h=reduce(gcd,E)
                    if C%h==0: V=()
                    else:
                        V=tuple(v for v in ds if (C-v)%h==0)
                        if not V:continue
                        # Keep just one extra target, smallest possible weight.
                        V=(V[0],)
                    yield C,E,d,k-1,V


def examples(N=350):
    for C in range(3,N+1):
        ds=[d for d in divisors(C) if d*2<C]
        for d in ds:
            T=C-d;es=[a for a in divisors(T) if C%a and 2*a<C]
            for E in combinations_with_replacement(es,3):
                h=reduce(gcd,E)
                if C%h==0:continue
                for v in ds:
                    if v>=d or (C-v)%h:continue
                    if lcm(*E)!=T:continue
                    # The repeated common target class does not require C2 failure.
                    yield C,E,d,2,(v,)


def main():
    counts=Counter();sample=[];rng=Random(20261204)
    # Exhaustively verify cyclotomic extraction, then take deterministic exact replay sample.
    for C,E,d,m,V in generated():
        assert regular(C,(*E,*([d]*m),*V));counts['regular cores']+=1
        if rng.randrange(200)==0:sample.append((C,E,d,m,V))
    for row in examples():
        counts['primitive with v<d']+=1
        if len(sample)<150:sample.append(row)
    # Non-C2 primitive and higher-dimensional examples can be independently added here.
    sample += [(483,(30,48,80),3,2,(161,)),(87,(12,28,42),3,2,(1,)),
               (87,(12,28,42,12,12,12),3,5,(1,)),(842,(3,40,70,168),2,2,())]
    for C,E,d,m,V in sample:
        assert all(C%a and (C-d)%a==0 for a in E) and regular(C,(*E,*([d]*m),*V))
        a,b=tail_check(C,E,d,m,V);counts['replays']+=1;counts['coefficients']+=a;counts['midpoint coefficients']+=b
    # Verify that the new examples really fail C2 on the claimed subset.
    for C,E,W in [(87,(12,28,42),(12,28,42,3,3,1)),
                  (842,(40,70,168),(3,40,70,168,2,2))]:
        p=bytearray(C+1);p[0]=1
        for a in E:
            for i in range(a,C+1):p[i]|=p[i-a]
        represented=[C-w for w in W if p[C-w]]
        assert len(represented)==len(E)-1
        print('C2 failure',C,E,'represented labels',represented)
    print(dict(counts));print('PASS')

if __name__=='__main__':main()
