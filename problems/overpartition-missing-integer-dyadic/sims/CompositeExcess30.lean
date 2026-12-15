import Lean
namespace CompositeExcess30

/-- Expanded semiprime A-summand when both ramified valuations are even.
The coefficients u and v are half the p- and q-valuations. -/
def aSummandK0 (u v : Int) : Int := 1 + 2*(u+v+1) + 4*(-u*v-u-v-1)
def aSummandK2 (u v : Int) : Int := 1 + 2*(u+v) + 4*(-u*v-u)

/-- The normalized Z-weight is u+v+1 when p is a fourth power mod q. -/
theorem z_weight_quartic_positive (u v : Int) :
    (aSummandK0 u v - 1 - 2*(u+v+1)) % 4 = 0 := by
  apply Int.emod_eq_zero_of_dvd
  refine ⟨-u*v-u-v-1, ?_⟩
  simp [aSummandK0]
  omega

/-- The normalized Z-weight is u+v when p is not a fourth power mod q. -/
theorem z_weight_quartic_negative (u v : Int) :
    (aSummandK2 u v - 1 - 2*(u+v)) % 4 = 0 := by
  apply Int.emod_eq_zero_of_dvd
  refine ⟨-u*v-u, ?_⟩
  simp [aSummandK2]
  omega

/-- In both even-K cases the A-summand is odd. -/
theorem a_parity_k0 (u v : Int) : (aSummandK0 u v - 1) % 2 = 0 := by
  apply Int.emod_eq_zero_of_dvd
  refine ⟨u+v+1+2*(-u*v-u-v-1), ?_⟩
  simp [aSummandK0]
  omega

theorem a_parity_k2 (u v : Int) : (aSummandK2 u v - 1) % 2 = 0 := by
  apply Int.emod_eq_zero_of_dvd
  refine ⟨u+v+2*(-u*v-u), ?_⟩
  simp [aSummandK2]
  omega

/-- For odd K residues the A-summand is even. -/
def aSummandK1 (u v : Int) : Int := 2*(-2*u*v-u)
def aSummandK3 (u v : Int) : Int := 2*(-2*u*v-u+2*v+1)

theorem a_parity_k1 (u v : Int) : aSummandK1 u v % 2 = 0 := by
  apply Int.emod_eq_zero_of_dvd
  refine ⟨-2*u*v-u, ?_⟩
  simp [aSummandK1]

theorem a_parity_k3 (u v : Int) : aSummandK3 u v % 2 = 0 := by
  apply Int.emod_eq_zero_of_dvd
  refine ⟨-2*u*v-u+2*v+1, ?_⟩
  simp [aSummandK3]

/-- Four A-residues split into parity bits M and half-difference bits Z.
If the four M-bits sum to 2*mHalf, the mod-four equation is exactly the
mod-two equation below. -/
theorem two_bit_equivalence
    (a0 a1 a2 a3 m0 m1 m2 m3 z0 z1 z2 z3
      x0 x1 x2 x3 k0 k1 k2 k3 mHalf : Int)
    (h0 : a0 = m0 + 2*z0 + 4*k0)
    (h1 : a1 = m1 + 2*z1 + 4*k1)
    (h2 : a2 = m2 + 2*z2 + 4*k2)
    (h3 : a3 = m3 + 2*z3 + 4*k3)
    (hm : 2*mHalf = m0 + m1 + m2 + m3) :
    ((a0+a1+a2+a3 + 2*(x0+x1+x2+x3)) % 4 = 0) ↔
    ((z0+z1+z2+z3+x0+x1+x2+x3+mHalf) % 2 = 0) := by
  omega

#print axioms CompositeExcess30.z_weight_quartic_positive
#print axioms CompositeExcess30.z_weight_quartic_negative
#print axioms CompositeExcess30.a_parity_k0
#print axioms CompositeExcess30.a_parity_k2
#print axioms CompositeExcess30.a_parity_k1
#print axioms CompositeExcess30.a_parity_k3

/-- Z-weight in the both-even valuation stratum, indexed by k=K_D mod 4. -/
def zWeightEvenEven (k u v : Int) : Int :=
  if k = 0 then u+v+1 else if k = 1 then u else if k = 2 then u+v else u+1

def zCorrection (k : Int) : Int := if k = 0 then 1 else if k = 3 then 1 else 0

/-- At exact order h=t, the combination Z_D + B_D collapses to the
    Liouville parity of W_D plus the displayed finite correction. -/
theorem rank_one_combination (u v O J k : Int)
    (hk : Or (k = 0) (Or (k = 1) (Or (k = 2) (k = 3)))) :
    (zWeightEvenEven k u v + O + (k % 2)*J) % 2 =
    ((u+v+O) + zCorrection k + (k % 2)*(v+J)) % 2 := by
  rcases hk with h | h | h | h <;> subst k <;> simp [zWeightEvenEven, zCorrection] <;> omega

#print axioms CompositeExcess30.two_bit_equivalence
#print axioms CompositeExcess30.rank_one_combination
end CompositeExcess30
