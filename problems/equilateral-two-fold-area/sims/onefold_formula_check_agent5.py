from fractions import Fraction as Q
import random, math

def area(P):
    return abs(sum(p[0]*q[1]-p[1]*q[0] for p,q in zip(P,P[1:]+P[:1])))/2 if P else Q(0)
def clip(P,a,b,c):
    if not P: return []
    N=[]
    s=P[-1]; fs=a*s[0]+b*s[1]+c
    for t in P:
        ft=a*t[0]+b*t[1]+c
        if fs*ft<0:
            h=fs/(fs-ft)
            N.append((s[0]+h*(t[0]-s[0]),s[1]+h*(t[1]-s[1])))
        if ft>=0:N.append(t)
        s,fs=t,ft
    return N

def overlap(T,w):
    R=[(u,w-v) for u,v in reversed(T)]
    P=T
    for s,t in zip(R,R[1:]+R[:1]):
        a,b=s[1]-t[1],t[0]-s[0]
        P=clip(P,a,b,-a*s[0]-b*s[1])
    return area(P)

def check(t,m):
    T=[(Q(0),Q(0)),(Q(1),m),(t,m*t+1)]
    x,y=2*m*t,2*m*(1-t)
    W=sorted({Q(0),x,x+1,x+2,x+y})
    best=Q(0)
    for l,r in zip(W,W[1:]):
        f0,f1,f2=overlap(T,l),overlap(T,(l+r)/2),overlap(T,r)
        a=2*(f0+f2-2*f1)/(r-l)**2
        b=(f2-f0)/(r-l)-a*(r-l)
        best=max(best,f0,f2)
        if a<0 and 0<-b/(2*a)<r-l:best=max(best,f0-b*b/(4*a))
    prediction=1/(x+2+abs(y-1))
    w=x+1+(y-1)/(x+y+1) if y>=1 else x+y+(1-y)*(2-y)/(x-y+3)
    assert best==prediction and overlap(T,w)==prediction,(t,m,best,prediction,w)

rng=random.Random(92085)
for i in range(500):check(Q(rng.randrange(1,100),100),Q(rng.randrange(0,200),rng.randrange(1,40)))
for t in [Q(1,100),Q(1,2),Q(99,100)]:
    for m in [Q(0),Q(1,2)/(1-t),Q(1)/(1-t)]:check(t,m)
print('PASS exact polygon checks, 509 cases')

def value(V,theta):
    cs,ss=math.cos(theta),math.sin(theta)
    A,B,C=sorted((p*cs+q*ss,-p*ss+q*cs) for p,q in V)
    t=(B[0]-A[0])/(C[0]-A[0]); z=C[1]-A[1]; h=B[1]-A[1]-t*z
    if h*z<0:t=1-t
    m=abs(z/h)
    x,y=2*m*t,2*m*(1-t)
    return 1/(x+2+abs(y-1))
for i in range(300):
    V=[(0,0),(1,0),(rng.uniform(-1,2),rng.uniform(.02,2))]
    A,B,C=sorted(math.dist(V[i],V[(i+1)%3]) for i in range(3))
    pred=max(B/(B+C),A/(A+B),C*C/(2*C*C+B*B-A*A))
    best=max(value(V,(j+.123)*math.pi/1000) for j in range(1000))
    assert best<=pred+1e-10,(V,best,pred)
print('PASS 300 triangle scans, 300000 directions')
