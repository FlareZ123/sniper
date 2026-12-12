"""Independent exact endpoint verification for the A37 circle-rigidity proof.
No author code or derivative-at-one formula is imported: expand the integrand
in ordinary monomials, evaluate both endpoint derivative tables directly, and
translate the resulting integer polynomial after clearing denominators.
"""
from math import comb, factorial
from fractions import Fraction

def mul(a,b):
    z=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): z[i+j]+=x*y
    return z

def deriv_at(a,k,x):
    return sum(a[i]*(factorial(i)//factorial(i-k))*x**(i-k) for i in range(k,len(a)))

def check(m,N,D):
    # p(x)=(D-Nx)*(1-x*x)^m.
    p=mul([D,-N], [(-1)**(j//2)*comb(m,j//2) if j%2==0 else 0 for j in range(2*m+1)])
    degree=len(p)-1
    # For integral p(x)e^(itx), multiply by t^(degree+1).
    # Each endpoint contributes (-1)^k * i^(-k-1) * p^(k)(a) * t^(degree-k).
    # Encode i powers by pair (real,imaginary).
    A=[0]*(degree+1); C=[0]*(degree+1); E=[0]*(degree+1)
    for k in range(degree+1):
        re,im=[(1,0),(0,1),(-1,0),(0,-1)][(-k-1)%4]
        e=degree-k
        A[e]-=(-1)**k*re*deriv_at(p,k,0)
        C[e]+=(-1)**k*re*deriv_at(p,k,1)
        E[e]+=(-1)**k*im*deriv_at(p,k,1)
    assert all(x>=0 for x in A) and A[0]>0
    assert all(A[i]==0 for i in range(1,len(A),2))
    square=[a-c-e for a,c,e in zip(mul(A,A),mul(C,C),mul(E,E))]
    assert all(square[i]==0 for i in range(1,len(square),2))
    S=square[::2]
    while S and S[-1]==0:S.pop()
    assert len(S)==2*m+1
    u,v=(169,9) if m==2 else ((m+2)**2,1)
    # v^deg S((u+X)/v) has same positivity region as S(T_m^2+Y)
    L=len(S)-1
    out=[sum(S[j]*comb(j,i)*u**(j-i)*v**(L-j) for j in range(i,L+1)) for i in range(L+1)]
    assert min(out)>0,(m,N,D,out)
    return out

def main():
    ncases=ncoefs=0
    for m in range(2,17):
        for N,D in ((2,3),(1,1)):
            out=check(m,N,D)
            ncases+=1;ncoefs+=len(out)
            print(m,N,D,len(out),min(out))
    assert (ncases,ncoefs)==(30,570)
    assert 5**4*2**68*factorial(17)**4 < 16*19**63
    print('PASS 30 cases, 570 positive coefficients, exact base inequality')
if __name__=='__main__':main()
