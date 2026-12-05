"""Optional exact diagnostic for the symbolic finite-order exponent lemma."""
from fractions import Fraction as F
def H(n,L): return sum(max(F(0),i-L) for i in range(1,n+1))
def exps(m,L):
    f=m*L-F(m*(m+3),2)
    B=F(4-L+f,2)
    eT=2*m+1-B-L
    e2=-B-L+1+f-L*m-F(m*(m-1),2)+m*(m+3)
    G=max(F(5*n,2)-F(n*n+(n%2),4)+H(n,L) for n in range(2*m+1))
    eR=-L-2+G
    e1=max(F(j*(j+9-2*L),4) for j in range(1,m))
    return eT,e1,e2,eR,G
for m in range(2,101):
    L=max(F(7),m+F(7,4))
    eT,e1,e2,eR,G=exps(m,L)
    assert eT==e2==F(m*m+11*m-4-2*(m+1)*L,4)
    assert eT<=-2 and e1<=-F(1,4) and G<=6 and eR<=-3
    if m<=10: print(m,L,eT,e1,e2,eR,G)
print('PASS: closed-form margins at smallest admissible L, m=2..100; symbolic proof covers all m')
