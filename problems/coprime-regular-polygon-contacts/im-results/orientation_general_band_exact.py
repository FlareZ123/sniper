"""Exact rational identities used in orientation-general-band-agent34.md.

Standard-library arithmetic only. This verifies the displayed polynomial
identities, positivity-by-shift certificates, and cutoff arithmetic. It does
not certify the imported trigonometric inequalities, real analysis, or the
continued-fraction certificate needed for the n<=102610 corollary.
"""
from contextlib import redirect_stdout
from io import StringIO
from fractions import Fraction as F
import json

# Reuse the already audited exact rational-function utility; importing it also
# reruns its separate finite certificate. Its report is suppressed here.
with redirect_stdout(StringIO()):
    from orientation34_exact import RationalFunction

u = RationalFunction((0, 1))
checks = []

def same(name, a, b):
    assert (a-b).zero(), name
    checks.append(name)


def shifted(name, p, shift, coefficients):
    assert all(c > 0 for c in coefficients)
    q = RationalFunction((0,))
    for i, c in enumerate(coefficients):
        q += c*(u-shift)**i
    same(name, p, q)

# Critical upper and lower root bounds.
U = 3*(1-5*u/(u-3)**2)*(1-15/(u-3)**2)-F(5,2)*u*(u-9)/(u-3)**2
P = u**4-27*u**3+99*u**2+477*u-324
same('critical upper rational identity', U, P/(2*(u-3)**4))
shifted('critical upper positive shift', P, 25, [42226,17302,1824,73,1])
L = 2-F(9,4)*u*(u-4)/(u-2)**2+F(25,12)*u*(u*u-16)/(u-2)**4
P = (u+4)*(3*u**3-61*u*u+208*u-96)
same('critical lower rational identity', L, -P/(12*(u-2)**4))
shifted('critical lower positive shift', P, 25, [401766,94561,7539,251,3])

# Derivative lower bound, now using u as the variable x=s0^2.
a=1-u/2+u*u/24-u**3/720
b=1-u/6+u*u/120
P=28800*(a-F(2,3)*b-u*b*b/2)
Q=RationalFunction((0,))
coefficients=[F(787168,3125),F(2655536,125),F(126544,25),F(3088,5),38,1]
assert all(c>0 for c in coefficients)
for i,c in enumerate(coefficients):Q += c*(F(2,5)-u)**i
same('derivative lower positive shift',P,Q)

# Upper derivative bound.
P=(u-3)**3-20*(u-3)**2-25*u
shifted('derivative upper positive shift',P,25,[343,547,46,1])

# Cancellation upper bound E<69/50.
Eup=6-F(49,10)*(u*u-7*u+36)/(u-3)**2+F(25,6)*u*u*(u+2)/(u-3)**4
P=150*(u-3)**4*(F(69,50)-Eup)
shifted('E upper positive shift',P,25,[3357,263429,42973,2336,42])

# Cancellation lower bound E>2/3 for rho>=2/K.
B2=(u*u-2*u+16)/(2*(u-2)**2)
B4=(u**3+2*u*u-16*u+64)/(24*(u-2)**4)
B6=(u+2)*u**3/(720*(u-2)**6)
Elow=6-F(99,10)*B2+96*B4-1000*B6
P=180*(u-2)**6*(Elow-F(2,3))
shifted('E lower positive shift',P,25,[949405389,754804784,132713871,10368228,416639,8460,69])

# Optimal uniform cosine-ratio constant.
r=1-F(27,5)/(u+2)
same('optimal ratio cubic coefficient',((u+2)*r+4-u)/6,RationalFunction((F(1,10),)))
P=27*(u-1)*(2*u-1)-50*u*(u+2)
same('optimal ratio comparison numerator',P,4*u*u-181*u+27)
assert 4*49*49-181*49+27>0 and 8*49-181>0

# Final rational margins and the finite outer-side cutoff.
assert F(69,50)+F(27,250)==F(186,125)<F(3,2)
assert F(1,36)-F(1,480)-F(7,40000)-F(1,40)==F(187,360000)>0
assert F(99,40)-F(121,49)==F(11,1960)>F(1,1000)
assert F(55,4*250000)+F(165,4*250000**2)<F(1,1000)
assert (40*503)//99==203
assert 503*(203+1)-1==102611
assert (102610-1)//4==25652
checks.append('rational margins and outer-side cutoff')

print(json.dumps({'status':'PASS','checks':checks,'count':len(checks),
                  'scope':'Exact finite algebra only; analytic proof remains the manuscript; uniform cutoff also requires the separate CF certificate'},indent=2))
