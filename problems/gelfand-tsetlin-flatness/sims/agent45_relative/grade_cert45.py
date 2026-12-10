#!/usr/bin/env python3
"""Small exact graded fixed-space upper certificates, characteristic three."""
from collections import Counter
from fractions import Fraction
from math import prod
from graded12 import steps

# Each tuple lists the 1-based JM coordinates multiplied in one monomial.
L=[(3,), (7,), (8,), (10,), (11,), (12,)]
Q=[(3,10), (3,11), (7,10), (7,11), (7,12), (8,10), (8,11)]
Q2=[(3,10),(3,11),(3,13),(7,10),(7,11),(7,12),(7,13),
    (8,10),(8,11),(8,13),(10,13),(11,13),(12,13),(13,13)]
C=[(3,10,13),(3,11,13),(3,13,13),(7,10,13),(7,11,13),
   (7,12,13),(7,13,13),(8,10,13),(8,11,13),(8,13,13),
   (10,13,13),(11,13,13),(12,13,13)]
D=[(i,j,13,13) for i,j in Q]
CASES=[('012012010210',[()]+L+Q,[1,6,7],[1,13,6]),
       ('0120120102101',[()]+L+[Q[i] for i in [0,1,2,3,5]],[1,6,5],[1,14,3]),
       ('0120120102102',[()]+L+[(13,)]+Q2+C+D,[1,7,14,13,7],[1,19,25,19,6])]

def paths(word):
    s=[((),(),0)]
    for r in map(int,word):
        s=[(t,pt+((c-r)//3,),d+delta) for sh,pt,d in s
           for t,c,x,delta in steps(sh,3) if x==r]
    return sorted(s,key=lambda a:a[1])

def inverse(A):
    n=len(A);a=[list(map(Fraction,row))+[Fraction(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        j=next(j for j in range(i,n) if a[j][i]);a[i],a[j]=a[j],a[i]
        v=a[i][i];a[i]=[x/v for x in a[i]]
        for j in range(n):
            if i==j:continue
            v=a[j][i]
            if v:a[j]=[x-v*y for x,y in zip(a[j],a[i])]
    assert all(a[i][j]==(i==j) for i in range(n) for j in range(n))
    return [row[n:] for row in a]

def verify(word,mon,h_expected,H_expected):
    s=paths(word);n=len(s);assert n==len(mon)
    pts=[t[1] for t in s];assert len(set(pts))==n
    # Centering subtracts a multiple of 3 times the identity, so each
    # variable has exactly the same class as the KLR dot in O/3O.
    Y=[[3*(b-c) for b,c in zip(pt,pts[0])] for pt in pts]
    A=[[prod(y[j-1] for j in ids) for ids in mon] for y in Y]
    B=inverse(A)
    # Each column A[:,k] is in O. Invertibility and all the following
    # p-integral multiplication matrices prove they are a basis of O.
    checks=0
    for j in range(len(word)):
        for i in range(n):
            for k in range(n):
                x=sum(B[i][l]*Y[l][j]*A[l][k] for l in range(n))
                assert x.denominator%3,(word,j,i,k,x)
                checks+=1
    h=[sum(len(ids)==d for ids in mon) for d in range(max(map(len,mon))+1)]
    assert h==h_expected
    # Inversion fixes JM polynomials. On the graded cellular basis it
    # interchanges the two tableau indices, retaining their total degree.
    H=Counter()
    for i,(sh,_,d) in enumerate(s):
        for t,_,e in s[i:]:
            if sh==t and d+e>0 and (d+e)%2==0:H[(d+e)//2]+=1
    H[0]=1
    H=[H[d] for d in range(max(len(h),max(H)+1))]
    assert H==H_expected
    upper=sum(min(h[d],H[d]) for d in range(len(h)))
    print(word,'points',n,'basis profile',h,'fixed dimensions',H,
          'closure coefficients',checks,'upper',upper)
    return n-upper

if __name__=='__main__':
    deficits=[verify(*case) for case in CASES]
    assert deficits==[1,2,1]
    print('With sign-twist partners, delta_12 >= 2 and delta_13 >= 6.')
