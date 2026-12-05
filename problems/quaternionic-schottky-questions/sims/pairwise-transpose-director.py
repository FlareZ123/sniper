from fractions import Fraction as F
from itertools import combinations

def mat(a,b,c,d): return tuple(map(F,(a,b,c,d)))
def mul(A,B):
    a,b,c,d=A; e,f,g,h=B
    return (a*e+b*g,a*f+b*h,c*e+d*g,c*f+d*h)
def tr(A): return A[0]+A[3]
def det(A): return A[0]*A[3]-A[1]*A[2]
def T(A): return (A[0],A[2],A[1],A[3])
def inv(A):
    a,b,c,d=A; z=det(A)
    return (d/z,-b/z,-c/z,a/z)
def conj(C,A): return mul(mul(C,A),inv(C))
I=mat(1,0,0,1); J=mat(0,1,1,0); S=mat(1,0,0,-1)
u=[F(2)**i for i in range(9)]
M=[S]+[mat(0,x,1/x,0) for x in u]
for A in M:
    assert mul(A,A)==I and tr(A)==0
pairs=triples=0
for i,j in combinations(range(len(M)),2):
    C=J if i else mat(1/u[j-1],0,0,u[j-1])
    assert conj(C,M[i])==T(M[i]) and conj(C,M[j])==T(M[j])
    # A shared eigenline would give tr(S_i S_j)=+/- 2.
    assert abs(tr(mul(M[i],M[j])))!=2
    pairs+=1
for mu in [F(3,2),F(2),F(3),F(4),F(10),F(50),F(100)]:
    a=(mu+1/mu)/2; b=(mu-1/mu)/2
    G=[tuple(a*x+b*y for x,y in zip(I,A)) for A in M]
    assert all(det(A)==1 for A in G)
    for i,j in combinations(range(1,len(M)),2):
        x,y=u[i-1],u[j-1]
        W=mul(mul(G[0],G[i]),G[j]); WT=mul(mul(G[0],T(G[i])),T(G[j]))
        assert det(W)==det(WT)==1
        assert tr(W)==mu*(a*a+b*b*x/y)+(1/mu)*(a*a+b*b*y/x)
        assert tr(WT)-tr(W)==(mu-1/mu)*b*b*(y/x-x/y)>0
        assert tr(WT)>tr(W)>2
        triples+=1
print(f'PASS {pairs} exact pair conjugacies/transversality tests; {triples} exact triple trace tests')
