"""Exact certificates for Sokal 1.6. Standard library only, no floats.
See logconvexity-agent114.md for the analytic bridge from these checks.
"""
from fractions import Fraction as F

# Jacobi product estimates: q modulus <= 2/5, y=q*x modulus 8/5.
t=F(2,5); Y=F(8,5); R=F(9,25); C=F(11)
qprod=(1-t)*(1-t**2)*(1-t**3)*(1-t**4/(1-t))
xprod=(Y/t-1)*(Y-1)*(1-Y*t)*(1-Y*t**2)*(1-Y*t**3)*(1-Y*t**4/(1-t))
yprod=1-t**2/(Y*(1-t))
negative_tail=t**2/Y/(1-t**3/Y)
assert qprod*xprod*yprod>negative_tail
assert 4*Y**2<C

# Coefficients of q-y+y^2-q*y^3+q^3*y^4-...=0 with y(0)=0 or 1.
# For a row at degree n, first set y_n=0, compute all powers, then
# use f_y(0,y_0)=2*y_0-1 and update the powers' linear terms.
def root(N,c0):
    K=2
    while (K-1)*(K-2)//2<=N: K+=1
    K-=1
    c=[c0]+[0]*N
    P=[[int(k==0 or c0==1)]+[0]*N for k in range(K+1)]
    for n in range(1,N+1):
        for k in range(2,K+1):
            P[k][n]=c0*P[k-1][n]+sum(c[i]*P[k-1][n-i] for i in range(1,n))
        f=int(n==1)+P[2][n]
        for k in range(3,K+1):
            e=(k-1)*(k-2)//2
            if e>n:break
            f+=(-1)**k*P[k][n-e]
        c[n]=f if c0==0 else -f
        P[1][n]=c[n]
        for k in range(2,K+1): P[k][n]+=k*c0**(k-1)*c[n]
        assert int(n==1)-c[n]+sum((-1)**k*P[k][n-(k-1)*(k-2)//2] for k in range(2,K+1) if (k-1)*(k-2)//2<=n)==0
    return c

N=120
x=root(N,0);y=root(N,1)
z=[a-b for a,b in zip(x,y)]
d=[sum(z[i]*z[n-i] for i in range(n+1)) for n in range(N+1)]
assert d[:5]==[1,-2,-1,-4,-7]

def poly(q):
    a=F(0)
    for c in reversed(d):a=a*q+c
    return a

def tail(r):return C*(r/t)**(N+1)/(1-r/t)
def dtail(r):
    h=r/t
    return C/t*h**N*((N+1)-N*h)/(1-h)**2
assert tail(R)<F(1,1000)
L=sum(n*abs(d[n])*R**(n-1) for n in range(1,N+1))
assert L<12
# Real root location and negative derivative on the complete real interval.
lo=F(309,1000);hi=F(31,100)
assert poly(lo)>tail(lo)
assert poly(hi)<-tail(hi)
a=F(3,10);b=F(8,25)
upper=sum(n*d[n]*(a if d[n]<0 else b)**(n-1) for n in range(1,N+1))+dtail(b)
assert upper<-5

# Rational polygon evaluation along circle |q|=R, 4 quadrants. Each consecutive
# arc is within distance 2R/M of its starting q by Cayley parameterization.
# Return exact numerator of P(q) over den^N (positive).
def value(A,B,den):
    real,imag=d[-1],0
    p=1
    for c in reversed(d[:-1]):
        p*=den
        real,imag=real*A-imag*B+c*p,real*B+imag*A
    return real,imag,p
M=64
points=[]
for j in range(4):
    for k in range(M):
        A=9*(M*M-k*k);B=18*M*k;den=25*(M*M+k*k)
        for _ in range(j): A,B=-B,A
        ar,ai,p=value(A,B,den)
        assert 25*(ar*ar+ai*ai)>p*p # |P|>1/5
        points.append((ar,ai))
assert 12*2*R/M+tail(R)<F(1,5)
# Positive real-axis crossings of oriented polygon, with half-open conventions.
winding=0
for (a,b),(c,e) in zip(points,points[1:]+points[:1]):
    det=a*e-c*b
    if b<=0<e and det>0:winding+=1
    if e<=0<b and det<0:winding-=1
assert winding==1

# Explicit moment lower bound for n>=300 and outer contour error.
ratio=F(31,36);n=300
assert F(31,100)/F(49,50)<F(8,25)
assert 5*(F(31,36)**(n-1))<1
assert 50*ratio**(n-1)*131072*n**5<1
assert ratio*F(n+1,n)**5<1
# Exact prefix including all n<300; x=q*xi.
a=root(300,0)[1:]
assert len(a)==300 and all(v>0 for v in a)
assert [n for n in range(1,299) if a[n-1]*a[n+1]==a[n]**2]==[2]
assert all(a[n-1]*a[n+1]>=a[n]**2 for n in range(1,299))
# n=299 needs a_300 as well. (Compute through q^301.)
a=root(301,0)[1:]
assert a[298]*a[300]>a[299]**2
print('PASS: Jacobi separation, one discriminant zero in |q|<9/25, real derivative <-5, cutoff 300, finite log-convexity n=1..299')
