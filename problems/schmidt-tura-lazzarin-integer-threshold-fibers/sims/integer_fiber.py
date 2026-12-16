"""Exact threshold-graph integer Perron-root fibers. Python 3 standard library.
Tuple a=(a_1,...,a_c) denotes 0^a_c 1 ... 0^a_1 1, with a_c>=1.
Two independent generators: reverse Perron ratios, forward Schur complements.
"""
from collections import Counter
from itertools import product
import sys


def reverse(k):
    assert k>=1
    K=k*(k+1)
    def walk(P,Q,prefix):
        assert Q>0 and P>=(k+1)*Q and len(prefix)<k
        if P%Q==0:
            yield prefix+(P//Q-k,)
        if k==1 or (k-1)*P<K*Q:return
        m=((k-1)*P-K*Q)//((k-1)*Q)
        for a in range(m+1):
            v=P-a*Q
            yield from walk(K*v,K*Q+v,prefix+(a,))
    yield from walk(K,1,())


def forward(k):
    assert k>=1
    # P/Q=k*1^T(kI-A)^{-1}1 for the already created proper prefix.
    # Its first vertex is isolated; include it in first block's length.
    lim=k*(k-1)//2
    def walk(P,Q,blocks):
        assert Q>0 and 0<=P<=k*k*Q and len(blocks)<k
        rem=k*k*Q-P
        if rem%Q==0:
            a=rem//Q + (not blocks)
            yield (blocks+(a,))[::-1]
        if P>lim*Q:return
        for a in range((lim*Q-P)//Q+1):
            v=P+a*Q
            yield from walk(k*((k+2)*v+k*Q), k*k*Q-v, blocks+(a+(not blocks),))
    yield from walk(1,1,())


def monomial(a):
    c=len(a); n=c+sum(a); e=c*(c-1)//2+sum(i*x for i,x in enumerate(a,1))
    return n,c,e


def independent_eigenvector(k,a):
    # Reconstruct positive eigenvector over exact rationals; check all rows.
    from fractions import Fraction as F
    c=len(a);K=k*(k+1);x=[F(1)];Y=[F(1)]
    for i in range(c-1):
        x.append(x[-1]-a[i]*Y[-1]/K);Y.append(Y[-1]+x[-1])
    assert all(v>0 for v in x) and a[-1]>=1
    for i,v in enumerate(x):
        assert k*v == Y[-1]-v+sum(a[j]*Y[j]/k for j in range(i,c))


def brute(k):
    # All canonical creation words within n<=k^2+1; direct exact LDL test.
    from fractions import Fraction as F
    def accept(bits):
        n=len(bits);L=[[F(0)]*n for _ in range(n)];D=[]
        for i in range(n):
            d=k-sum(L[i][j]**2*D[j] for j in range(i));D.append(d)
            if i==n-1:return d==0
            if d<=0:return False
            for u in range(i+1,n):
                L[u][i]=(-bits[u]-sum(L[u][j]*L[i][j]*D[j] for j in range(i)))/d
        raise AssertionError
    for n in range(2,k*k+2):
        for mid in product((0,1), repeat=n-2):
            bits=(0,)+mid+(1,)
            if accept(bits):
                blocks=[];a=0
                for b in bits:
                    if b:blocks.append(a);a=0
                    else:a+=1
                yield tuple(blocks[::-1])

EXPECTED=[1,2,4,5,10,11,16,45,87,23,83,71,44,690]
if __name__=='__main__':
    Kmax=int(sys.argv[1]) if len(sys.argv)>1 else 10
    for k in range(1,Kmax+1):
        a=set(reverse(k));b=set(forward(k));assert a==b
        assert len(a)==EXPECTED[k-1]
        for t in a:
            independent_eigenvector(k,t)
            n,c,e=monomial(t);assert n<=k*k+1 and c<=k
            assert sum(i*i*t[i-1] for i in range(1,c))<=k*(k+1)*(k-c)
        if k<=3:assert a==set(brute(k))
        cnt=Counter(len(t) for t in a)
        print(k,len(a),[cnt[i] for i in range(1,k+1)],flush=True)
