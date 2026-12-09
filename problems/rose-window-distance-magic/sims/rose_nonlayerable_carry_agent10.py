from collections import Counter
import sympy as sp
H=[[[2*(i==j) for j in range(4)] for i in range(4)],[[-1,-1,1,-1],[1,-1,1,1],[-1,-1,-1,1],[1,-1,-1,-1]],[[-1,1,-1,1],[-1,-1,-1,-1],[1,1,-1,-1],[-1,1,1,-1]]]
V=((92,48,54,72),(42,26,50,56));C=(19,2,6,3,2,4)
A=sp.zeros(48,26)
for t,c in enumerate(C):
 s,j=divmod(t,3)
 for k in range(3):
  for i,row in enumerate(H[j]):
   d=sum(a*b for a,b in zip(row,V[s]))//2
   e=1 if i<2 else -1
   for q in (-1,1):
    l=(e*(c+32*k)+q*d+47)%96
    assert l%2==0
    z=l//2;A[z,8+3*t+k]+=e
    for p,x in enumerate(row):A[z,4*s+p]+=q*x
b=sp.Matrix([3*l for l in range(-47,48,2)])
assert A.rank()==26 and A.row_join(b).rank()==27
print("PASS: explicit degree-three residue schedule has no real first-moment lift")
