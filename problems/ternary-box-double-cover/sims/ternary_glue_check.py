from itertools import product, combinations
from fractions import Fraction

def glue(T, R):
    t, r = T[0], R[0]
    return [s+r for s in T[1:]] + [t+s for s in R[1:]]

def check(T):
    j=len(T[0]); S=len(T)
    U=set()
    for x in product(range(3),repeat=j):
        n=sum(all(a!=b for a,b in zip(x,t)) for t in T)
        assert n in (0,2)
        if n: U.add(x)
    L=sum(all(x[:i]+(a,)+x[i:] in U for a in range(3))
          for i in range(j) for x in product(range(3),repeat=j-1))
    q=sum(Fraction(h,2**h) for t,s in combinations(T,2)
          for h in [sum(a!=b for a,b in zip(t,s))])
    assert 3*Fraction(L,2**j)==q
    bound=2**j-Fraction(S,2)-Fraction(L,2**j)
    assert len(U)==S*2**(j-1)
    print(j,S,len(U),L, -(-bound.numerator//bound.denominator))
    return L

if __name__=='__main__':
    T=[(1,1,2),(0,0,2),(2,0,1),(1,2,1),(2,1,0),(0,2,0)]
    assert check(T)==18
    assert check(glue(T,T))==288
