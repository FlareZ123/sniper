#!/usr/bin/env python3
"""Exact shifted-threshold-Seidel inertia using rational congruences, stdlib only.

Tests ALL 32767 canonical threshold-core words q=2..16 inclusive.
The proof of the unbounded theorem is analytic, in shifted-inertia-agent140.md.
"""
from fractions import Fraction

def multiply(A,B):
    return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]

def transpose(A):
    return [list(col) for col in zip(*A)]

def test(word):
    n=len(word)
    S=[[0 if i==j else 2*word[max(i,j)]-1 for j in range(n)] for i in range(n)]
    # Columns f_i=e_i-e_(i+1) for i<n-1, and f_(n-1)=e_(n-1).
    M=[[int(i==j)-int(i==j+1) if j<n-1 else int(i==n-1)
        for j in range(n)] for i in range(n)]
    T=multiply(multiply(transpose(M),S),M)
    assert all(T[i][j]==(0 if i==j==n-1
                  else -2*(2*word[i+1]-1) if i==j
                  else 2*word[max(i,j)]-1 if abs(i-j)==1
                  else 0)
               for i in range(n) for j in range(n))
    pivots=[]
    for i in range(n):
        p=Fraction(T[i][i]) - (Fraction(T[i][i-1])**2/pivots[-1]
                                if i>0 else 0)
        assert p!=0
        pivots.append(p)
    assert all((p>1 if word[i+1]==0 else p< -1)
               for i,p in enumerate(pivots[:-1]))
    assert pivots[-1]>0
    assert sum(p>0 for p in pivots)==word.count(0)
    assert sum(p<0 for p in pivots)==word.count(1)
    # Unimodular congruence: determinant is product of exact rational pivots.
    determinant=Fraction(1)
    for p in pivots:
        determinant*=p
    assert determinant.denominator==1
    absdet=abs(int(determinant))
    pell=[1,2]
    while len(pell)<=n-2:
        pell.append(2*pell[-1]+pell[-2])
    middle=word[1:-1]
    constant=all(b==middle[0] for b in middle) if middle else True
    alternating=all(middle[j]!=middle[j+1] for j in range(len(middle)-1))
    assert n-1<=absdet<=pell[n-2]
    assert (absdet==n-1)==constant
    assert (absdet==pell[n-2])==alternating
    # Positive 2x2 transfer depends only on the interior symbol-change set.
    # No eigenvalue computation or symbolic factorization is used.
    if middle:
        prior,increment=1,1
        for j in range(len(middle)-1):
            if middle[j]!=middle[j+1]:
                prior,increment=prior+increment,increment+2*prior
            else:
                prior,increment=prior+increment,increment
        assert prior+increment==absdet
    else:
        assert n==2 and absdet==1
    if not constant:
        assert n>=4 and absdet>=3*n-7
        first_or_last_change=(
            sum(middle[j]!=middle[j+1] for j in range(len(middle)-1))==1
            and (middle[0]!=middle[1] or middle[-2]!=middle[-1])
        )
        assert (absdet==3*n-7)==first_or_last_change

def main():
    count=0
    for n in range(2,17):
        for mask in range(1<<(n-2)):
            word=(0,)+tuple((mask>>i)&1 for i in range(n-2))+(1,)
            test(word)
            count+=1
    print('SHIFTED_INERTIA_AND_SHARP_DETERMINANT_PASS',count,'exact rational canonical cores q<=16')

if __name__=='__main__':
    main()
