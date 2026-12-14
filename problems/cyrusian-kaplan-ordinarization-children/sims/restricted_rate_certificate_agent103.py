"""Independent exact rational certificate for the restricted negative-run rate.
All asserted comparisons use fractions. Trial profiles are literal decimals;
no iterative solver or floating-point accuracy is assumed.
"""
from fractions import Fraction as Q
from decimal import Decimal, localcontext

N = 32
h = Q(1,N)
lam = Q(392454,10**6)
p_lo = Q(6180339887498948482045868343656381177203,10**40)
p_hi = p_lo+Q(1,10**40)
assert p_lo>0 and p_hi<1
assert p_lo*p_lo+p_lo<1<p_hi*p_hi+p_hi
q_lo,q_hi=1-p_hi,1-p_lo
U = [Q(x,10**6) for x in (460133,457088,454047,451008,447973,444942,441916,438893,435875,432862,429854,426851,423853,420861,417875,414894,412394,410373,408360,406354,404357,402367,400385,398411,396446,394488,392539,390598,388665,386741,384825,382917)]
V = [Q(x,10**6) for x in (681282,679713,678134,676545,674947,673340,671723,670097,668461,666816,665161,663497,661824,660141,658449,656748)]
B = [Q(1)]*(N//2)+V
assert len(U)==N and len(V)==N//2
assert all(0<x<1 for x in U+V)

def log_point(x):
    """Taylor bound, alternating sign handled by a symmetric enclosure."""
    assert x>0
    z=(x-1)/(x+1)
    terms=30
    s=2*sum((z**(2*k+1)/Q(2*k+1) for k in range(terms)),Q(0))
    err=2*abs(z)**(2*terms+1)/(Q(2*terms+1)*(1-z*z))
    return s-err,s+err

def log_interval(x,y):
    assert 0<x<=y
    return log_point(x)[0],log_point(y)[1]

def entropy(u,r0,r1):
    a,b=log_interval(u/r1,u/r0)
    c,d=log_interval((1-u)/(1-r0),(1-u)/(1-r1))
    return u*a+(1-u)*c,u*b+(1-u)*d

def gradient(u,r0,r1):
    return log_interval(u*(1-r1)/((1-u)*r1),u*(1-r0)/((1-u)*r0))

W=[Q(1)]
for u in U: W.append(W[-1]+h*(u-1))
A=[Q(0)]*(N+1)
for i in reversed(range(N)): A[i]=A[i+1]+h*B[i]
F=h*sum((B[i]*(W[i]+W[i+1])/2 for i in range(N)),Q(0))
assert F>0
ent=[entropy(u,q_lo,q_hi) for u in U]+[entropy(v,p_lo,p_hi) for v in V]
J_lo=h*sum((x[0] for x in ent),Q(0)); J_hi=h*sum((x[1] for x in ent),Q(0))
a_lo,a_hi=-log_point(p_hi)[1],-log_point(p_lo)[0]

# For r(x)=lambda*S(x)-g, S affine with endpoint S0,S1,
# integral r^2 = h/3*(r0^2+r0*r1+r1^2). As a function of g
# it is convex, hence bounded by its two endpoint values even when
# g is only known to be in the given rational interval.
def residual_integral_upper(s0,s1,g0,g1):
    def moment(g):
        x,y=lam*s0-g,lam*s1-g
        return h*(x*x+x*y+y*y)/3
    return max(moment(g0),moment(g1))
r2=sum((residual_integral_upper(A[i],A[i+1],*gradient(u,q_lo,q_hi)) for i,u in enumerate(U)),Q(0))
r2+=sum((residual_integral_upper(W[i],W[i+1],*gradient(v,p_lo,p_hi)) for i,v in enumerate(V,N//2)),Q(0))
# Strong convexity and the bilinear norm bound give
# a+J-lambda F >= a+J0-lambda F0 - r^2/(4*(2-lambda/2)).
# Consequently C^2 >= 4*lambda*c_lo by AM-GM.
c_lo=a_lo+J_lo-lam*F-r2/(4*(2-lam/2))
assert c_lo>0 and a_hi+J_hi>0
L2=4*lam*c_lo
U2=(a_hi+J_hi)**2/F
lo,hi=Q(618799,10**6),Q(618803,10**6)
assert lo*lo<L2 and U2<hi*hi
assert L2<=U2
print('PASS: 0.618799 < C* < 0.618803')
# Optional readable diagnostics only; not used in any assertion.
with localcontext() as ctx:
    ctx.prec=25
    def D(x): return Decimal(x.numerator)/Decimal(x.denominator)
    print('F =', F)
    print('residual squared upper =', D(r2))
    print('lower bound =', D(L2).sqrt())
    print('upper bound =', D(U2).sqrt())
