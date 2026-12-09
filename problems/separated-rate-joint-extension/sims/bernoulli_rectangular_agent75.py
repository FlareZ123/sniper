from fractions import Fraction as Q
from math import factorial, prod

def det(a):
    a=[list(map(Q,row)) for row in a]; n=len(a); d=Q(1)
    for i in range(n):
        j=next((j for j in range(i,n) if a[j][i]),None)
        if j is None:return Q(0)
        if j!=i:a[i],a[j]=a[j],a[i];d=-d
        p=a[i][i];d*=p
        for j in range(i+1,n):
            v=a[j][i]/p
            for l in range(i+1,n):a[j][l]-=v*a[i][l]
    return d

def ratio(k,h):
    if k+h<0:return Q(0)
    if h>=0:return Q(k**h,prod(k+i for i in range(1,h+1)))
    return Q(prod(k-i for i in range(-h)), k**(-h))

def rect(d,k,r,x):
    return det([[ratio(k,j-i)*(1+x*r**(j-i)) for j in range(d)] for i in range(d)])

def formula3(k,r,x):
    y=k*(r-1)**2/r;z=y*(r-1/r)
    m=y*y-6*y+6
    return (2*(1+x**3)+(m+z)*x+(m-z)*x*x)/((k+1)**2*(k+2))

def moment(n,v):
    if n%2:return Q(0)
    return sum(Q(factorial(n)*(-v)**j, factorial(2*j)*2**(n//2-j)*factorial(n//2-j)) for j in range(n//2+1))

def hankel(d,v):return det([[moment(i+j,v) for j in range(d)] for i in range(d)])

cases=0
for c in range(1,13):
    r=Q(c+1,c); C=c*(c+1)
    for k in range(1,3*C+1):
        for x in (Q(1,3),Q(1),Q(5,4),Q(4)):
            assert rect(3,k,r,x)==formula3(k,r,x),(c,k,x)
            cases+=1
    k=2*C;u=(r-1)/(4*r);x=(1+u)/(1-u)
    assert 1<x<r and rect(3,k,r,x)<0
print('rank-three identities:',cases,'PASS; rational boundary witnesses: 12 PASS')
for d,v in [(2,Q(5,4)),(3,Q(3,5)),(4,Q(1,3)),(5,Q(1,4)),(6,Q(1,5)),(7,Q(3,20)),(8,Q(1,8)),(9,Q(11,100))]:
    h=hankel(d,v);assert h<0,(d,v,h)
    hits=[]
    for c in [2,3,5,10,20,50,100,200]:
        k=int(4*v*c*(c+1))
        if k>=1 and rect(d,k,Q(c+1,c),Q(1))<0:hits.append(c)
    print('d',d,'v',v,'Hankel sign',h<0,'cost',4*d*v,'finite c negative',hits)

def formula4(k,r):
    u=(r-1)**2/r;y=k*u
    P=y**4-20*y**3+132*y**2-288*y+192+24*u*y+u*u*(8*y-y*y)
    return P/((k+1)**3*(k+2)**2*(k+3))
checks=0
for c in range(1,21):
    r=Q(c+1,c); C=c*(c+1)
    for k in range(1,4*C+1,7):
        assert rect(4,k,r,Q(1))==formula4(k,r),(c,k)
        checks+=1
    if c>=5:
        k=(4*C+2)//3
        assert rect(4,k,r,Q(1))<0
print('rank-four identities:',checks,'PASS; rational finite witnesses c=5..20 PASS')
