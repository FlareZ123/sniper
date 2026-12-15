from fractions import Fraction as Q
from itertools import combinations

def det(u,v):
    return u[0]*v[1]-u[1]*v[0]

def corner_midpoint(m):
    h=Q(1,6*m)
    ss=[Q(2*i+1,2*m) for i in range(m)]
    vectors=[(Q(1,6),Q(0)),(Q(0),Q(1,6))]
    vectors += [(h,h*s) for s in ss]+[(h*s,h) for s in ss]
    area=sum(abs(det(u,v)) for u,v in combinations(vectors,2))
    y=sum(v[1] for v in vectors)/2
    x=sum(v[0] for v in vectors if v[1]>0)/2
    half=sum(v[0] for v in vectors if v[1]==0)/2
    return area,(x-half,y),(x+half,y)

def shifted_integral_identity(x,b,u=Q(1)):
    a=b/(1-x)
    assert 0<a<=u<=1
    left=(a+b*(1/a-1/u), x)
    right=(1-x+a-b/u,x)
    assert left==right
    if u==1:
        assert left==(1+x*(a-1),x)

for m in range(1,65):
    area,lft,rgt=corner_midpoint(m)
    assert area==Q(61,432)-Q(1,108*m*m)
    assert lft==(Q(1,24),Q(5,24)) and rgt==(Q(5,24),Q(5,24))
count=0
for n in range(2,33):
    for i in range(n):
        x=Q(i,n)
        for j in range(1,n-i+1):
            b=Q(j,n)
            a=b/(1-x)
            for k in range(1,5):
                u=a+(1-a)*Q(k,4)
                shifted_integral_identity(x,b,u)
                count+=1
print(f'PASS: 64 exact determinant/face computations; {count} shifted-offset identities; analytic geometry not formalized')
