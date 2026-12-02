from fractions import Fraction as F
q = F(1,2)
def lower(n,j):
    m=n-j
    return max(F(1,j)-F(2,n)+(1-F(j,n))*sum((F(2*l*n,(l*n)**2-j*j)-F(2*l*n,(l*n)**2-1) for l in range(1,17)),F(0)),F(2*m*(m*m-1),n**4))
def tail(K):
    return sum((q**k/k for k in range(K+1,41)),F(0))+q**41/(41*(1-q))
for n in range(7,21,2):
    L=n-2
    d={j:lower(n,j) for j in range(1,L+1)}
    assert all(d[j]>=q**j/j for j in d)
    B=sum((q**j/(j*j*(d[j]+q**j/j)) for j in range(2,L+1,2)),F(0))+n*n*tail(L)+n*tail(L//2)
    assert B<1
    print(n, (1000000*B.numerator+B.denominator-1)//B.denominator)
assert F(1,3)+(F(4)/(1-q*q)+F(4)/(1-q))*q**5+F(42)/(1-q)*q**10 == F(213,256)
