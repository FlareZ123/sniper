from math import comb
from collections import defaultdict

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def char(m,p,s):
    if s<0:return 0
    return sum((-1)**i*C(p+i-1,i)*C(m-p+s-i-1,s-i) for i in range(s+1)) if 0<p<m else ((-1)**s if p==m else 1)*C(m+s-1,s)

def coeff(m,x,s):
    if s<0:return 0
    return char(m,(m-x)//2,s)

checks=0
for h in range(1,11):
    m=2*h
    for k in range(h+1):
        x=m-4*k
        for s in range(1,21):
            v=coeff(m,x,s)
            assert s*v==x*coeff(m,x,s-1)+(m+s-2)*coeff(m,x,s-2)
            assert s*v==x*coeff(m+2,x,s-1)+m*coeff(m+2,x,s-2)
            checks+=2

def hist(seq):
    f={(1,0,0):1}
    for r in seq:
        g=defaultdict(int)
        for (a,b,c),p in f.items():
            if r:
                if a:g[a-1,b+1,c+1]+=a*p
            else:
                if b:g[a+1,b-1,c+1]+=b*p
                if c:g[a+1,b+1,c-1]+=c*p
        f=g
    return [f.get((1,2*k,8-2*k),0) for k in range(5)]

p=hist((1,0,1,0,1,0,1,0));q=hist((1,0,0,0,0,1,1,1))
assert p==[1,76,230,76,1] and q==[0,0,384,0,0]
assert p[1]**2-4*(p[2]+4*q[2]-2)==-1280
print('exact multiplier recurrence checks:',checks)
print('history obstruction:',p,q,'discriminant -1280')
