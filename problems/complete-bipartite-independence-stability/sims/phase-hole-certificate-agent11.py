"""Exact rational certificate for m=576828, unstable/stable/unstable gaps 756,757,758."""
from fractions import Fraction as F
from math import factorial

# Exact rational intervals for pi, exp and sin/cos (alternating series).
def atan_bounds(x, N=16):
    s=sum(((-1)**i*x**(2*i+1)/F(2*i+1) for i in range(N)),F(0))
    t=s+(-1)**N*x**(2*N+1)/F(2*N+1)
    return min(s,t),max(s,t)
a,b=atan_bounds(F(1,5)); c,d=atan_bounds(F(1,239))
PI0,PI1=F(314159,100000),F(314160,100000)
assert PI0<16*a-4*d<16*b-4*c<PI1

def exp_bounds(x,N=40):
    assert 0<=x<N+2
    s=sum((x**j/F(factorial(j)) for j in range(N+1)),F(0))
    rem=x**(N+1)/F(factorial(N+1))/(1-x/F(N+2))
    return s,s+rem

def g_bounds(m,k,x):
    A0,A1=exp_bounds(x)
    E0,E1=exp_bounds(F(k,m)*x)
    return A0*(E0-1),A1*(E1-1)

def sin_lower(t):return t-t**3/6

def cos_upper(t):return 1-t*t/2+t**4/24

def neglogcos_upper(t):return (t*t/2)/(1-t*t/2)

m=576828
# unstable at gap 756: odd ratio, exact U endpoint root.
k=756
assert m%k==0 and (m//k)%2==1
assert g_bounds(m,k,F(5))[1]<1
assert m*neglogcos_upper(PI1/k)<5
# strictly stable at gap 757. Any Re(w)>=1 root has x>=theta^2*m/2,
# and angular distance of k*theta to odd multiples of pi <= arcsin(exp(-x)).
k=757
eta=F(k,m)
T=lambda alpha:m*alpha**2/F(2*k*k)
assert T(2*PI0/3)>F('2.2')
for x,t,y in [('2.2','.112','4.61'),('4.61','.0101','4.935'),('4.935','.0073','4.94')]:
    x,t,y=F(x),F(t),F(y)
    assert exp_bounds(x)[0]*sin_lower(t)>1
    assert T(PI0-t)>y
assert g_bounds(m,k,F('5.1'))[0]>1
assert T(3*PI0-F('.0073'))>F('5.1')
# x>=4.94 -> A>139 and g=B-A>.909. Hence cos(q)>cos(.44)
# for q=pi-a, and sin(delta/2)<sin(.00155), delta=pi-a-b.
assert exp_bounds(F('4.94'))[0]>139
G=F('.909'); A=F(139)
assert g_bounds(m,k,F('4.94'))[0]>G
assert G-(1-G*G)/(2*A)>cos_upper(F('.44'))
assert (1-G*G)/(4*A*A)<sin_lower(F('.00155'))**2
# nearest odd lattice 761*pi or 763*pi; d=delta/eta+q would be smaller.
assert 761<F(m,k)<762
assert F('.0031')/eta+F('.44')<PI0*(F(m,k)-761)
# unstable at gap 758: choose above-center odd phase H=761*pi.
k=758
assert 760<F(m,k)<761
assert g_bounds(m,k,F(5))[1]<F('.98')
# At x=5, q=pi-a>0.1 (cos q <=g<.98<cos(.1)); d target <.1.
assert F('.98')<1-F('.1')**2/2
assert PI1*(761-F(m,k))<F('.1')
# Thus d(5)>d_target and d(X)=0: phase crossing at x>5.
assert m*neglogcos_upper(761*PI1/m)<5
print('PASS: exact rational certificates, m=576828, k=756 unstable, 757 strictly stable, 758 unstable')
