import Lean

/-! Exact rational/integer bookkeeping for the exceptional-kernel drift
    counterexample. The probabilistic and lifting proofs remain prose. -/
namespace ExceptionalKernel32

-- b=(3/2,-3/4,-3/4), scaled by 4, and a=1+b.
theorem zero_edge_sum : (6 : Int) - 3 - 3 = 0 := by decide

theorem equal_incidence : (10 : Int) = 10*1 := by decide

-- T=sum b^2=54/16; numerator of 3 sum b^3-T^2/2
-- with denominator 512.
theorem quadratic_positive :
    24*((6:Int)^3 + (-3)^3 + (-3)^3) -
      (6^2 + (-3)^2 + (-3)^2)^2 = 972 := by decide

-- For |z| the normalized smoothing drift at b=z is
-- sum [-2 |b| + sgn(b)(b - T + b^2)] = 3/2.
-- Numerators below are at common denominator 16.
theorem linear_tail_positive :
    (-2*24 + (24-54+36) : Int) +
      2*(-2*12 - (-12-54+9)) = 24 := by decide

-- Exceptional component has 21L vertices and degree sum (15/2)L.
-- Its degree deficit relative to mean 1 is (27/2)L.
theorem missing_mass (L : Nat) : 2*21*L - 15*L = 27*L := by omega

-- Greedy selection of pair shifts: after fixing one offset, fewer
-- than 2r forbidden offsets cannot cover a fiber of size B>3r.
theorem shift_room (B r used1 used2 : Nat)
    (hB : 3*r < B) (h1 : used1 <= r) (h2 : used2 <= r) :
    used1+used2 < B := by omega

#print axioms zero_edge_sum
#print axioms equal_incidence
#print axioms quadratic_positive
#print axioms linear_tail_positive
#print axioms missing_mass
#print axioms shift_room
end ExceptionalKernel32
