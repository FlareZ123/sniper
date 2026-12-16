"""Finite affine arrangements with independent hyperplane penalties.
Exact checks over binary additive vector spaces; no theorem relies on tests.
"""
from fractions import Fraction as F
from random import Random
from itertools import product

def rank_cons(rows,n):
    piv={}
    for mask,d in rows:
        while mask:
            j=mask.bit_length()-1
            if j in piv:
                x,y=piv[j];mask^=x;d^=y
            else:
                piv[j]=(mask,d);break
        if not mask and d: return len(piv),False
    return len(piv),True

def poly(rows,n,B):
    a=[F(0)]*(n+1)
    for S in range(1<<len(rows)):
        R=[(x,d) for i,(x,d,p) in enumerate(rows) if S>>i&1]
        rank,ok=rank_cons(R,n)
        if not ok:continue
        c=F((-1)**(len(R)+rank))
        for i,(_,_,p) in enumerate(rows):
            if S>>i&1:c*=F(p,B)
        a[rank]+=c
    return a

def ev(a,q):return sum((-1)**j*x*q**(len(a)-1-j) for j,x in enumerate(a))

def xorform(mask,xs):
    s=0
    for i,x in enumerate(xs):
        if mask>>i&1:s^=x
    return s

def count(n,rows,B,q):
    # F2-coordinate subspace H has one base-B digit per labeled equation.
    b=B**len(rows);Q=b*q
    # Distinguished base-field constants represented in the first high bit.
    good=0
    for xs in product(range(Q),repeat=n):
        for i,(mask,d,p) in enumerate(rows):
            z=xorform(mask,xs)^(d*b)
            if z<b and (z//(B**i))%B<p: break
        else:good+=1
    return good,b

def main():
    rng=Random(99);cases=lc=pt=0;worst=None
    for _ in range(80):
        n=rng.randrange(1,4);m=rng.randrange(1,4);B=2
        rows=[(rng.randrange(1,1<<n),rng.randrange(2),rng.randrange(B+1)) for _ in range(m)]
        a=poly(rows,n,B)
        for q in (2,4):
            N,b=count(n,rows,B,q);assert N==b**n*ev(a,q),(rows,n,a,N,q);pt+=1
        cases+=1
    for _ in range(500):
        n=rng.randrange(1,6);m=rng.randrange(1,10);B=8
        rows=[(rng.randrange(1,1<<n),rng.randrange(2),rng.randrange(B+1)) for _ in range(m)]
        a=poly(rows,n,B);cases+=1
        assert all(x>=0 for x in a) and a[0]==1
        for j in range(1,n):
            assert j*a[j]**2>=(j+1)*a[j-1]*a[j+1],(rows,n,a,j)
            lc+=1
            # Empirical stronger normalization by number of original labels.
            if j<m and a[j-1]*a[j+1]>0:
                gap=j*(m-j)*a[j]**2-(j+1)*(m-j+1)*a[j-1]*a[j+1]
                if gap<0:worst=(rows,n,a,j,gap)
    print(f'PASS: {cases} arrangements, {pt} exact point counts, {lc} factorial-LC inequalities')
    print('ULC order m empirical counterexample:',worst)
if __name__=='__main__':main()
