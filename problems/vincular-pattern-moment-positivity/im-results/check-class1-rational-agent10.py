from fractions import Fraction as F
from math import gcd
from itertools import permutations

q=F(1000,11003)
assert F(1,12)<=q<=F(1,10) and gcd(q.numerator,q.denominator)==1 and q.denominator>10002
assert F(10,81)<F(1,2)
assert 1+401-F(9,1600)*400**2<-400
assert F(400,144*50*10*2*500**2*50*1000)>F(1,10**14)
assert 4*F(2,3)**10000<F(1,10**1214)
assert F(80,63)/(1-F(2,3))<4 and F(40,63)<F(2,3)

v=[F(1)]
P=[F(1),F(1)]
for n in range(1,7):
    v=[sum((q**j if j<k else 1)*v[j] for j in range(n)) for k in range(n+1)]
    direct=sum(q**sum(p[i]<p[j]<p[j+1] for j in range(1,n) for i in range(j)) for p in permutations(range(n+1)))
    assert sum(v)==direct
    P.append(sum(v))
for n in range(7):
    B=[F(1)]
    total=F(0)
    for a in range(n+1):
        total+=sum(c*P[n-a+i] for i,c in enumerate(B))
        c=q**a-1
        B=[c*B[0]]+[B[i-1]+c*B[i] for i in range(1,len(B))]+[B[-1]]
    assert total==P[n+1]
print("PASS: explicit rational constants; six literal permutation/rank checks; seven polynomial identities")
