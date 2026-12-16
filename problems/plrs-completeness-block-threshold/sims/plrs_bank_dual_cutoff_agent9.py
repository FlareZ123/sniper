"""Exact all-order cutoff certificates from the first-negative dual bound."""
from fractions import Fraction as F

for K, M, rho, C in [
    (8, 36, F(31, 20), 28762877),
    (9, 42, F(8, 5), 1221863906),
    (10, 50, F(33, 20), 175549724723),
]:
    d = 22 - K
    A = lambda i: (i+1)*(i+2)//2
    B = lambda m: (m+1)*max(16*d,8*(m+K+2))+25*d
    U = [1,2]
    for i in range(2,M+4):
        U.append((U[i-3] if i>=3 else 0)+7*(A(i)+(K-2)*(U[i-4] if i>=4 else 0))//10)
    assert all(U[M+j] <= C*rho**j for j in range(4))
    assert C*(rho**4-rho-F(7*(K-2),10)) >= F(7,10)*A(M+4)
    assert rho >= F(A(M+5),A(M+4))
    assert d*d*2**(M-5) > B(M)*C
    assert rho*F(M+1,M)**2 < 2
    print(K, "excluded all m >=", M)
