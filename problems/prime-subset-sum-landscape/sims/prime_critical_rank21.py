"""Exact Gaussian-Hermite checks for critical growing Toeplitz rank.
Wick pairings of matrix-entry products; c=1 entry covariance.
The analytic CLT and asymptotic determinant proof are not finite tests.
"""
from collections import Counter

def pairings(items):
    if not items:
        yield ()
        return
    a, rest = items[0], items[1:]
    for i,b in enumerate(rest):
        for p in pairings(rest[:i]+rest[i+1:]):
            yield ((a,b),)+p

def wick_poly(lengths):
    n=sum(lengths)
    cyc=[]
    s=0
    for k in lengths:
        cyc.extend([*range(s+1,s+k),s])
        s+=k
    coeff=Counter()
    for p in pairings(tuple(range(n))):
        inv=[0]*n
        for a,b in p:
            inv[a],inv[b]=b,a
        seen=set();loops=0
        for i in range(n):
            if i not in seen:
                loops+=1
                j=i
                while j not in seen:
                    seen.add(j)
                    j=cyc[inv[j]]
        coeff[loops]+=1
    return dict(sorted(coeff.items()))

def main():
    p=wick_poly([3,3]);print('E Tr(H^3)^2 =',p)
    assert p=={1:3,3:12}
    q=wick_poly([4]);print('E Tr(H^4) =',q)
    assert q=={1:1,3:2}
    v=wick_poly([3,3,3,3]);print('E Tr(H^3)^4 =',v)
    assert max(v)==6 and v[6]==3*12**2
    for r in range(1,1001):
        var3=9*r**3+sum((j+1)*(j+2)*(j+3) for j in range(max(0,r-3),r))
        assert var3==12*r**3+3*r
        e4=sum(6*j*j+6*j+3 for j in range(r))
        assert e4==2*r**3+r
    print('PASS 3 Wick polynomials and 2000 exact Hermite identities')

if __name__=='__main__':
    main()
