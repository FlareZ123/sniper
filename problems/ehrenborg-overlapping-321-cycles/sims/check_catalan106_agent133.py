import sympy as sp
from sympy.polys.matrices import DomainMatrix
u=sp.Symbol('u'); F=sp.QQ.frac_field(u); U=F.gens[0]; Y=U*(1-U)
def zero(n,m):return DomainMatrix.zeros((n,m),F).to_dense()
def eye(n):return DomainMatrix.eye(n,F).to_dense()
def count_matrix(m,forward,a,b):
    n=2**m; raw=[[0]*n for _ in range(n)]
    # Source bits 1. Oldest bit low index. Original time: positive shift past register;
    # negative shift future register. Reverse adjacency by exchanging row and column.
    for i in range(n):
        for bit in (0,1):
            j=(i>>1)|(bit<<(m-1)); oldest=i&1
            ap,bp=(bit,oldest) if forward else (oldest,bit)
            if (ap,bp)==(a,b):raw[j][i]+=1
    return DomainMatrix.from_list(raw,F)
def ratio(m,forward):
    n=2**m; I=eye(n);Z=zero(n,n)
    A00,A01,A10,A11=[count_matrix(m,forward,a,b) for a,b in [(0,0),(0,1),(1,0),(1,1)]]
    D=A00+A01;B=A10;C=A01+A11
    Q2=I-B.scalarmul(Y);Q1=-I+(B+C-D).scalarmul(Y);Q0=D.scalarmul(Y)
    QI=Q2.inv()
    T=Z.hstack(I).vstack((-QI*Q0).hstack(-QI*Q1))
    K=(T**(n-1))*(T-eye(2*n).scalarmul(U))
    V=K.extract(range(n,2*n),range(n,2*n));W=K.extract(range(n,2*n),range(n));
    a=(V+W-(V*QI*A11).scalarmul(Y)).det(); b=(V+W-(V*QI*C).scalarmul(Y)).det();return a/b
A=1+U+U**2-U**3;B3=1+2*U+2*U**2+2*U**3-2*U**4-2*U**5+U**6+2*U**7-5*U**8+4*U**9-U**10
Q=1+U**2+2*U**3-U**4+2*U**5-2*U**6+2*U**7-U**8
for m,forward,expected in [(1,True,1/(1-U**2)),(1,False,1+U**2),(2,True,1/((1-U)*A)),(2,False,Q/(1+U**2)),(3,True,A/((1-U)*B3))]:
    res=ratio(m,forward);assert res==expected,(m,forward,res,expected);print('exact rational PASS',m,forward,res,flush=True)
print('A106_SYMBOLIC_133_PASS 5')
