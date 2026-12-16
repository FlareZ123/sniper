"""Exact arithmetic for the bound in generic-rigidity.md. Standard library only."""
from fractions import Fraction
from math import comb

def epsilon(n):
    N = comb(n,2)
    D = [1,0]
    out = Fraction(0)
    for k in range(2,n+1):
        D.append((k-1)*(D[k-1]+D[k-2]))
        M = N-comb(n-k,2)
        m = M-k//2
        if k == 2:
            prob = Fraction(1+n-2+comb(n-2,2), 1<<(n-2))
        else:
            prob = Fraction(1+comb(M,2)+comb(M,4), 1<<((m+1)//2))
        out += comb(n,k)*D[k]*prob
    return out

if __name__ == "__main__":
    vals = [(n,(comb(n,2)+1)*epsilon(n)) for n in range(32,200)]
    assert all(v < 1 for _,v in vals)
    assert 10*200**12 < 2**99
    assert 201**24 < 2*200**24
    assert 201**4 < 2*200**4
    assert 2*200 < 2**49
    n,v=max(vals,key=lambda nv:nv[1])
    print("168 finite n checked; largest (N+1)epsilon at n =",n)
    print("largest bound =",float(v))
    print("analytic tail inequalities: PASS")
