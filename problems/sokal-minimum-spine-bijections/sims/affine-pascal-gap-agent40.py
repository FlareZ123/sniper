#!/usr/bin/env python3
"""Independent exact Pascal gap and corrected-output checks (diagnostics)."""
from itertools import combinations
from functools import lru_cache
from math import comb

@lru_cache(None)
def bminor(I, J):
    if not I:
        return 1
    if any(i < j for i, j in zip(I, J)):
        return 0
    return sum((-1)**k * comb(I[0], j) * bminor(I[1:], J[:k]+J[k+1:])
               for k, j in enumerate(J) if j <= I[0])

def advance(J, k):
    return J[:k]+(J[k]+1,)+J[k+1:]

def doubled_tangent(I, J):
    return sum((j+2)*bminor(I, advance(J,k)) for k,j in enumerate(J)
               if k+1==len(J) or J[k+1]>j+1) - 2*bminor((0,)+I[1:],J)

def main():
    formulas=0
    for r in range(1,21):
        I=(1,)+tuple(range(3,r+2))
        for k in range(1,r+1):
            J=tuple(j for j in range(r+1) if j!=k)
            E=k*(r+1)*(r-k+1)//2
            A=((r+1)*r-(k-1)*(k-2))//2
            Z=(r*(r-1)-k*(k-1))//2
            assert bminor((0,)+I[1:],J)==E
            assert bminor(I,advance(J,k-1))==A
            if k<r:
                assert bminor(I,advance(J,r-1))==Z
            h=r-k
            assert 2*((k+1)*A+(r+2)*Z-2*E)==(h+1)*(h*h+2*h*k+h+2*k*k-2)
            formulas+=1
    checks=0
    for r in range(1,6):
        for rows in combinations(range(3,10),r-1):
            I=(1,)+rows
            for cols in combinations(range(1,10),r-1):
                J=(0,)+cols
                assert doubled_tangent(I,J)>=0,(I,J,doubled_tangent(I,J))
                checks+=1
    print(f'PASS {formulas} boundary formulas and {checks} exact arbitrary-gap minors')

if __name__=='__main__':
    main()
