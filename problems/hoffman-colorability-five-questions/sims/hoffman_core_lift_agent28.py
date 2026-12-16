#!/usr/bin/env python3
"""Exact certificate for a regular Hoffman-colorable graph with a non-Hoffman core."""
from itertools import combinations
R={0,1,3,7};T={5,9,11,12};n=45
A=[[0]*n for _ in range(n)]
for i,j in combinations(range(3),2):
    S=R if j-i==1 else T
    for a in range(15):
        for b in range(15):
            if (b-a)%15 in S:A[15*i+a][15*j+b]=A[15*j+b][15*i+a]=1

def mul(A,B):return [[sum(x*y for x,y in zip(row,col)) for col in zip(*B)] for row in A]
A2=mul(A,A);A3=mul(A2,A)
assert all(A3[i][i]==0 for i in range(n))
assert all(A3[i][j]>0 for i in range(n) for j in range(i+1,n))
# Any homomorphism to a triangle-free target is injective, since identifying
# the endpoints of a length-three walk would yield a closed 3-walk.
D=[[0]*n for _ in range(n)];H=[r[:] for r in A]
for s in range(3):
    a=s;b=15+s;c=(14+s)%15;d=15+(14+s)%15
    assert A[a][d]==0 and A2[a][d]==0
    H[a][d]=H[d][a]=1
    for u,v,sgn in [(a,d,1),(a,b,-1),(b,c,1),(c,d,-1)]:
        assert sgn==1 or A[u][v]
        D[u][v]+=sgn;D[v][u]+=sgn
assert all(sum(D[i][j] for j in range(15*c,15*c+15))==0
           for i in range(n) for c in range(3))
H2=mul(H,H)
assert all(H2[i][j]==0 for i in range(n) for j in range(i+1,n) if H[i][j])
# Bareiss Sylvester pivots (exact leading determinants).
def pd(M):
    B=[r[:] for r in M];p=1
    for k in range(len(B)):
        q=B[k][k]
        if q<=0:return False
        for i in range(k+1,len(B)):
            for j in range(k+1,len(B)):
                x=B[i][j]*q-B[i][k]*B[k][j]
                assert x%p==0
                B[i][j]=x//p
        p=q
    return True

# B=11A+D has support H and constant row sum 44 into other classes.
# B+44I kills the 2 independent color-difference vectors. The 43x43
# principal submatrix obtained by deleting one A and one B vertex is PD;
# hence B+44I is PSD of rank 43 by the Schur complement.
I=[i for i in range(n) if i not in (0,15)]
d=11
W=[[d*A[i][j]+D[i][j] for j in range(n)] for i in range(n)]
assert all((W[i][j]>0)==bool(H[i][j]) for i in range(n) for j in range(n))
M=[[W[i][j]+4*d*(i==j) for j in I] for i in I]
assert pd(M)
assert all(sum(W[i][j] for j in range(15*c,15*c+15))==4*d*(i//15!=c)
           for i in range(n) for c in range(3))
print('PASS: weighted core order 45, epsilon=1/%d, exact PSD rank43, min length-3 walk count=%d' % (d,min(A3[i][j] for i in range(n) for j in range(i+1,n))))
# All other intercolor blocks remain 4-regular. A connected unchanged
# B-C block forces nu=4 and a constant Perron vector on B,C for any
# Hoffman coloring by the displayed classes. A-C is row-regular,
# hence A also constant. Extra A-B edges contradict the equality.
S=set([15]);todo=[15]
while todo:
    i=todo.pop()
    for j in range(15,n):
        if H[i][j] and j not in S:S.add(j);todo.append(j)
assert len(S)==30
assert all(sum(H[i][j] for j in range(30,45))==4 for i in range(30))
assert sum(H[0][j] for j in range(15,30))==5 and sum(H[3][j] for j in range(15,30))==4
print('PASS: unweighted H is triangle-free, 3-colorable, a core, and h(H)<3')
# Explicit 12-cyclic lift: for each i<j of H use offsets 0,...,W[i][j]-1.
# On any nonconstant Fourier character, absolute entry <= min(w,12-w).
assert max(map(max,W))==12
assert max(sum(min(x,12-x) for x in row) for row in W)==10
assert max(map(sum,H))==9
assert all(sum(row)==88 for row in W)
assert all(W[i][j]>=9 for i in range(n) for j in range(n) if A[i][j])
print('PASS: cyclic lift order 540, degree 88, least eigenvalue -44, other-mode norm <= 10; retract H')
