"""Exact filters for A58 Theorems A--C on A75's exhaustive fixed-r rows.
Run from sims/ with the dependencies of check_even_folding75.py installed.
The r=12 exceptional infinite family is explicitly retained.
"""
from fractions import Fraction
from check_even_folding75 import cases


def prime_powers(n):
    p = 2
    while p*p <= n:
        v = 0
        while n % p == 0:
            n //= p
            v += 1
        if v:
            yield p, v
        p += 1
    if n > 1:
        yield n, 1


def classify(row):
    r,s,x,d,k,ell,n,alpha,beta = row
    f = ell-r
    if f == 0:
        return False,False,False
    e = s*f-r
    if e < 0 or f*(e+1) < r*(r-1):
        return False,False,False
    delta = 2*x+s-1
    den = Fraction(n*x,delta).denominator
    pv = list(prime_powers(r))
    # The unramified-prime exception (halved Foster) has f=0.
    reg = all(delta % p == 0 and (p-1) % den == 0 for p,v in pv)
    sol = all((p**v-1) % den == 0 and not (p==2 and v==1 and delta%2) for p,v in pv)
    if reg:
        assert all(d % p == 0 for p,v in pv)
        assert any(v>1 for p,v in pv)
    return True,reg,sol


def main():
    residuals = [[],[],[]]
    for r in range(2,101):
        rows,exception = cases(r)
        cc = [classify(row) for row in rows]
        for i,col in enumerate(residuals):
            if exception or any(c[i] for c in cc):
                col.append(r)
        if r in (30,42,60,100):
            print(r,*residuals,sep='\n')
    assert residuals[0] == [10,12,14,22,26,28,30,34,38,40,44,45,46,48,51,54,56,58,60,62,70,74,78,80,84,86,88,90,92,94,99,100]
    assert residuals[1] == [12,28,40,44,45,60,80,92,99]
    assert residuals[2] == [12,28,40,44,45,48,51,60,80,88,92,99,100]
    print("PASS")

if __name__ == "__main__":
    main()
