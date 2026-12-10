"""Check the necessary diagonal entry of the natural six-cell quotient exactly."""
import sys
from fractions import Fraction as F

def dot(x,y):return sum(a*b for a,b in zip(x,y))
A=[list(map(int,l.split())) for l in open(sys.argv[1])]
C=[list(map(int,l.split())) for l in open(sys.argv[2])]
count=0
for j,m,y,*p in C:
    a=A[j];V=[];entry=F(0)
    for i in range(6):
        q=[F(x**i) for x in p]
        for v in V:
            z=dot(v,q)/dot(v,v)
            q=[x-z*w for x,w in zip(q,v)]
        assert dot(q,q)>0
        V.append(q)
        entry+=a[i]*q[0]**2/dot(q,q)
    ok=entry.denominator==1
    print(j,p,a,'PASS' if ok else 'reject',entry)
    count+=ok
print('survivors',count)
assert count==0
