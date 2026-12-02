from math import comb, factorial
from functools import lru_cache

# Overapproximate all length-three compressed types.
def types(j):
    if j == 0:
        return [(0, 0)]
    return [(e,d) for e in range(1,j+1) for d in range(2,j+e+1)]

@lru_cache(None)
def f(e,d,t):
    return factorial(t)*comb(t-e,d) if t>=e+d else 0

def G(a,b,t,u):
    return f(*a,t)*f(*b,u)+f(*b,t)*f(*a,u)

def threshold(k):
    M=3*k//2; D=2*(k//2)
    t=M
    while (t+1-M)*(t+2-M)<M*D:
        t+=1
    return t

num=0
for k in range(1,15):
    n=threshold(k)
    for j in range(k+1):
        for a in types(j):
            for b in types(k-j):
                for t in (n+1,n+2,n+5):
                    for u in (t,t+1,t+5,t+20):
                        assert G(a,b,t-1,u+1)>=G(a,b,t,u),(k,a,b,t,u)
                        num+=1
print('all overapproximate type pair comparisons:',num)

for j in range(1,100):
    k=2*j;n=threshold(k)-1;a=(j,2*j)
    assert f(*a,n)*f(*a,n+2)<f(*a,n+1)**2,(j,n)
print('sharp even-degree obstructions:',99)

num=0
for ea in range(8):
    for da in range(1,12):
        ma=ea+da
        for eb in range(8):
            for db in range(da):
                mb=eb+db
                if mb>ma: continue
                for t in range(mb,ma+12):
                    a,b=(ea,da),(eb,db)
                    x0,x1,x2=[f(*a,t+i) for i in range(3)]
                    y0,y1,y2=[f(*b,t+i) for i in range(3)]
                    assert min(y0,y1,y2)>0
                    assert x2*y0*y1+x0*y1*y2>=2*x1*y0*y2,(a,b,t)
                    num+=1
print('convex ratio comparisons:',num)
