"""Exact rational identities for the degree-four two-support obstruction.

No numerical eigenvalues, optimization, or author certificate is used.
The dictionary operations verify identities in the two-variable Laurent
polynomial ring over Q.  They do not enumerate the enormous averaging box.
"""
from fractions import Fraction as F
import json

def clean(p):
    return {k:F(v) for k,v in p.items() if v}

def add(*polys):
    out={}
    for p in polys:
        for k,v in p.items(): out[k]=out.get(k,F(0))+v
    return clean(out)

def scale(p,c):
    return clean({k:v*c for k,v in p.items()})

def mul(p,q):
    out={}
    for (a,b),c in p.items():
        for (u,v),d in q.items():
            key=(a+u,b+v)
            out[key]=out.get(key,F(0))+c*d
    return clean(out)

def star(p):
    return {(-a,-b):c for (a,b),c in p.items()}

def norm_square(p): return mul(p,star(p))

one={(0,0):F(1)}
# Variables z,w represent the phases at primes 2,3.
P={(0,4):F(3,63),(1,3):F(-10,63),(2,2):F(45,63),
   (3,1):F(30,63),(4,0):F(-5,63)}
A={(0,3):F(16),(1,2):F(-27),(2,1):F(27),(3,0):F(-16)}
B={(0,1):F(1),(1,0):F(-1)}
C={(0,4):F(-1),(1,3):F(2),(2,2):F(-2),(3,1):F(2),(4,0):F(-1)}
left=scale(add(one,scale(norm_square(P),-1)),16*3969)
right=add(scale(norm_square(A),5),scale(norm_square(B),675),
          scale(norm_square(C),240))
assert left==right,add(left,scale(right,-1))

# These h produce a positive harmonic polynomial on the unit disk.
h=list(range(1,9))+list(range(8,0,-1))
lag=[sum(h[j]*h[j+k] for j in range(len(h)-k)) for k in range(len(h))]
assert lag[0]==408 and lag[1]==400
Sx={(j,0):F(t) for j,t in enumerate(h)}
Sy={(0,j):F(t) for j,t in enumerate(h)}
tail_sum={}
for l in range(1,len(h)):
    Tx={(j-l,0):F(h[j]) for j in range(l,len(h))}
    Ty={(0,j-l):F(h[j]) for j in range(l,len(h))}
    tail_sum=add(tail_sum,mul(Tx,Ty))
telescoping=add(mul(Sx,Sy),mul({(0,0):F(1),(1,1):F(-1)},tail_sum))
harmonic={(0,0):F(lag[0])}
for k in range(1,len(h)):
    harmonic[(k,0)]=F(lag[k])
    harmonic[(0,k)]=F(lag[k])
assert telescoping==harmonic,add(telescoping,scale(harmonic,-1))

# Prescribed integer moments, computed from literal prime monomials.
values={1:F(1),24:F(3,7),36:F(3,7)}
mean=sum(coeff*values.get(2**a*3**b,F(0)) for (a,b),coeff in P.items())
assert mean==F(25,49)
expected=F(lag[0])-2*mean*lag[1]
assert expected==-F(8,49)
# P^j is homogeneous of degree 4j. Only j=1 can meet the support of c.
assert all(a+b==4 for a,b in P)
assert all(n==1 or sum([a,b])==4 for (a,b),n in
           [((0,0),1),((3,1),24),((2,2),36)])

# Quantitative finite-box lift.  Every analytic SOS factor has degree <=60.
R=sum(abs(c) for c in P.values())
assert R==F(31,21)
norm_A=sum(abs(c) for c in A.values())
norm_B=sum(abs(c) for c in B.values())
norm_C=sum(abs(c) for c in C.values())
prefactor=F(5*norm_A**2+675*norm_B**2+240*norm_C**2,16*3969)
assert prefactor==F(3440,3969)<1
tail_bounds=[sum(F(h[j])*R**(j-l) for j in range(l,16)) for l in range(16)]
coefficient_mass_bound=tail_bounds[0]**2+prefactor*sum(t*t for t in tail_bounds[1:])
assert coefficient_mass_bound<2**24
degree=60
side=2**34
error_bound=F(2*degree*2**24,side)
assert error_bound==F(15,128)
finite_upper=expected+error_bound
assert finite_upper==-F(289,6272)<0

report={
    'sos_identity':'PASS',
    'sos_laurent_terms':len(left),
    'harmonic_tail_identity':'PASS',
    'harmonic_terms':len(harmonic),
    'h':h,
    'lag_coefficients':lag,
    'supported_quotients':[24,36],
    'correlations':'3/7',
    'mean_P':str(mean),
    'known_harmonic_moment':str(expected),
    'sum_squared_coefficient_norm_bound':'<2^24 (exact rational check)',
    'maximum_SOS_degree':degree,
    'averaging_box_side':side,
    'boundary_error_upper':str(error_bound),
    'finite_variance_average_upper':str(finite_upper),
    'scope':'Exact finite algebra; the finite-box covariance comparison is proved in the manuscript.'
}
print(json.dumps(report,indent=2))
