from fractions import Fraction as F
from functools import lru_cache

@lru_cache(None)
def solve(C):
    if all(c>=d for c,d in zip(C,(4,1,1,1,4))):return True
    if sum(C)<11:return False
    for i,c in enumerate(C):
        if c<2:continue
        for j in range(5):
            if i==j or abs(i-j)>2:continue
            a=list(C);a[i]-=2;a[j]+=1
            if solve(tuple(a)):return True
    return False
assert all(solve((i,0,0,0,28-i)) for i in range(29))
assert not solve((0,28,0,0,0))
assert solve((0,29,0,0,0))
print('5-vertex literal move replay: 29 endpoint splits and 2 interior stacks PASS',solve.cache_info())

def coeff(m,n):
    R=F(m+4,m+2)
    if m==8:
        if n==4:return (F(12,49),F(28,49),F(18,49))
        return (F(24,119),F(92,119),F(24,119))
    a=F(2*m,(m+2)*(m-1));b=R/(n-1);g=R-a-b
    e=a/(2*m*m)
    return a+e,g-m*e,b

def rows(m,n):
    out=[(F(2,m),1,1),(F(1,m),1,2),(F(m,n),1,F(1,n)),(F(m,4),F(1,4),F(n,4))]
    if (m,n)!=(8,8):out.append((F(m,2*n),1,F(1,2)))
    return out

def dot(a,b):return sum(x*y for x,y in zip(a,b))
count=0
for p in range(3,81):
    m=2**p;R=F(m+4,m+2);delta=F(1,m*(m+2));lam=F(2*m,(m+4)*(m-2));c=1/R;eps=F(4,(m+4)*(m-2))
    assert F(2*m+4,2*m+1)<=R-delta
    assert F(m+2,m+1)<=R-delta
    assert 1<=R-delta
    assert dot((lam,1-lam),(F(2,m),1))==c==dot((lam,1-lam),(F(m,4),F(1,2)))
    for r in [(F(1,m),2),(F(m,2),F(1,4)),(F(4,m),1),(F(2,m),2),(F(m,2),F(1,2)),(F(m,4),1)]:assert dot((lam,1-lam),r)>=c+eps
    for q in range(2,p+1):
        n=2**q;u=coeff(m,n);assert min(u)>=0 and sum(u)<=R-delta
        assert all(dot(u,r)>=1 for r in rows(m,n)),(m,n,u)
        count+=1
print('Exact coefficient and separation diagnostics:',count,'pairs PASS')
