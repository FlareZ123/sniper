"""Independent diagnostic for A81 fold geometry and A140 disk law.
No author checker imported. Numerical checks do not prove Gaussian analysis."""
import math
from fractions import Fraction as Q
from itertools import permutations
from math import factorial, prod

def integrate_poly(poly, lo, hi):
    return sum(c*(hi**(k+1)-lo**(k+1))/(k+1) for k,c in enumerate(poly))

# Direct symmetric harmonic one-fold cubic coefficient, before random weights.
assert 2*integrate_poly([Q(0),-Q(1,3),Q(1),-Q(2,3)], Q(0),Q(1,2)) == -Q(1,48)

# Recompute the four triangle polynomial integrals from their monomials.
def mon(r,s):
    return Q(1,(r+1)*(r+s+2))
def tri(p):
    return sum(c*mon(*ij) for ij,c in p.items())
assert tri({(0,2):1,(1,1):-2,(2,0):1})==Q(1,12)
assert tri({(1,1):1,(2,0):-1,(0,1):-Q(1,2),(1,0):Q(1,2)})==-Q(1,24)
# v_r^2 - mean(v^2) = -rs + (r+s)/2 - 1/3
assert tri({(1,1):-1,(1,0):Q(1,2),(0,1):Q(1,2),(0,0):-Q(1,3)})==-Q(1,24)
# mean(v)^2 - v_r mean(v) = (1-r-s)(1-2r)/4
assert tri({(0,0):Q(1,4),(1,0):-Q(3,4),(0,1):-Q(1,4),(2,0):Q(1,2),(1,1):Q(1,2)})==Q(1,48)

for k in range(1,8):
    integral=Q(0)
    for p in permutations(range(1,k+1)):
        sign=(-1)**sum(p[i]>p[j] for i in range(k) for j in range(i+1,k))
        integral+=Q(sign,prod(sum(p[:i]) for i in range(1,k+1)))
    expected=Q(1,factorial(k))*prod(Q(j-i,j+i) for i in range(1,k+1) for j in range(i+1,k+1))
    assert integral==expected
    if k==2: assert integral==Q(1,6)
    if k==3: assert integral==Q(1,180)
print("PASS: exact harmonic coefficient, triangle moments, seven Vandermonde normalizers")

# Independent cubic branch range inversion: no closed f(q) or g(q) formula.
def geom(r,s):
    def H(x): return x*(r*s+x*(-(r+s)/2+x/3))
    def inv(lo,hi,h):
        inc=H(hi)>H(lo)
        for _ in range(35):
            m=(lo+hi)/2
            if (H(m)<h)==inc: lo=m
            else: hi=m
        return (lo+hi)/2
    def intersection(lo,hi,a,b):
        h1,h2=H(lo),H(hi)
        l,u=max(min(h1,h2),a),min(max(h1,h2),b)
        return abs(inv(lo,hi,u)-inv(lo,hi,l)) if u>l else 0.
    hR,hS,h1=H(r),H(s),H(1)
    first=intersection(0,r,hS,max(hR,h1))
    second=intersection(r,s,hS,h1)
    excess=intersection(0,r,hS,min(hR,h1))
    return first+second,excess

N=400
mean=ex=norm=0.
for i in range(N):
    d=(i+.5)/N
    for j in range(N):
        r=(1-d)*(j+.5)/N
        loss,extra=geom(r,r+d)
        weight=6*d*(1-d)/N**2
        norm+=weight
        mean+=weight*loss
        ex+=weight*extra
assert abs(norm-1)<1e-5
assert abs(mean-(5/6-2*math.log(2)/3))<1e-5
assert abs(ex-1/18)<1e-5
print("PASS: independent branch quadrature", N*N, "nodes", mean, ex)

# New disk theorem: compare closed profile against direct section quadrature.
def profile(z,y,u,R):
    z=abs(z)
    M=math.hypot(y,u)
    if z>=M*R: return 0.
    if u>0 and z<=u*R:
        return (math.atan2(y,u)-y*z*z/(u*M*M*R*R))/math.pi
    q=z/(M*R)
    return (math.acos(q)-q*math.sqrt(max(0.,1-q*q)))/math.pi

def section(z,y,u,R,n=16384):
    step=math.pi/n
    total=0.
    for i in range(n):
        theta=-math.pi/2+(i+.5)*step
        b=R*math.sin(theta)
        a=R*math.cos(theta)
        total+=max(0.,a-abs(z+u*b)/y)*a
    return total*step/(math.pi*R*R)

checks=0
for y,u,R in [(1.,0.,1.),(1.,.1,2.),(1.,1.,1.),(2.,1.,.7),(.1,2.,1.),(3.,.5,4.)]:
    M=math.hypot(y,u)
    zs=[M*R*i/32 for i in range(33)]+[u*R, (u+M)*R/2]
    for z in zs:
        got=profile(z,y,u,R)
        assert abs(got-section(z,y,u,R))<2e-6,(z,y,u,R,got,section(z,y,u,R))
        checks+=1
    # Conditional mean integral from independent ordered-pair geometry.
    n=4096
    integral=2*M*R/n*sum(profile(M*R*(i+.5)/n,y,u,R) for i in range(n))
    assert abs(integral-4*y*R/(3*math.pi))<2e-6*max(1.,y*R)
    assert abs(profile(0,y,u,R)-math.atan2(y,u)/math.pi)<1e-14
    assert all(profile(zs2*M*R/128,y,u,R)>=profile((zs2+1)*M*R/128,y,u,R) for zs2 in range(128))
print("PASS: disk profile direct section comparisons",checks,"and six independent first moments")
