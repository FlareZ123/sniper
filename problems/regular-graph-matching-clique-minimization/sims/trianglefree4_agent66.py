"""Exact rational identities in Agent 66's triangle-free degree-four theorem.
Run with Python 3 and SymPy; no numerical sampling.
"""
import sympy as s
z = s.symbols("z")
rat = s.cancel
L7 = 1/(1+3*z)
U6 = rat(1/(1+z*L7))
L5 = rat(1/(1+3*z*U6))
U4 = rat(1/(1+2*z*L5))
U4g = rat(1/(1+3*z*L5))
D4 = rat(U4-U4g)
L3 = rat(1/(1+3*z*U4))
U2 = rat(1/(1+3*z*L3))
L1 = rat(1/(1+3*z*U2))
U0 = rat(1/(1+4*z*L1))
T2 = rat(3*z*L3**2*(U4+2*D4))
c2 = rat(U2**2*z/(1+U2*z*T2))
T0 = rat(12*z*L1**2*c2*T2)
c0 = rat(U0**2*z/(1+U0*z*T0))
B = rat(c0*z*L1**2*c2*z*L3**2*D4)
K = 1+10*z+15*z*z
q = (1+6*z+3*z*z)/K
D = 1+22*z+161*z**2+452*z**3+393*z**4
V = 1+18*z+101*z**2+192*z**3+81*z**4
P = (1+2*z)*(1+4*z)*(1+7*z+9*z*z)*(1+9*z+17*z*z)*(
    1+11*z+27*z*z)*(1+13*z+39*z*z)*V
r = [1,77,2715,58126,844739,8825571,68479442,401962453,
     1801074048,6170092739,16075796494,31448742465,45163984287,
     45879695442,30963050199,12335014611,2167970913]
R = sum(c*z**i for i,c in enumerate(r))
f = [1,82,3102,71840,1139794,13134888,113734215,755057570,
     3886674552,15584333890,48624519320,117277372158,215867574995,
     296975377512,295601742378,202143365370,86841552006,19522006182,
     1325984661]
F = (1+5*z-3*z*z)*R+5*z*z*P*K
assert rat(U0-V/D) == 0
assert rat(B-z**5*(1+z)*P/(D*R)) == 0
assert rat(q-U0+60*B-12*z**3*(1+z)*F/(K*D*R)) == 0
assert list(reversed(s.Poly(F,z).all_coeffs())) == f
assert all(c>0 for c in r+f)
assert all((4-k)*k<=4 for k in range(5))
print("All three rational identities, all positive coefficients, and pentagon factor verified.")
