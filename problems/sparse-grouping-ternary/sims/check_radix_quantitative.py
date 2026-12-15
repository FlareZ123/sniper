"""Exact checks for the large-radix construction; theorem is analytic.
No sampling claim is made for all widths or all lengths. Exhaustive small
instances test the digit/cell mechanism, and deterministic parameter
checks plus prefix evaluation exercise large symbolic witnesses.
"""
from fractions import Fraction as F
from random import Random


def ceil(x):
    return -(-x.numerator // x.denominator)


def params(eta, m):
    assert 0 < eta <= 1 and m >= 1
    K = 2 + ceil(16 / eta)
    A = ceil(16 / eta)
    C = A + 1
    B = m*K + 3
    B += (B % 2 == 0)
    assert B % 2 and B >= m*K+3
    assert F(K+2, K-2) * F(C, A)**6 < 1+eta
    return K, A, C, B


def digit_count(i, B, D):
    ans = 0
    for _ in range(D):
        ans += (i % B) % 2
        i //= B
    return ans


def weight(i, B, D, A, C):
    d = digit_count(i, B, D)
    return A**(2*(D-d))*C**(2*d)


def prefix(h, B, D, A, C):
    """Sum the first h weights, using only O(D) digit levels."""
    N = B**D
    assert 0 <= h <= N
    a, b = A*A, C*C
    Z = ((B+1)//2)*a + ((B-1)//2)*b
    if h == N:
        return Z**D
    ret = 0
    high = 1
    powB, powZ = N, Z**D
    for _ in range(D):
        powB //= B
        powZ //= Z
        digit, h = divmod(h, powB)
        ret += high * (((digit+1)//2)*a+(digit//2)*b)*powZ
        high *= b if digit % 2 else a
    return ret


def block(h, k, B, D, A, C):
    return prefix(h+k, B, D, A, C)-prefix(h, B, D, A, C)


def check_small():
    count = 0
    # Arbitrary radix and mild bias; K small to make full enumeration cheap.
    # Check the sharper exact comparison factor, not just the final eta bound.
    for K, m, A, C, B, D in [(3,2,7,8,9,2),(4,2,9,10,11,2),(3,3,7,8,13,2),(3,1,7,8,7,3)]:
        assert B >= m*K+3 and B%2
        n = B**D
        w = [weight(i,B,D,A,C) for i in range(n)]
        p = [0]
        for v in w: p.append(p[-1]+v)
        assert all(prefix(h,B,D,A,C)==p[h] for h in range(n+1))
        bound = F(K+2,K-2)*F(C,A)**6
        for mp in range(1,m+1):
            for k in range(1,n//mp+1):
                for h in range(n-mp*k+1):
                    masses = [p[h+(i+1)*k]-p[h+i*k] for i in range(mp)]
                    assert max(masses)*bound.denominator <= min(masses)*bound.numerator
                    count += 1
    return count


def depth_exact(B,A,C,delta):
    u,v=(B+1)//2,(B-1)//2
    rho=F((u*A+v*C)**2, B*(u*A*A+v*C*C))
    assert 0 < rho < 1
    assert 1-rho >= F(2,9*(A+1)**2)
    lo,hi=0,1
    while rho**hi > delta**3:
        lo,hi=hi,2*hi
    while hi-lo>1:
        mid=(lo+hi)//2
        if rho**mid <= delta**3: hi=mid
        else: lo=mid
    assert rho**hi <= delta**3
    if hi>1: assert rho**(hi-1)>delta**3
    return hi


def check_large():
    rng=Random(506593)
    count=0
    depths=[]
    for eta in [F(1),F(1,2),F(1,4)]:
        for m in [2,10,100]:
            K,A,C,B=params(eta,m)
            delta=F(1,4)
            Dstar=depth_exact(B,A,C,delta)
            depths.append((eta,m,B,Dstar))
            D=4  # interval estimates hold independently of sparsity depth
            n=B**D
            for _ in range(100):
                mp=rng.randrange(1,m+1)
                k=rng.randrange(1,n//mp+1)
                h=rng.randrange(0,n-mp*k+1)
                masses=[block(h+i*k,k,B,D,A,C) for i in range(mp)]
                r=1+eta
                assert max(masses)*r.denominator < min(masses)*r.numerator
                count+=1
            # Compare cells straddling a carry across any number of leading digits.
            for r in range(D):
                s=D-r; L=B**r
                for _ in range(100):
                    i=rng.randrange(B**s)
                    j=min(B**s-1,i+rng.randrange(B*B))
                    assert abs(digit_count(i,B,s)-digit_count(j,B,s))<=3
                    x,y=block(i*L,L,B,D,A,C),block(j*L,L,B,D,A,C)
                    assert max(x,y)*A**6<=min(x,y)*C**6
    return count,depths


def check_balanced_cover():
    # Exact rounding inequality for the lower-bound subdivision.
    cases=0
    for eta in [F(1),F(1,2),F(1,4),F(1,8)]:
        R=1+eta
        for m in [ceil(64/eta),ceil(128/eta),ceil(1000/eta)]:
            b=(eta*m/32).__floor__()
            assert b>=2
            for n in range(m+1, 2*m+100):
                t=(n+m-1)//m
                l=n//b
                u=F(l,t)
                assert u>=8/eta
                assert R*(1+(2+R)/u)/(1-2/u)<=R*R
                cases+=1
    return cases


if __name__=='__main__':
    print('exhaustive small all-offset groupings:', check_small())
    count,depths=check_large()
    print('deterministic-seed large-grid groupings:',count)
    for eta,m,B,D in depths:
        print(f'eta={eta} m={m} radix={B} exact depth for delta=1/4: {D}')
    print('exact balanced-cover parameter cases:',check_balanced_cover())
    print('PASS')
