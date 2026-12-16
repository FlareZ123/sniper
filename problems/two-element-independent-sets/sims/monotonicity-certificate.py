from itertools import combinations, product
from math import gcd

def signed_ball(A,n):
    vals=[0]
    for a in A: vals += [a,-a,2*a,-2*a]
    for a,b in combinations(A,2):
        vals += [a+b,a-b,-a+b,-a-b]
    return [v%n for v in vals]

def independent4(A,n):
    vals=signed_ball(A,n)
    return len(vals)==len(set(vals))

def levels(n,m):
    assert all(gcd(a,n)==1 for a in range(1,n))
    L=[(1,)]
    counts=[1]
    for size in range(2,m+1):
        L=[A+(a,) for A in L for a in range(A[-1]+1,n//2+1) if independent4(A+(a,),n)]
        counts.append(len(L))
    return counts,L

if __name__=='__main__':
    A=(1,4,11,17,31)
    assert independent4(A,71)
    print('71 witness ball',sorted(signed_ball(A,71)))
    counts,L=levels(73,5)
    print('73 anchored prefix counts:',counts)
    assert counts==[1,31,300,503,0] and not L
    coeffs=[c for c in product(range(-4,5),repeat=5) if 0<sum(map(abs,c))<=4]
    C=0
    for tail in combinations(range(2,37),4):
        a=(1,)+tail
        assert any(sum(x*y for x,y in zip(c,a))%73==0 for c in coeffs)
        C+=1
    print('73 direct coefficient checks:',C)
    for n in (71,73):
        assert independent4((1,4,10,17),n)
    C2=[c for c in product(range(-5,6),repeat=2) if 0<sum(map(abs,c))<=5]
    good=lambda A,n: all(sum(x*y for x,y in zip(c,A))%n for c in C2)
    assert good((1,5),18)
    assert not any(good(A,20) for A in combinations(range(20),2))
    print('t=5: pair at 18, none at 20')
