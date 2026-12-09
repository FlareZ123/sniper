"""Exact polynomial certificates for q-SGS TN_3 and TN_4 frontiers.
Run Python 3 + sympy. All sign checks are over Z[Q,T,Z], Q=q-1,T=1+rho.
"""
from itertools import permutations
from math import prod as intprod
from sympy import ZZ
from sympy.polys.rings import ring
R,Q,T,Z=ring('Q,T,Z',ZZ)
q=1+Q; rho=T-1

def prod(it): return intprod(it,start=R.one)
def h(n): return prod(Z+rho*q**j+q**n for j in range(1,n))
H=[R.one]+[h(n) for n in range(1,8)]
def det(s,m,unshifted=False):
    M=[[H[s+i+j] for j in range(m)] for i in range(m)]
    if unshifted:
        assert s==0
        M[0][1:]=[T*H[j] for j in range(1,m)]
    return sum(((-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m))*prod(M[i][p[i]] for i in range(m)) for p in permutations(range(m))),R.zero)

def coeff(p,j): return R.from_dict({(a,b,0):c for (a,b,k),c in p.items() if k==j})
def plus(p): return R.from_dict({k:c for k,c in p.items() if c>0})
def minus(p): return R.from_dict({k:-c for k,c in p.items() if c<0})
def positive(p,label):
    assert p and all(c>0 for c in p.values()),label
    print(label,len(p),'positive terms')

def main():
    D3=det(1,3);D4=det(1,4);U3=det(0,3,True);U4=det(0,4,True)
    assert D3.degree(Z)==4 and D4.degree(Z)==8
    assert U3.degree(Z)==3 and U4.degree(Z)==7
    for j in range(4):positive(coeff(D3,j),f'D3 z^{j}')
    assert coeff(D3,4)==-q**4*Q**4
    for j in range(4):positive(coeff(U3,j),f'U3 z^{j}')
    for j in range(4):positive(coeff(D4,j),f'D4 z^{j}')
    A=[coeff(D4,j) for j in range(9)]
    for j in [7,8]:positive(-A[j],f'-D4 z^{j}')
    for j in [4,5,6]:assert plus(A[j]) and minus(A[j])
    for j in [4,5]:positive(plus(A[j])*minus(A[j+1])-minus(A[j])*plus(A[j+1]),f'D4 ratio comparison {j}')
    P,N=plus(D4),minus(D4)
    positive(P.diff(T)*N-P*N.diff(T),'D4 monotonicity numerator')
    for j in range(7):positive(coeff(U4,j),f'U4 z^{j}')
    assert coeff(U4,7)==-Q**4*q**6
    G,rem=divmod(coeff(U4,6),Q**3*q**6);assert not rem
    positive(G,'G')
    positive(-sum((coeff(D3,j)*G**j*Q**(4-j) for j in range(5)),R.zero),'-Q^4 D3(G/Q)')
    for p,label in [(D3,'D3'),(D4,'D4')]:positive(p.compose(Z,q),label+'(q)')
    print('PASS: all exact coefficient certificates')
if __name__=='__main__':main()
