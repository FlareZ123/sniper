from math import isqrt
from functools import lru_cache

def F(m): return 1+(m+1)**2//4
def a(h): return isqrt(4*h-5)-1 if h>=2 else 0
def ceil(n,d):return max(0,(n+d-1)//d)

@lru_cache(None)
def g(x):
    return min([x]+[h*max(3,ceil(x-a(h),h)) for h in range(3,x//3+1,2)])

def weight(t,env,g):
    if t<=env:return t
    j,r=divmod(t-env,g)
    return env+g*j*(j+3)//2+r*(j+2)

def step(x,z):
    d=g(x)
    candidates={x,2*z-1,2*z,x+max(0,(2*z-x)//d)*d,x+ceil(2*z-x,d)*d}
    gain=max(min((z+2)//2,(x+5)//4),ceil(z*(x-z+1),x))
    for t in candidates:
        if t>=z:gain=max(gain,ceil(z*(t-z+1),weight(t,x,d)))
    return z+gain

def lower(m):
    b=m-isqrt(2*F(m)-1)-1
    assert (m-b)**2>=2*F(m)
    z=1
    for i in range(b):
        if 3*z>F(m)-1:return z,b
        z=max(F(i+1),step(m-i,z))
    return z,b

fail=[]
for m in range(27,2000):
    z,b=lower(m)
    if 3*z<=F(m)-1:fail.append(m)
print('largest failure',max(fail),'failed cardinalities',len(fail))
print('finite gate minimum slack',min(3*lower(m)[0]-(F(m)-1) for m in range(max(fail)+1,2000)))
assert max(fail)==121 and len(fail)==91
