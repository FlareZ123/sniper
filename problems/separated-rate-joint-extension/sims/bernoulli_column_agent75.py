from fractions import Fraction as Q
from math import comb, factorial, ceil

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

def col(c,x,K,stop=False):
    b=[Q(1)]
    for n in range(1,K+1):
        v=c**n-x/(1+x)*sum(comb(n,j)*(-1)**j*b[n-j] for j in range(1,n+1))
        b.append(v)
        if stop and v<0:break
    return b

def h(c,x,n):
    if n<0:return Q(0)
    return (c**n+x*(c+1)**n)/((1+x)*factorial(n))

checks=0
for c in [Q(1,2),Q(1),Q(2),Q(5),Q(11,3)]:
    for x in [Q(1,7),Q(1,2),Q(99,100),Q(1),Q(2),Q(5)]:
        b=col(c,x,10)
        for n in range(1,11):
            assert b[n]==factorial(n)*det([[h(c,x,1+j-i) for j in range(n)] for i in range(n)])
            checks+=1
print('column recurrence / literal determinant:',checks,'PASS')
for c in [1,2,3,5,10,20,40]:
    for x in [Q(1),Q(99,100)]:
        b=col(c,x,10*c+20,True)
        assert b[-1]<0 and all(z>=0 for z in b[:-1])
        print('shift',c,'odds at tilt',x,'first negative column',len(b)-1)
