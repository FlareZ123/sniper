from math import comb, prod
from functools import lru_cache

@lru_cache(None)
def compositions(n):
    if n == 0:
        return ((),)
    return tuple((j,)+tail for j in range(1,n+1) for tail in compositions(n-j))

def qfactorial(n,q):
    return prod((q**i-1)//(q-1) for i in range(1,n+1))

def terms(m,q):
    A=qfactorial(m,q); M=m*(m-1)//2
    for p in compositions(m):
        B=sum(j*(j-1)//2 for j in p)
        c=A//prod(qfactorial(j,q) for j in p)
        yield (-1)**(m-len(p))*c*q**B, q**(M-B)

def S(m,q,d):
    return sum(c*comb(n,d) for c,n in terms(m,q))

def T(m,q,d):
    return sum(c*n**d for c,n in terms(m,q))

if __name__=='__main__':
    for m,q,ds in [(3,2,(3,4)),(4,2,(5,))]:
        for d in ds:
            a,b,c=(S(m,q,k) for k in (d-1,d,d+1))
            assert b*b>a*c
            print(m,q,d,(a,b,c),b*b-a*c)
    print('m3 q2 entire row', [S(3,2,d) for d in range(9)])
    print('m4 q2 exceptional bound',6*6*comb(32,5),comb(64,5))
    # Check every index in a finite nontrivial range, and threshold coverage.
    checked=0
    for m,q in [(1,2),(2,2),(2,3),(2,7),(3,2),(3,3),(3,4),(3,5),(4,2),(4,3),(5,2)]:
        N=q**(m*(m-1)//2)
        s=[S(m,q,d) for d in range(N+1)]
        t=[T(m,q,d) for d in range(min(N,50)+1)]
        assert all(x>0 for x in s)
        assert all(s[d]**2>s[d-1]*s[d+1] for d in range(1,N))
        assert all(t[d]**2>=t[d-1]*t[d+1] for d in range(1,len(t)-1))
        checked+=N-1
    print('Strict internal S inequalities checked:',checked)
    # Direct exact geometric representation: recurrence for composition sum
    # agrees with truncated event probability approached from below.
    from fractions import Fraction as F
    for m,q in [(2,2),(3,2),(4,2),(3,3)]:
        A=qfactorial(m,q); N=q**(m*(m-1)//2); Q=F(1,q)
        for d in range(5):
            weights=[(1-Q)*Q**j for j in range(41)]
            a=weights[:]
            for i in range(m-1):
                tails=[sum(a[k:]) for k in range(len(a)+1)]
                a=[weights[j]*tails[max(0,min(len(a),j-d+1))] for j in range(len(a))]
            p=sum(a); exact=F(T(m,q,d),A*N**d)
            assert 0<=exact-p<=m*Q**41
    print('Geometric-event exact truncation enclosures: 20')
