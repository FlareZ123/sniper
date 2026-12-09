from fractions import Fraction as Q
from itertools import product
from math import prod

def loginterval(x):
    z=(x-1)/(x+1); s=2*sum(z**(2*k+1)/Q(2*k+1) for k in range(21))
    e=2*abs(z)**43/(43*(1-z*z));return s-e,s+e

def dotbounds(terms):
    lo=hi=Q(0)
    for coeff,arg in terms:
        a,b=loginterval(arg);lo+=min(coeff*a,coeff*b);hi+=max(coeff*a,coeff*b)
    return lo,hi

a=Q(7,16)
c=dotbounds([(2*a-a*a,Q(2)),(-(1+a)**2/4,1+a),(a*a/2,a),(-(1-a)**2/4,1-a)])
d=dotbounds([(2*(1-a),Q(2)),(a,a),((1-a)/2,1-a),(-(1+a)/2,1+a)])
r=dotbounds([(Q(3,2),Q(3)),(-2,Q(2))])
assert c[1]<Q(253,1000) and Q(-5,1000)<d[0] and d[1]<0 and r[0]>Q(261,1000)

def count_square(g,h):
    cells=[(i,j) for i in range(g) for j in range(i,g)]; a={};total=0
    def go(t):
        nonlocal total
        if t==len(cells):total+=1;return
        i,j=cells[t];lo=max(a.get((i-1,j),0),a.get((i,j-1),0))
        for v in range(lo,h+1):
            a[i,j]=a[j,i]=v;go(t+1)
    go(0);return total

def count_stair(d,g):
    cells=[(i,j) for i in range(g) for j in range(1,d+1)];a={};total=0
    def go(t):
        nonlocal total
        if t==len(cells):total+=1;return
        i,j=cells[t];lo=max(a.get((i-1,j),0),a.get((i,j-1),0))
        for v in range(lo,j+1):a[i,j]=v;go(t+1)
    go(0);return total

for g,h in product(range(5),repeat=2):
    p=prod(Q(i+j+h-1,i+j-1) for i in range(1,g+1) for j in range(i,g+1))
    assert p==count_square(g,h),(g,h,p)
    q=prod(Q(2*h+i+j,i+j) for i in range(1,g+1) for j in range(i,g+1))
    assert q==count_stair(g,h),(g,h,q)

print('PASS exact rational separation and 50 plane-partition products')
