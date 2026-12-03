from fractions import Fraction as F
from random import Random
from itertools import combinations, permutations
from math import factorial

def dot(x,y): return sum(a*b for a,b in zip(x,y))
def sphere(a,b):
    d=1+a*a+b*b
    return (2*a/d,2*b/d,(1-a*a-b*b)/d)
def c3(x): return (1+sum(dot(x[i],x[j]) for i,j in combinations(range(3),2)))/2
def c4(x):
    p=sum(dot(x[i],x[j]) for i,j in combinations(range(4),2))
    q=sum(dot(x[0],x[j])*dot(x[k],x[l]) for j,k,l in ((1,2,3),(2,1,3),(3,1,2)))
    return (3+3*p+q)/4
rng=Random(20261203); checked=0; feasible=0
for _ in range(2000):
    r=F(rng.randrange(1,10),40); h=2*r/(1+r*r); s=(1-r*r)/(1+r*r)
    u=(s,F(0),h); v=(-s,F(0),h)
    w,t=[sphere(F(rng.randrange(-7,8),5),F(rng.randrange(-7,8),5)) for _ in range(2)]
    x,y,z=w; X,Y,Z=t
    assert c3((u,v,w))==h*(h+z)
    E=3*h*h+3*h*(z+Z)+2*h*h*x*X+(1+h*h)*y*Y+(1+2*h*h)*z*Z
    assert c4((u,v,w,t))==E/2
    checked+=1
    if h<F(1,3) and c3((u,v,w))>=0 and c3((u,v,t))>=0 and E>=0:
        shifted=y*Y+(z+3*h)*(Z+3*h)
        assert shifted>=4*h*h
        assert (1-9*h*h)*y*Y+(z+3*h)*(Z+3*h)>=0
        feasible+=1
for x in [F(i,400) for i in range(1,101)]:
    P=x*(1-2*x); z2=P/(1+P); delta=z2+(1-z2)*x
    assert delta<=3*z2
    assert delta/z2==1+1/(1-2*x)
assert F(1,9)+(1-F(1,9))*F(1,4)==F(1,3)
counts=[]
for m,k in [(1,3),(1,5),(2,2),(2,4),(3,3),(3,4),(4,4)]:
    n=m+k; A=set(range(m)); B=set(range(m,n)); a=[(i+2,2*i-1) for i in range(m)]; b=[(2*j-1,j+3) for j in range(k)]
    z=lambda i,j:(a[i][0]+b[j-m][0],a[i][1]+b[j-m][1])
    actual=0
    for p in permutations(range(1,n)):
        p=(0,)+p; cross=[]
        for i,j in zip(p,p[1:]+p[:1]):
            if (i in A)!=(j in A):cross.append(z(i,j) if i in A else z(j,i))
        if len(cross)==2:actual+=dot(*cross)
    if m==1: expected=2*factorial(k-2)*sum(dot(z(0,j),z(0,l)) for j,l in combinations(B,2))
    else: expected=2*factorial(m-2)*factorial(k-2)*sum(dot(z(i,j),z(h,l))+dot(z(i,l),z(h,j)) for i,h in combinations(A,2) for j,l in combinations(B,2))
    assert actual==expected,(m,k,actual,expected)
    counts.append((m,k,actual))
print('PASS',checked,'rational triple/four identities;',feasible,'feasible shifted-pair tests; 100 sharp contact ratios; leading-order cycle enumeration',counts)
