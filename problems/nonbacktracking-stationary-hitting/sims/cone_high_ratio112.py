"""Exact coefficient certificate for the high-imbalance cubic trace gate.
Requires SymPy; no floating-point arithmetic or graph enumeration.
The matrix/Green bridge is given in q1-cone-high-ratio-trace-agent112.md.
"""
from fractions import Fraction
from math import comb, lcm
from sympy import QQ
from sympy.polys.fields import field

F,b,n,q=field('b,n,q',QQ)
u=1-4*n
W=b+(1-3*n)*q
w=n*q/W
t=n*q/(1+q)
h=q/(1+q)
v=w*u/(b+n)
E=n*q*u*(1+q)/(W*(b+n+q*u)+n*q*u*(1+q))
Gi=1/(1-t-w)
Go=1/(1-t-v)
ci=1/(1-2*w)
co=1/(1-2*v)
c=1/(1-w-v)
Lq=q*n*Gi+q*ci+b*c
goq=q*n*Go+q*b*c+(b+q*n)*(b+n)*co/u
Zh=(w*w*(1/n-2+(1-h)/(1-t))-h*(1+n-2*t-2*n*w)*E)/(n*n*q*q)
theta=(Lq*Lq*Zh-3*ci)*goq/(c*c)
# Check the algebraic identities against the original normalized Green scalars.
D=(1-t-w)*(w+t-2*t*E)
U=(1-2*t)*t*(1-E)+(w-t)**2
Q=(1-t-w)*(h+(1-h)*w/(1-t))
A=Q-U/n
assert D-U==(1-2*w)*(w-t*E)
assert A==w-(1/n+(1-h)/(1-t))*w*w+h*(1-2*t)*E
assert (D-U-A)==n*n*q*q*Zh
# The cancelled numerator vanishes at q=0 with denominator nonzero on the box.
assert (theta.numer-(b*(1-b)).numer*theta.denom).evaluate(2,0)==0

def transform(P,intervals):
    """Clear positive denominator of x_i=(l_i+r_i t_i)/(d_i(1+t_i)).
    Returns integer coefficients scaled by one positive common factor.
    Homogeneous interpretation includes both endpoints of every interval.
    """
    scale=lcm(*(c.denominator for c in P.values()))
    p={m:int(c*scale) for m,c in P.items()}
    assert all(c*scale==p[m] for m,c in P.items())
    for a,(l,r,d) in enumerate(intervals):
        deg=max(m[a] for m in p)
        poly=[[] for i in range(deg+1)]
        for i in range(deg+1):
            coeff=[0]*(deg+1)
            for j in range(i+1):
                for k in range(deg-i+1):
                    coeff[j+k]+=comb(i,j)*l**(i-j)*r**j*comb(deg-i,k)*d**(deg-i)
            poly[i]=[(j,x) for j,x in enumerate(coeff) if x]
        pp={}
        for m,c in p.items():
            for j,x in poly[m[a]]:
                m1=m[:a]+(j,)+m[a+1:]
                pp[m1]=pp.get(m1,0)+c*x
        p={m:c for m,c in pp.items() if c}
    return p

def sign_box(P,intervals):
    z=transform(P,intervals)
    degrees=tuple(max(m[i] for m in z) for i in range(3))
    # Full dense nonzero array: homogeneous transform stays strictly signed
    # even when some projective endpoint coordinate is zero.
    # On the actual domain n,q>0, the upper homogeneous coordinates
    # for n,q are positive. All corner choices for beta then have a
    # nonzero strictly signed monomial at the upper n,q degrees.
    assert (0,degrees[1],degrees[2]) in z
    assert (degrees[0],degrees[1],degrees[2]) in z
    assert degrees==tuple(max(m[i] for m in P) for i in range(3))
    s=1 if z[(0,degrees[1],degrees[2])]>0 else -1
    assert all(s*c>0 for c in z.values())
    print('coefficient array:',degrees,len(z),'sign',s)
    return s

for bound,N,count in [(b*(1-b)+q,1000,4320),
                      (b*(1-b)+q*((1-b)**2+64*n),100,4545)]:
    box=[(4,63,84),(0,1,N),(0,1,1)] # beta in [1/21,3/4]
    P=bound.numer*theta.denom-bound.denom*theta.numer
    assert all(m[2]>=1 for m in P)
    P1=P//q.numer
    assert P1*q.numer==P
    s=sign_box(theta.denom,box)
    assert sign_box(P1,box)==s
    assert len(transform(P1,box))==count
    print('PASS theta bound for X >=',N, 'and Y >= X:',bound)

# P(K,N,b,X) = 4 K N^3 X^3 times the lower-minus-upper gap after
# replacing sqrt(18) by 17/4 and sqrt(X) by N, and q by 1/K.
G,B,X,L,R=field('B,X,L,R',QQ)
def gap(K,N,B,X):
    return 12*K*N**3*B**2*(X-2*B)-(K*N**2*B*(X-B)+N**2*(X-B)**2+64*X**2)*(8*N*B+17*X)

# L=21*b-X, R=u*X-v*b. D=21*u-v>0 and
# D*b=u*L+R, D*X=v*L+21*R.
sectors=[(100,250,1,5),(300,150,1,5),(200,200,2,9),
         (400,500,6,25),(1000,1000,49,200)]
assert 17**2>18*4**2
for K,N,u,v in sectors:
    D=21*u-v
    assert D>0 and N*N>=100
    P=gap(K,N,u*L+R,v*L+21*R)
    cfs=[P.numer.get((0,0,3-j,j),0) for j in range(4)]
    assert len(P.numer)==4 and all(c>0 for c in cfs) and P.denom==1
    print('sector',K,N*N,f'{u}/{v}', 'homogeneous coefficients',list(map(int,cfs)))
print('PASS: exact high-ratio scalar certificates and all five sector gates.')
