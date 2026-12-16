"""Exact independent 22-gon certificate: every enclosing right triangle has
area ratio > 25331/12500 = 2.02648. Agent57, 2026-12-14.
Run with standard Python 3 (no NumPy needed). No floating-point decisions.

The polygon was obtained by numerical optimization, then rounded to integer
coordinates. All verification below is rational. The earlier external
announcement reports a stronger 32-gon (>2.026485); this is not a priority
claim or an improvement of that reported bound.

For each orthonormal direction pair, let X,Y be coordinates relative to
the tight support corner. Every enclosing right triangle with intercepts
a,b has X/a+Y/b<=1, hence area ab/2>=2XY for each W in the body (AM-GM).
Four rotated charts (1,t),(-t,1), normalized by sqrt(1+t^2), -1<=t<=1,
cover all directions. Pick vertices A,B and an edge point W; X,Y are at
least the affine differences from A,B divided by sqrt(1+t^2).
If both differences are nonnegative and their product minus
target*area*(1+t^2)/2 is strictly positive on a whole interval, that
interval is certified. Check the quadratic exactly at endpoints and its
interior vertex if convex. Adaptive bisection certifies a contiguous
cover; the midpoint optimizer only chooses W, not the final inequality.
See im-results/pentagon-and-constant-width-agent57.md for the analytic
fixed-orientation reduction. Exact successful run: 254 intervals,
polygon area 78554245668264392668.
"""
from fractions import Fraction as F

P = [(0, 0), (10000000000, 0), (10459773236, 7346488852),
     (6663366372, 7573112739), (6408665091, 7585769874),
     (6135046320, 7596590139), (5960709884, 7602459856),
     (5786256516, 7607328420), (5611426417, 7611212866),
     (5436802894, 7614110477), (5262186815, 7616038824),
     (5087359335, 7617001983), (4912640665, 7617001983),
     (4737813185, 7616038824), (4563197106, 7614110477),
     (4388573583, 7611212866), (4213743484, 7607328420),
     (4039290116, 7602459856), (3864953680, 7596590139),
     (3591334909, 7585769874), (3336633628, 7573112739),
     (-459773236, 7346488852)]
TARGET = F(25331,12500)

def dotx(p,t): return p[0]+t*p[1]
def doty(p,t): return p[1]-t*p[0]
def mix(p,q,z): return tuple(F(a)+z*(b-a) for a,b in zip(p,q))
def rotate(p): return (p[1],-p[0])
def area(P):
    return sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(P,P[1:]+P[:1]))/F(2)

def bestpoint(P,t):
    A=min(P,key=lambda p:dotx(p,t))
    B=min(P,key=lambda p:doty(p,t))
    ma,mb=dotx(A,t),doty(B,t)
    best,W=F(-1),None
    for p,q in zip(P,P[1:]+P[:1]):
        x,y=dotx(p,t)-ma,doty(p,t)-mb
        dx,dy=dotx(q,t)-ma-x,doty(q,t)-mb-y
        a,b=dx*dy,x*dy+y*dx
        z=max(F(0),min(F(1),-b/(2*a))) if a<0 else F(int((x+dx)*(y+dy)>x*y))
        value=(x+z*dx)*(y+z*dy)
        if value>best: best,W=value,mix(p,q,z)
    return best/(1+t*t),A,B,W

def verify(P,target,depth=25):
    S=area(P)
    assert S==78554245668264392668
    N=len(P)
    for i in range(N):
        p,q=P[i],P[(i+1)%N]
        for k,r in enumerate(P):
            if k not in [i,(i+1)%N]:
                assert (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])>0
    count=0
    for j in range(4):
        def rec(l,r,d):
            nonlocal count
            mid=(l+r)/2
            v,A,B,W=bestpoint(P,mid)
            assert v>target*S/2
            x0,x1=W[0]-A[0],W[1]-A[1]
            y0,y1=W[1]-B[1],B[0]-W[0]
            c,b,a=x0*y0-target*S/2,x0*y1+x1*y0,x1*y1-target*S/2
            def pol(t): return a*t*t+b*t+c
            qmin=min(pol(l),pol(r))
            if a>0 and l<-b/(2*a)<r:
                qmin=min(qmin,c-b*b/(4*a))
            if min(x0+x1*l,x0+x1*r,y0+y1*l,y0+y1*r)>=0 and qmin>0:
                count+=1
                return
            assert d>0, "depth exceeded"
            rec(l,mid,d-1)
            rec(mid,r,d-1)
        rec(F(-1),F(1),depth)
        P=[rotate(p) for p in P]
    assert count==254
    print("PASS",target,"intervals",count,"area",S)

if __name__=="__main__":
    verify(P,TARGET)
