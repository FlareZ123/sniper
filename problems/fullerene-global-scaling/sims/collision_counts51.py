"""Independent exact transfer of the literal E6 and E8 residue forms.
Uses int64 only for the two block histograms; final convolution is Python int.
Tested moduli up to 27; intermediate sums <= 27**8 < 2**63.
"""
from fractions import Fraction
from math import gcd
import numpy as np


def block_hist(m, rank6=False):
    pairs=np.array([(a,b) for a in range(m) for b in range(m)],dtype=np.int64)
    a,b=pairs.T
    norm=(a*a+a*b+b*b)%m
    rows=np.zeros((m*m,m),dtype=np.int64)
    rows[np.arange(m*m),norm*(2 if rank6 else 1)%m]=1
    rr=np.arange(m)[None,:]
    for i in range(2 if rank6 else 3):
        old=rows;rows=np.empty_like(old)
        for j,(c,d) in enumerate(pairs):
            cross=(a-b)*c+(2*a+b)*d if rank6 and i==0 else a*c+a*d+b*d
            shift=(norm[j]-cross)%m
            rows[j]=old[np.arange(m*m)[:,None],(rr-shift[:,None])%m].sum(axis=0)
    out=[int(v) for v in rows.sum(axis=0)]
    assert sum(out)==m**(6 if rank6 else 8)
    return out


def chi(n): return (0,1,-1)[n%3]


def ramanujan_pp(n,p,j):
    if n%p**j==0:return p**j-p**(j-1)
    if n%p**(j-1)==0:return -p**(j-1)
    return 0


def coeff_pp(n,p,j):
    if p!=3:return Fraction(chi(p)**j*ramanujan_pp(n,p,j),p**(7*j))
    if n%3**(j-1):return Fraction(0)
    return Fraction(chi(n//3**(j-1)),3**(6*j))


def check(p,k):
    m=p**k
    h6,h8=block_hist(m,True),block_hist(m)
    h14=[sum(h6[t]*h8[(r-t)%m] for t in range(m)) for r in range(m)]
    assert sum(h14)==m**14
    for n in range(m):
        want=m**13*(1+sum(coeff_pp(n,p,j) for j in range(1,k+1)))
        assert h14[-n%m]==want,(p,k,n,h14[-n%m],want)
    print(f'p={p} k={k}: all {m} residues agree; total {m**14}; q=0 count {h14[0]}')


if __name__=='__main__':
    for p,k in [(2,1),(2,2),(2,3),(2,4),(3,1),(3,2),(3,3),(5,1),(7,1)]:check(p,k)
