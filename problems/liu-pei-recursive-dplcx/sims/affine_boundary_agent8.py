from fractions import Fraction as F
from math import comb, factorial

def moments(b,c,n,a=F(1)):
    m=[F(1)]
    for i in range(n):
        m.append(b*m[-1]+c*sum(comb(i,j)*a**(j-1)*m[i-j] for j in range(1,i+1)))
    return m

for b in (F(1,100),F(1,3),F(1),F(101,100),F(3,2),F(2),F(5),F(20),F(100)):
    c=b*(b+1)
    m=moments(b,c,50)
    assert all(m[n-1]*m[n+1]>=m[n]**2 for n in range(1,50))
    if b>=1:
        h=[m[i]/factorial(i) for i in range(len(m))]
        p=[None]+[h[i]/h[i-1] for i in range(1,len(h))]
        assert p[2]==b+F(1,2) and p[3]==(2*b+1)/3
        assert all(p[i+1]<=p[i] for i in range(2,50))
        assert all(p[i]<=p[1] for i in range(3,51))
        q=[None,b]+[c/F(factorial(i-1)) for i in range(2,52)]
        def dist(n):
            v=[q[j]*h[n-j]/(n*h[n]) for j in range(1,n+1)]
            assert sum(v)==1
            return v
        for n in range(3,50):
            old,new=dist(n-1),dist(n)
            assert all(sum(new[:j])<=sum(old[:j]) for j in range(n))
print('Exact boundary checks: 9 parameter values through n=50; normalized tails and stochastic order for b>=1.')
