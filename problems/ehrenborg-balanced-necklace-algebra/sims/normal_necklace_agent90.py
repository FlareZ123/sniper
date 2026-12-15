from itertools import combinations
from collections import Counter
from math import comb

def pmul(a,b):
    z=0
    while b:
        if b&1:z^=a
        a<<=1;b>>=1
    return z

def pdivmod(a,b):
    q=0
    while a and a.bit_length()>=b.bit_length():
        s=a.bit_length()-b.bit_length();q^=1<<s;a^=b<<s
    return q,a

def gcd(a,b):
    while b:a,b=b,pdivmod(a,b)[1]
    return a

def irreducible(f,m):
    z=2
    for k in range(1,m+1):
        z=pdivmod(pmul(z,z),f)[1]
        if k<=m//2 and gcd(z^2,f)!=1:return False
    return z==2

def modulus(m):
    return next(f for f in range((1<<m)|1,1<<(m+1),2) if irreducible(f,m))

def rank(xs):
    basis={}
    for x in xs:
        while x:
            j=x.bit_length()-1
            if j in basis:x^=basis[j]
            else:basis[j]=x;break
    return len(basis)

def normal_basis(m,f):
    for b in range(1,1<<m):
        xs=[b]
        for _ in range(m-1):xs.append(pdivmod(pmul(xs[-1],xs[-1]),f)[1])
        if rank(xs)==m:return xs
    raise AssertionError('no normal element')

def mobius(n):
    s=1;p=2
    while p*p<=n:
        if n%p==0:
            n//=p;s=-s
            if n%p==0:return 0
        p+=1
    return -s if n>1 else s

def degree_counts(d):
    return {2*e:sum(mobius(e//h)*comb(2*h,h) for h in range(1,e+1) if e%h==0)//(2*e) for e in range(1,d+1) if d%e==0}

def balanced_factors(d):
    m=2*d;f=modulus(m);bs=normal_basis(m,f)
    def mul(a,b):return pdivmod(pmul(a,b),f)[1]
    def square(a):return mul(a,a)
    roots=set()
    for S in combinations(bs,d):
        x=0
        for y in S:x^=y
        roots.add(x)
    assert len(roots)==comb(2*d,d)
    counts=Counter();P=1
    while roots:
        a=min(roots);orb=[a];b=square(a)
        while b!=a:orb.append(b);b=square(b)
        assert set(orb)<=roots;roots.difference_update(orb)
        coeff=[1]
        for b in orb:
            co=[0]*(len(coeff)+1)
            for i,c in enumerate(coeff):co[i]^=mul(b,c);co[i+1]^=c
            coeff=co
        assert all(c in (0,1) for c in coeff)
        g=sum(c<<i for i,c in enumerate(coeff))
        assert irreducible(g,len(orb))
        counts[len(orb)]+=1;P=pmul(P,g)
    assert dict(counts)==degree_counts(d)
    return f,bs[0],P,dict(counts)

def determinant_poly(A):
    # Fraction-free Bareiss over F2[x]. Row swaps do not change sign in F2.
    A=[row[:] for row in A];n=len(A);prev=1
    for k in range(n-1):
        if not A[k][k]:
            j=next((i for i in range(k+1,n) if A[i][k]),None)
            if j is None:return 0
            A[j],A[k]=A[k],A[j]
        piv=A[k][k]
        for i in range(k+1,n):
            for j in range(k+1,n):
                q,r=pdivmod(pmul(A[i][j],piv)^pmul(A[i][k],A[k][j]),prev)
                assert r==0
                A[i][j]=q
            A[i][k]=0
        prev=piv
    return A[-1][-1]

def compound_charpoly(d,f,b):
    m=2*d;subs=list(combinations(range(m),d));idx={S:i for i,S in enumerate(subs)}
    mul_cols=[pdivmod(b<<i,f)[1] for i in range(m)]
    A=[[0]*len(subs) for _ in subs]
    for j,S in enumerate(subs):
        for i in S:
            R=set(S)-{i};col=mul_cols[i]
            for k in range(m):
                if col>>k&1 and k not in R:
                    A[idx[tuple(sorted(R|{k}))]][j]^=1
        A[j][j]^=2
    return determinant_poly(A)

if __name__=='__main__':
    for d in range(1,9):
        f,b,P,C=balanced_factors(d)
        if d<=4:assert compound_charpoly(d,f,b)==P
        print(d,hex(f),hex(b),C,'degree',P.bit_length()-1,flush=True)
