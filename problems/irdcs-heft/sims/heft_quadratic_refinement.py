"""Exact derivations for the Agent44 IRDCS-heft quadratic refinement.

No finite_bound calls, no cover enumeration, and no short-length census.
Requires the unchanged Agent50 heft_certificate.py alongside this script.
"""
from fractions import Fraction as F
from hashlib import sha1
from importlib.util import spec_from_file_location, module_from_spec
from pathlib import Path
from math import isqrt

p = Path(__file__).with_name("heft_certificate.py")
raw = p.read_bytes()
want = "1ab66f4e47bda3d7c88021d5f502520ad156b20f"
assert sha1(b"blob "+str(len(raw)).encode()+b"\0"+raw).hexdigest() == want
spec = spec_from_file_location("heft_original_pinned", p)
h = module_from_spec(spec)
spec.loader.exec_module(h)  # Its guarded __main__ and finite census do not run.

# Reconstruct the already-defined rational majorant to derive a new invariant.
knots = sorted(
    {h.T0, F(1,2), F(1)}
    | {F(j,200) for j in range(201) if h.T0 <= F(j,200)}
    | {F(d,40*l) for d in range(1,41) for l in range(1,15)
       if h.T0 <= F(d,40*l) <= 1}
)
q = []
for i,t in enumerate(knots):
    e = max(h.tangent_error(t,(t+knots[j])/2)
            for j in (i-1,i+1) if 0 <= j < len(knots))
    q.append(F(h.ceil_scaled(max(0,h.mmax(t)-1/t+e),10**6),10**6))
assert q[0] == q[-1] == 0
knots.insert(0,F(0)); q.insert(0,F(0))
I = sum((v-u)*(a+b)/2 for u,v,a,b in zip(knots,knots[1:],q,q[1:]))
slopes = [(b-a)/(v-u) for u,v,a,b in zip(knots,knots[1:],q,q[1:])]
# Include both endpoint slope jumps for the zero extension explicitly.
jumps = [b-a for a,b in zip([F(0)]+slopes,slopes+[F(0)])]
VQ = sum(max(F(0),d) for d in jumps)
assert sum(jumps) == 0
assert I == F(2174577,320000000)
assert VQ == F(86983,6250)
L = h.AREA-I
C = VQ/8
assert L == F(315393423,320000000)
assert C == F(86983,50000)
print("integral_Q",I,"positive_slope_variation_Q",VQ)
print("endpoint_slope_jumps",jumps[0],jumps[-1])
print("quadratic_bound",L,"minus",C,"/ n^2")

# Exact coefficients of the analytic periodic midpoint-error identity.
# This evaluates a rational formula indexed by n mod40, not any A_n sample.
delta = [h.SLOPES[0]-h.SLOPES[-1]]
delta += [b-a for a,b in zip(h.SLOPES,h.SLOPES[1:])]
assert len(delta) == 40 and sum(delta) == 0
def periodic_B2(x):
    x -= x.numerator//x.denominator
    return x*x-x+F(1,6)
E = [-sum(d*periodic_B2(F(r*j,40)+F(1,2))
          for j,d in enumerate(delta))/2 for r in range(40)]
D = [0,2164,96,421,344,525,524,821,776,359,1500,
     689,776,951,534,725,644,676,516,834,900]
assert E[:21] == [F(v,2500) for v in D]
assert all(E[r] == E[(-r)%40] for r in range(40))
assert min(E) == 0
print("midpoint_coefficients_2500E_r_for_r_0_to_20",D)
print("PASS: exact periodic formula proves A_n >= A for every n >= 1")

# New all-n quadratic estimate, with exact least sufficient tail thresholds.
for target in [F(49,50),F(197,200),F(39893,40500),F(1971,2000),F(616,625)]:
    z = C/(L-target)
    n = max(1,isqrt(z.numerator//z.denominator))
    while L-C/F(n*n) < target:n += 1
    assert n == 1 or L-C/F((n-1)**2) < target
    print("target",target,"holds_for_all_n_at_least",n)

# Reuse, without recomputing, the already certified original short minimum.
short_min = F(39893,40500)
old_tail_400 = h.AREA-F(68,10000)-F(201,1000)/400-h.POS/(8*400**2)
assert old_tail_400 > short_min > F(197,200)
print("old_tail_400_minus_certified_short_min",old_tail_400-short_min)
print("uniform_improvement",short_min,"increment",short_min-F(197,200))

# A two-point obstruction to eliminating all penalties by scaling this f.
def f(x):
    return F(h.fnum(40*x.numerator,x.denominator),1000*x.denominator)
t = F(377,840)
weight = f(F(1,4))+f(F(1,4)+t)
assert weight == F(1131,500)
assert t*weight == F(142129,140000)
scaled_area_ceiling = h.AREA/(t*weight)
assert scaled_area_ceiling == F(138936,142129) < F(49,50)
print("zero_penalty_rescaling_area_ceiling",scaled_area_ceiling)
print("PASS: all new exact derivations; no short-length census was invoked")
