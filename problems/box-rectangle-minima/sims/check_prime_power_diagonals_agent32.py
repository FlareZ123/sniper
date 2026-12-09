"""Finite diagnostics of the character constructions; theorem is algebraic."""
from itertools import product,combinations
from math import comb
from check_all_width_7_10_agent32 import lower

def count(X):
    return sum(comb(sum(x==y==c for x,y in zip(X[i],X[j])),2)
               for i,j in combinations(range(len(X)),2) for c in (-1,1))

# p, degree d, low-to-high coefficients of monic irreducible polynomial.
fields=[(p,1,(0,)) for p in (3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61)] + [(3,2,(1,0)),(5,2,(2,0)),(7,2,(1,0)),(3,3,(2,2,0)),(5,3,(1,1,0))]

def check(p,d,f):
    q=p**d
    # Degree 2 or 3: absence of roots implies irreducibility.
    if d>1:
        assert all((x**d+sum(v*x**i for i,v in enumerate(f)))%p for x in range(p))
    digits=[tuple(x//p**i%p for i in range(d)) for x in range(q)]
    def add(a,b):
        return sum(((x+y)%p)*p**i for i,(x,y) in enumerate(zip(digits[a],digits[b])))
    def neg(a):
        return sum((-x%p)*p**i for i,x in enumerate(digits[a]))
    def mul(a,b):
        c=[0]*(2*d-1)
        for i,j in product(range(d),repeat=2):
            c[i+j]+=digits[a][i]*digits[b][j]
        for i in range(2*d-2,d-1,-1):
            for j in range(d):
                c[i-d+j]-=c[i]*f[j]
        return sum(c[i]%p*p**i for i in range(d))
    sq={mul(a,a) for a in range(1,q)}
    assert len(sq)==(q-1)//2 and 0 not in sq
    chi=lambda a:0 if a==0 else 1 if a in sq else -1
    eps=[1]+[chi(i) for i in range(1,q)]
    X=[[eps[i] if i==j else chi(add(j,neg(i))) for j in range(q)] for i in range(q)]
    Y=X[1:]
    Z=[r+[-eps[i]] for i,r in enumerate(X)]
    s=lambda x:chi(add(x,1)) or 1
    A=[[s(mul(i,j)) for j in range(1,q)] for i in range(1,q)]
    matrices=[X,Y,Z,A,A[1:]]
    if q%4==1:
        matrices.append([r[1:] for r in Y])
    for M in matrices:
        a,b=len(M),len(M[0])
        assert all(abs(sum(M[i][j] for i in range(a)))<=a%2 for j in range(b))
        assert count(M)==lower(a,b)==max(lower(a,b),lower(b,a)),(q,a,b,count(M),lower(a,b),lower(b,a))
    return len(matrices)

if __name__=='__main__':
    print(sum(check(*f) for f in fields),'finite character-construction replays PASS')
