from math import sqrt, pi
from scipy.integrate import quad
from check import B

def rho(x):
    if x < -1 or x > 8:return 0.0
    a=(x-2)/2
    c=-a*a-12*a-9
    w=2*(2*a+3)**1.5
    lo,hi=c-w,c+w
    left=max(0,lo)
    if hi<=left:return 0.0
    return quad(lambda t:sqrt(max(0,(hi-t)*(t-lo)/t)),left,hi,epsabs=1e-10,epsrel=1e-10)[0]/(4*pi*pi)
def fold(x):return (rho(x)-rho(-x))/x
assert all(rho(i/100)>rho(-i/100) for i in range(1,100))
print('Density comparison checks: 99 interior grid points')
for j in range(5):
    v=sum(quad(lambda x:x**j*rho(x),a,b,epsabs=1e-8,epsrel=1e-8)[0] for a,b in [(-1,0),(0,8)])
    print(j,v,B(j+1));assert abs(v-B(j+1))<1e-7*B(j+1)
v=sum(quad(fold,a,b,epsabs=1e-7,epsrel=1e-7)[0] for a,b in [(0,1),(1,8)])
print('Folded mass',v);assert abs(v-1)<1e-6
