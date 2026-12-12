"""Numerical diagnostic only: unique negative-ray sharp maximum and limit.
The exact proof and uniqueness are in general-signed-rays-agent87.md."""
import math

def bisect(fun, lo, hi, iterations=75):
    for _ in range(iterations):
        mid = (lo + hi) / 2
        if fun(mid) > 0:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2

def g(n,u):
    return u+n*math.atan2(math.sin(u),n-1-math.cos(u))

def maximum(n):
    m=n-2
    def objective(t):
        a=t/(m-1)
        s=math.acos(t)
        h=s-m*math.atan2(a*math.sin(s),1+a*math.cos(s))
        y=m*a/math.sqrt(1-t*t)
        return h-g(n,2*math.atan(y))
    t=bisect(objective,0,1-1e-14)
    a=t/(m-1)
    excess=3*(2*m+1)*a*a
    b=math.sqrt(1+excess)
    return a,b,n*excess/(b+1)
if __name__=="__main__":
    for n in (4,6,8,10,20,50,100,1000):
        print(n,*maximum(n))
    tau=bisect(lambda t:math.pi/6-math.asin(t)-t*math.sqrt(1-t*t),0,1-1e-14)
    print("limit",tau,3*tau*tau)
