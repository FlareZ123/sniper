#!/usr/bin/env python3
"""Generate concrete Lean integer-polynomial obligations from the independent
analytic coefficient bounds. The kernel checks the polynomial inequality;
the coefficient enclosure theorem remains a stated external analytic input.
"""
from fractions import Fraction as Q
from rigorous_ml69 import S, N, ALO, AHI, lowerpoly, coeffs, ceildiv

print('import MLPoly69\nnamespace MLPoly69\nset_option maxRecDepth 100000\nset_option maxHeartbeats 0')

def polydef(name, vals):
    print('def '+name+' : List Int := ['+',\n  '.join(map(str,vals))+']')

def targetint(q):return ceildiv(q.numerator*S,q.denominator)

for name,a,b,t in [('critical_old',Q('1.59911520630'),32,Q(7,10**12)),('critical_lo',ALO,32,Q(1,10**20)),('at_16',Q(8,5),11,Q(1,1000))]:
    c=lowerpoly(a,a);polydef(name,[i.l for i in c]);T=targetint(t)
    print(f'def {name}_target : Int := {T}')
    print(f'theorem {name}_checked : cert (affine {b} {b} 2 (addConst (-{name}_target) {name})) 40 = true := by decide')
    print(f'theorem {name}_positive (x : Rat) (hx : 0 ≤ x) (hb : x ≤ {b}) : ({name}_target : Rat) < eval {name} x :=\n  threshold_sound {name} {b} {name}_target 40 (by decide) {name}_checked x hx hb')
    print(f'#print axioms {name}_positive')
for name,a,x,t in [('critical_hi',AHI,Q('14.00869902555538'),Q(1,10**20)),('negative_16',Q(8,5),Q(14),Q(1,10000)),('negative_18',Q(9,5),Q(49,5),Q(1,100))]:
    cs=coeffs(a);vals=[cs[k][0].h if k%2==0 else -cs[k][0].l for k in range(N+2)]
    polydef(name,vals);T=targetint(t)
    # Upper polynomial exact point evaluation gives strict negativity.
    print(f'theorem {name}_checked : eval {name} ({x.numerator}/{x.denominator} : Rat) < (-{T} : Rat) := by decide')
    print(f'#print axioms {name}_checked')
print('end MLPoly69')
