from fractions import Fraction as F
from math import comb

def row(n,m,q):
    return sum((F(comb(n+k,k)**m)*q**k for k in range(n+1)),F(0))

for n in range(2,81):
    for i in range(n):
        x=F(n-i,2*n-i); y=F(n-1-i,2*n-2-i)
        assert x-y==F(i,(2*n-i)*(2*n-2-i))
        assert 0<=x-y<=F(i,n*n-1)
    for j in range(1,n+1):
        x=F(comb(2*n-j,n),comb(2*n,n))
        y=F(comb(2*n-2-j,n-1),comb(2*n-2,n-1)) if j<n else F(0)
        assert 0<=x-y<=F(j*(j-1),2**j*(n*n-1))
    assert F(8,27*(n*n-1))<F(1,(n+1)*(2*n-1))

instances=0
for m in range(2,13):
    for q in (F(4,2**m),F(5,2**m),F(1),F(3,2)):
        a=F(1,2**m)/q
        assert a<=F(1,4)
        assert 2*a*a/(1-a)**3<=F(8,27)
        old,cur=row(0,m,q),row(1,m,q)
        prevh=cur/(q*2**m)
        for n in range(1,81):
            nxt=row(n+1,m,q)
            assert old*nxt>cur*cur,(m,q,n)
            h=nxt/(q**(n+1)*comb(2*n+2,n+1)**m)
            assert h>=prevh
            assert h-prevh<=F(8*m,27*((n+1)**2-1))
            old,cur,prevh=cur,nxt,h
            instances+=1
print(f'PASS {instances} exact scalar inequalities; factor/telescoping bounds n=2..80')
