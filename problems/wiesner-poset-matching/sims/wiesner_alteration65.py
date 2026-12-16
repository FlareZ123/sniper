"""Exact scalar gates for the 112-digit construction; no poset enumeration."""
from fractions import Fraction as F
from math import comb

B, u, m, r, D = 160, 38, 49, 9, 806
ell = m-r
N = (B+1)**m
T = 1001*N
n = T
# Hypergeometric moment at z=1/4.
A = sum(comb(B-u,j)*comb(u,j)*4**(u-j) for j in range(u+1))
C = 4**u*comb(B,u)
assert sum(comb(B-u,j)*comb(u,j) for j in range(u+1)) == comb(B,u)
assert 4*T*(T-1)*A**ell*4**D < N*C**ell
po = F(r*(B-1)+ell*u,m*B)
pw = (1-F(D,m*B))**r
assert po < F(377,1000) and pw < F(377,1000)
assert B-u-1 >= u and ell*(B-u-1) >= D
p,z=F(377,1000),F(101,100)
M=(1+p*(z-1))**1001/z**380
assert M < F(99,100)
assert N >= 100*(B*m+100)
assert 1000*(381*N+1) < 381*n
assert 5*1000**2 < 2238**2 and 2*381 == 3000-2238
assert 10**111 <= n < 10**112
print('A65 exact gates PASS; n has',len(str(n)),'digits; upper ratio',F(381,1001))
print('order',n)
# Independent replay of A73 finite-field / Bonferroni arithmetic.
Q=5**51; G=comb(53,12); N73=3126**53; H73=G*Q**5; n73=N73+H73
assert (Q-5)*sum(comb(625,j)*4**j for j in range(355)) < 5**625
assert G==266783135710 and G<Q
p73o=F(41,53)*F(1,5)+F(12,53)*F(3124,3125)
p73w=sum((-1)**j*comb(36,j)*F(comb(12,j),comb(53,j))*F(355,3125)**j for j in range(5))
assert p73o==F(63113,165625) and p73w==F(40132573057742,105133056640625)
assert 5000*(N73+p73o*H73)<=1909*n73
assert 5000*(N73+p73w*H73)<=1909*n73
assert 10**189<=n73<10**190 and 22363**2 > 5*10000**2 and n73>20000
print('A73 independent exact arithmetic PASS; order has',len(str(n73)),'digits')
