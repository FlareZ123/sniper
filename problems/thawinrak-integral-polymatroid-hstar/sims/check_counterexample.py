"""Exact certificate for Thawinrak Conjecture 6.3; Python standard library only.
The direct lattice-point count and closed binomial numerator are independent.
All evaluations use integers; no approximate roots or floats.
"""
from math import comb
import sys

def C(n,k):return comb(n,k) if 0<=k<=n else 0

def J(a,b):return [C(a,k)*C(b,k) for k in range(min(a,b)+1)]
def T(s,N):return [0]+[C(s+1,k+1)*C(N-s-2,k) for k in range(min(s,N-s-2)+1)]
def closed(a,b,c,slack=True):
    N=a+b+c+int(slack)
    h=[0]*(N+1)
    for k,v in enumerate(J(a-1,N-a-1)):h[k]+=v;h[k+1]-=v
    for s in range(b,N-a):
        for k,v in enumerate(T(s,N)):h[k]+=v
    for s in range(c):
        for k,v in enumerate(T(s,N)):h[k]-=v
    while len(h)>1 and h[-1]==0:h.pop()
    return h

def violation(m,s,N):
    # Sum over the total b of the coordinates OUTSIDE the violating class.
    # Exactly m terms; ratio recurrences are integer binomial identities.
    a=C(2*m+s-1,s-1);b=1;v=0
    for i in range(m):
        v+=a*b
        a=a*(2*m-i)//(2*m-i+s-1)
        b=b*(i+N-s)//(i+1)
    return v

def direct(a,b,c,slack=True):
    N=a+b+c+int(slack)
    E=[C(2*m+N-1,N-1)-sum(violation(m,s,N) for s in (a,b,c)) for m in range(N)]
    W=[(-1)**j*C(N,j) for j in range(N)]
    H=[sum(W[j]*E[k-j] for j in range(k+1)) for k in range(N)]
    while len(H)>1 and H[-1]==0:H.pop()
    return H

def evaluate(p,u,v):
    # After processing degree i, A=v^i P(u/v), B=v^(i-1)P', C=v^(i-2)P''.
    A=p[-1];B=D=0;power=1
    for h in p[-2::-1]:
        D=D*u+2*B;B=B*u+A;power*=v;A=A*u+h*power
    return A,B,D

def certify():
    h=closed(561,600,3)
    assert len(h)==565 and h[0]==1 and h[-1]>0
    assert h[:6]==[1,340083,28815485040,1081372167992840,22747969057601200050,305199074904140644867640]
    u,v=-120341,79524000
    A,B,D=evaluate(h[::-1],u,v)
    assert B*B<A*D
    # Independent explicit rational interval bounds on Q(x)=Hrev(-x/d^2)/h_d.
    d=564;den=v**d*h[-1]
    assert 246*den < A*10**14 < 247*den
    # Q' = -B/(v^(d-1)*h_d*d^2), Q'' = D/(v^(d-2)*h_d*d^4).
    assert abs(B)*10**17 < 124*v**(d-1)*h[-1]*d*d
    assert D*10**13 > 114*v**(d-2)*h[-1]*d**4
    print('degree 564; exact Laguerre sign NEGATIVE; strict normalized intervals PASS',flush=True)
    if '--full' in sys.argv:
        h2=direct(561,600,3)
        assert h2==h
        print('ALL 1165 direct Ehrhart finite differences agree with the closed numerator',flush=True)
    for a in range(1,6):
        for b in range(1,6):
            for c in range(1,5):
                for slack in (False,True):assert closed(a,b,c,slack)==direct(a,b,c,slack)
    print('200 independent small base/independence numerator checks PASS',flush=True)

if __name__=='__main__':certify()
