from fractions import Fraction as F
from itertools import permutations
from collections import Counter

def direct(n):
    return Counter(sum(p[i]<p[j]<p[j+1]
                       for j in range(1,n-1) for i in range(j))
                   for p in permutations(range(n)))

v=[Counter({0:1})]
for n in range(1,8):
    total=Counter()
    for c in v: total.update(c)
    assert total==direct(n), n
    nxt=[]
    for k in range(n+1):
        a=Counter()
        for j,c in enumerate(v):
            inc=j if j<k else 0
            for d,m in c.items(): a[d+inc]+=m
        nxt.append(a)
    v=nxt

S=F(1,2)+F(1,16)+F(243,136*720)
S1=S-F(1,2)+F(9,40)
assert S<F(113,200) and S1<F(29,100)
assert F(9,16)*(1+S1/(1-S))<F(15,16)<1

def R(j,q,x):
    denom=1+(1-q**j)*x
    for i in range(1,j+1): denom*=(1-q**i)*(1+q**i*x)
    return q**(j*(j+1)//2)/denom

def num(q,x):
    return 1+(1-q*q)*x-q*q*(1-q)**2*x*x

for q in (F(1,100),F(1,10),F(1,3),F(23,70)):
    for x in (F(1,100),1,2,20,100,1000):
        c=q*q/((1-q)**2*(1-q*q)*(1+(1-q)*x)*
               (1+q*(1-q)*x)*(1+(1-q*q)*x)*(1+q*x)*(1+q*q*x))
        assert R(1,q,q*x)*R(1,q,x)-R(2,q,x)==c*num(q,x)
q=F(23,70); m=19
assert q<=F(1,3) and q.numerator>m+3
assert num(q,m+1-q)==-F(33622019369,117649000000)<0
print("exact rank recurrence through n=7, TV constants, E2 numerator and rational witness passed")
