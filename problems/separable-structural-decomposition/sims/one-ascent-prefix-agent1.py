"""Exact coefficient replay of the one-ascent skew-prefix family.
Uses only the standard library. The recurrence follows the greedy skew-block
proof; direct enumeration uses canonical binary separable decompositions.
"""
from functools import lru_cache
from itertools import combinations
from fractions import Fraction

N=9

def zero():return [0]*(N+1)
def add(a,b):return [u+v for u,v in zip(a,b)]
def sub(a,b):return [u-v for u,v in zip(a,b)]
def mul(a,b):return [sum(a[i]*b[j-i] for i in range(j+1)) for j in range(N+1)]
def inv(a):
    assert a[0]==1
    b=[1]
    for n in range(1,N+1):b.append(-sum(a[i]*b[n-i] for i in range(1,n+1)))
    return b
one=[1]+[0]*N;x=[0,1]+[0]*(N-1)


def bound_decreasing(kmax):
    # J_k: skew-indecomposable separables with longest decreasing subsequence < k.
    J=[None,zero()];delta=[None]
    for k in range(2,kmax+1):
        # Skew-decomp: sequence of >=2 blocks; their exact LDS sums to <= k-1.
        seq=[one]+[zero() for _ in range(k-1)]
        for l in range(1,k):
            for i in range(1,min(l,k-2)+1):seq[l]=add(seq[l],mul(delta[i],seq[l-i]))
        B=zero()
        for l in range(1,k):B=add(B,sub(seq[l],delta[l] if l<len(delta) else zero()))
        I=add(x,B)
        J.append(add(x,mul(mul(I,I),inv(sub(one,I)))))
        delta.append(sub(J[k],J[k-1]))
    return J,delta


def prefix_family(amax):
    J,delta=bound_decreasing(amax+1)
    H=[inv(sub(one,x))]
    for a in range(1,amax+1):
        A=one[:]
        for k in range(1,a):A=add(A,mul(mul(sub(one,x),delta[k]),sub(H[a-k],H[0])))
        # I^2-AI+A-(1-x)=0; the linear coefficient is -1 at x=0.
        I=zero()
        for n in range(1,N+1):
            I[n]=sum(I[j]*I[n-j] for j in range(1,n))-sum(A[j]*I[n-j] for j in range(1,n+1))+A[n]+(n==1)
        H.append(inv(sub(one,I)))
    return H


def sign(p):
    n=len(p)
    if n==1:return -1
    if any(max(p[:i])==i for i in range(1,n)):return 0
    if any(min(p[:i])==n-i+1 for i in range(1,n)):return 1
    raise AssertionError(p)

@lru_cache(None)
def sep(n):
    if n==1:return ((1,),)
    out=[]
    for k in range(1,n):
        for a in sep(k):
            s=sign(a)
            for b in sep(n-k):
                if s!=0:out.append(a+tuple(v+k for v in b))
                if s!=1:out.append(tuple(v+n-k for v in a)+b)
    assert len(out)==len(set(out))
    return tuple(out)


def contains(p,q):
    # Compare all pairwise relations, independent of the recurrence.
    m=len(q)
    return any(all((u[i]<u[j])==(q[i]<q[j]) for i in range(m) for j in range(i+1,m)) for u in combinations(p,m))


def run():
    amax=6
    H=prefix_family(amax)
    checks=0
    for n in range(1,N+1):
        counts=[0]*(amax+1)
        pats=[tuple(range(a+2,2,-1))+(1,2) for a in range(amax+1)]
        for p in sep(n):
            for a,q in enumerate(pats):counts[a]+=not contains(p,q)
        assert counts==[h[n] for h in H],(n,counts,[h[n] for h in H])
        checks+=len(counts)
        print(n,len(sep(n)),counts,flush=True)
    print('coefficient checks',checks)

if __name__=='__main__':run()
