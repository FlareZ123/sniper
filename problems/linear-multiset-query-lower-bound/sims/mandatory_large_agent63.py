#!/usr/bin/env python3
"""Exact diagnostics for large individually mandatory substring-composition sizes.
The proofs are analytic; only the Python standard library is needed.
"""
from collections import Counter
from math import gcd,isqrt


def intervals(w):
    p=[0]
    for c in w:p.append(p[-1]+c)
    return [Counter(p[i+s]-p[i] for i in range(len(w)+1-s)) for s in range(len(w)+1)]


def differing_sizes(w,v):
    assert len(w)==len(v)
    return [s for s,(a,b) in enumerate(zip(intervals(w),intervals(v))) if a!=b]


def construct_single(a,b,s):
    """One reflected transposition, n=2a+b-1; requires gcd(a,b)=1."""
    n=2*a+b-1;L=a+b;t=s-2
    assert a>=2 and b>=3 and b%2==1 and gcd(a,b)==1
    assert n//2<s<=L-1 and (2*s-a)%b==0
    W=[None]*L;W[t]=1;i=t
    for _ in range(L-1):
        W[(i+a)%L]=W[i]-int(i==t)+int(i==t+1)
        i=(i+a)%L
    assert set(W)=={0,1}
    assert [W[i]-W[(i+a)%L] for i in range(L)]==[int(i==t)-int(i==t+1) for i in range(L)]
    U,Q=W[:a],W[a:]
    assert U[-1]==Q[-1]==Q[-2] and Q[:-2]==Q[:-2][::-1]
    A=[U[-1]]+U[:-2];B=U[:-1];V=Q[:-1]
    w=A[::-1]+[1]+V+[0]+B
    v=A[::-1]+[0]+V+[1]+B
    assert len(w)==len(v)==n
    return w,v


def construct_double(n,d,t):
    """Two adjacent transpositions at reflected cuts; n even, s=(2t+1)d."""
    assert d>=2 and t>=1 and n%2==0 and n>=4*t*d+2
    s=(2*t+1)*d;L=(n-(4*t*d+2))//2
    # Arbitrary padding W and block B; nonconstant choices stress monomial identities.
    W=[(i//2)%2 for i in range(L)];B=[(i+1)%2 for i in range(d-2)]
    U=W[:];RR=W[:]
    for j in range(2*t-1):
        if j%2==0:
            a=j//2%2;U.extend([a,1-a]+B);RR.extend([1-a,a]+B)
        else:
            U.extend([0,1]+B);RR.extend([0,1]+B)
    # g=y-x, F=P(RR)-P(U)=g*M*sum(-A)^j.
    # F_V=P(V^R)-P(V)=(-1)^t g*N.
    a=t%2;V=B+[a,1-a]+B[::-1]
    R=RR[::-1]
    w=U+[0,1]+V+[0,1]+R
    v=U+[1,0]+V+[1,0]+R
    assert len(w)==len(v)==n
    return w,v


def least_prime(x):
    for q in range(2,isqrt(x)+1):
        if x%q==0:return q
    return x


def predicted_single(n,s):
    p=n+1
    if not n//2<s<=n-2:return False
    q=least_prime(4*s-p)
    return 2*(q-2)*s<=(q-1)*p-2*q


def construct_arithmetic_single(n,s):
    assert predicted_single(n,s)
    p=n+1;q=least_prime(4*s-p);b=(4*s-p)//q;a=(p-b)//2
    return construct_single(a,b,s)


def predicted_double(n,s):
    u=s
    while u%2==0:u//=2
    if u==1:return False
    q=least_prime(u);d=s//q
    return d>=2 and n>=2*(q-1)*d+2


def small_witness(n,s):
    r=n//2
    if s==r:
        A={r,2*r-1};B={r-1,2*r-1}
    else:
        A={r-s,r,r+s};B={r-s,r-1,r+s}
    return [int(i in A) for i in range(n)],[int(i in B) for i in range(n)]


def main():
    singles=doubles=arithmetic=small=0
    for n in range(6,122,2):
        for a in range(2,n//2):
            b=n+1-2*a
            if gcd(a,b)!=1:continue
            for s in range(n//2+1,a+b):
                if (2*s-a)%b:continue
                w,v=construct_single(a,b,s)
                assert differing_sizes(w,v)==[s],(n,a,b,s)
                singles+=1
        for t in range(1,(n-2)//8+1):
            for d in range(2,(n-2)//(4*t)+1):
                s=(2*t+1)*d;w,v=construct_double(n,d,t)
                assert differing_sizes(w,v)==[s],(n,d,t)
                doubles+=1
        if least_prime(n+1)==n+1:
            for s in range(n//2+1,n-1):
                possible=any(gcd(a,n+1-2*a)==1 and (2*s-a)%(n+1-2*a)==0 and s<=n-a for a in range(2,n//2))
                assert possible==predicted_single(n,s),(n,s)
                if possible:
                    w,v=construct_arithmetic_single(n,s);assert differing_sizes(w,v)==[s];arithmetic+=1
                if predicted_double(n,s):
                    u=s
                    while u%2==0:u//=2
                    q=least_prime(u);w,v=construct_double(n,s//q,(q-1)//2);assert differing_sizes(w,v)==[s]
            for s in range(2,n//2+1):
                w,v=small_witness(n,s);assert differing_sizes(w,v)==[s];small+=1
    # Exhaustive high-size one-reflected-transposition classification for small primes.
    exact=0
    for n in (6,10,12,16):
        actual=set()
        for w0 in range(1<<n):
            w=[w0>>i&1 for i in range(n)];base=intervals(w)
            for a in range(1,n//2+1):
                if w[a-1]==w[n-a]:continue
                v=w[:];v[a-1],v[n-a]=v[n-a],v[a-1]
                diff=[s for s,(h,j) in enumerate(zip(base,intervals(v))) if h!=j]
                if len(diff)==1 and diff[0]>n//2:actual.add(diff[0])
                exact+=1
        pred={s for s in range(n//2+1,n-1) if predicted_single(n,s)}
        assert actual==pred,(n,actual,pred)
    print(f'PASS {singles} single-swap constructions; {doubles} double-adjacent constructions; {arithmetic} arithmetic prime witnesses; {small} small witnesses; {exact} exhaustive single-swap pairs.')

if __name__=='__main__':main()
