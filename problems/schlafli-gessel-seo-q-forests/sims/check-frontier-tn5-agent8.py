"""Exact global TN5 frontier certificates. Python 3 + sympy.
Uses independent sparse permutation expansion; may take about two minutes.
"""
from itertools import permutations
from math import prod as intprod
from sympy import ZZ
from sympy.polys.rings import ring
R,Q,T,Z=ring('Q,T,Z',ZZ)
q=1+Q; rho=T-1
def prod(it):return intprod(it,start=R.one)
def h(n):return prod(Z+rho*q**j+q**n for j in range(1,n))
H=[R.one]+[h(n) for n in range(1,10)]
def det(s,m,unshifted=False):
    M=[[H[s+i+j] for j in range(m)] for i in range(m)]
    if unshifted:
        assert s==0
        M[0][1:]=[T*H[j] for j in range(1,m)]
    return sum(((-1)**sum(p[i]>p[j] for i in range(m) for j in range(i+1,m))*prod(M[i][p[i]] for i in range(m)) for p in permutations(range(m))),R.zero)
def coeff(p,j):return R.from_dict({(a,b,0):c for (a,b,k),c in p.items() if k==j})
def plus(p):return R.from_dict({k:c for k,c in p.items() if c>0})
def minus(p):return R.from_dict({k:-c for k,c in p.items() if c<0})
def positive(p,n,label):
    assert len(p)==n and all(c>0 for c in p.values()),label
    print(label,n,'positive terms',flush=True)
def main():
    D4=det(1,4);D5=det(1,5);U5=det(0,5,True)
    assert D5.degree(Z)==14 and len(D5)==16389 and len(U5)==8153
    A=[coeff(D5,j) for j in range(15)]
    for j,n in enumerate([2192,2047,1888,1730]):positive(A[j],n,f'D5 z^{j}')
    for j,n in zip([11,12,13],[405,294,200]):positive(-A[j],n,f'-D5 z^{j}')
    positive(A[14],78,'D5 z^14')
    for j in range(4,11):assert plus(A[j]) and minus(A[j])
    for j,n in zip(range(4,10),[2152,2058,2247,2055,1891,1732]):
        positive(plus(A[j])*minus(A[j+1])-minus(A[j])*plus(A[j+1]),n,f'D5 ratio {j}')
    positive(D5.compose(Z,q),2247,'D5(q)')
    positive(coeff(U5,0),1232,'U5 z^0')
    positive(plus(U5)*minus(D4)-minus(U5)*plus(D4),18569,'U5 versus D4')
    print('PASS: all TN5 exact coefficient certificates')
if __name__=='__main__':main()
