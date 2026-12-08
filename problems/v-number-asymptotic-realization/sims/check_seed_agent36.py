from itertools import combinations
from fractions import Fraction

def check(n, words):
    F=[tuple(map(int,t)) for t in words.split()]
    E=list(combinations(range(1,n+1),2))
    rows=[[int(e==(b,c))-int(e==(a,c))+int(e==(a,b)) for a,b,c in F] for e in E]
    edges={e:sum(abs(x) for x in row) for e,row in zip(E,rows)}
    assert min(edges.values())>=2
    # The determinant of the minor on edges avoiding vertex 1 is exact.
    A=[[Fraction(x) for x in row] for e,row in zip(E,rows) if 1 not in e]
    assert len(A)==len(F)
    det=Fraction(1)
    for i in range(len(A)):
        k=next(k for k in range(i,len(A)) if A[k][i])
        if i!=k:
            A[i],A[k]=A[k],A[i];det=-det
        p=A[i][i]; det*=p
        for k in range(i+1,len(A)):
            q=A[k][i]/p
            for j in range(i,len(A)):A[k][j]-=q*A[i][j]
    missing=set(combinations(range(1,n+1),3))-set(F)
    assert all(any(t in missing for t in combinations(Q,3)) for Q in combinations(range(1,n+1),4))
    print(n, 'vertices',len(F),'facets',len(missing),'missing triangles','minor determinant',det,'min edge incidence',min(edges.values()))
    return det
assert abs(check(6,'123 124 135 146 156 236 245 256 345 346'))==2
assert abs(check(8,'123 125 128 134 137 146 158 167 235 246 248 267 278 345 367 368 378 457 478 567 568'))==1
