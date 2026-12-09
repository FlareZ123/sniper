"""Finite exclusion for perfect restricted 4-bases. No third-party deps."""
from math import comb, isqrt, gcd


def order(M):
    return 1+comb(M,2)+comb(M,4)


def prime_divisors(n):
    p=2
    while p*p<=n:
        if n%p==0:
            yield p
            while n%p==0:n//=p
        p+=1 if p==2 else 2
    if n>1:yield n


def roots2(M):
    D=6*M*M-42*M+76;d=isqrt(D)
    if d*d!=D:return []
    return [isqrt(x) for x in [3*M-10+d,3*M-10-d]
            if x>=0 and isqrt(x)**2==x and isqrt(x)%2==M%2]


def zeros(M,p,b):
    return [k for k in range(1,b+1)
            if (4*M**3-12*M*M+32*M+(-6*M*M+6*M-12)*pow(2,k,p)
                +8*M*pow(3,k,p)-6*pow(4,k,p))%p==0]


def main():
    left=[]; parity_reject=0; prime_reject=0
    for M in range(11,400):
        N=order(M)
        if N%2==0 and not roots2(M):
            parity_reject+=1
            continue
        for p in prime_divisors(N):
            if p<=M+1:continue
            z=zeros(M,p,M)
            if not z or (p-1)%gcd(*z):
                prime_reject+=1
                break
        else:left.append(M)
    assert left==[68]
    assert order(68)==816664 and order(68)%37==0
    assert zeros(68,37,35)==[]
    # All nonzero residues have one common count modulo 37. Since M=68,
    # either they all occur once, or at most one occurs 37 times, or all zero.
    # In each case at least 31 entries lie in the zero bin. Four-zero subsets
    # alone exceed the uniform count.
    assert comb(31,4)>order(68)//37
    print('parity exclusions',parity_reject,'prime-moment exclusions',prime_reject,
          'remaining M=68 excluded by C37 zero bin')

if __name__=='__main__':main()
