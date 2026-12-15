import Std

/-! Scalar arithmetic behind the two-cubic-pool Wronskian obstruction.
The projective Wronskian, interpolation, matroid and group-algebra arguments
remain analytic in the companion manuscript. -/
namespace ShortCorrection100

-- A one-root total Wronskian forces every pencil's residual degree to be one.
theorem one_root_exponents (p A B R m : Nat)
    (hm : m = p - 2) (hp : p >= 2)
    (hdeg : A + B + R = 2*p - 2) (hr : R >= m)
    (hzero : 2*A + R = m) : A = 0 ∧ B = p ∧ R = m := by
  omega

-- Two distinct Wronskian roots, both of multiplicity p, force balance.
theorem two_root_balance (p A B R m : Nat)
    (hp : p >= 2) (hm : m = p - 2)
    (hdeg : A + B + R = 2*p - 2)
    (hroot : 2*A + R = p + m) : A = B ∧ R % 2 = 0 := by
  omega

-- A positive supply of ones and a supply of twos realize every integer in range.
theorem one_two_interval (c1 c2 t : Nat) (h1 : c1 >= 1)
    (ht : t <= c1 + 2*c2) :
    ∃ k1 k2 : Nat, k1 <= c1 ∧ k2 <= c2 ∧ k1 + 2*k2 = t := by
  by_cases h : t / 2 <= c2
  · refine ⟨t % 2, t / 2, ?_, h, ?_⟩ <;> omega
  · refine ⟨t - 2*c2, c2, ?_, Nat.le_refl _, ?_⟩ <;> omega

-- At most two cubic residual degrees can equal three.  If some degree is one,
-- an equal split of the total residual degree always exists.
theorem half_with_one (p c1 c2 c3 : Nat)
    (hp : p >= 7) (hm : c1 + c2 + c3 = p - 2)
    (h1 : c1 >= 1) (h3 : c3 <= 2)
    (he : (c1 + 2*c2 + 3*c3) % 2 = 0) :
    ∃ k1 k2 k3 : Nat, k1 <= c1 ∧ k2 <= c2 ∧ k3 <= c3 ∧
      2*(k1 + 2*k2 + 3*k3) = c1 + 2*c2 + 3*c3 := by
  let t := (c1 + 2*c2 + 3*(c3 % 2))/2
  have ht : t <= c1 + 2*c2 := by
    dsimp [t]
    omega
  obtain ⟨k1,k2,hk1,hk2,hs⟩ := one_two_interval c1 c2 t h1 ht
  refine ⟨k1,k2,c3/2,hk1,hk2,?_,?_⟩
  · omega
  · dsimp [t] at hs
    omega

-- With no ones, an even residual total and two threes still permit a split.
-- The sole remaining obstruction is that every residual degree equals two.
theorem half_without_one (p c2 c3 : Nat)
    (hp : p >= 7) (hpodd : p % 2 = 1)
    (hm : c2 + c3 = p - 2) (h3 : c3 <= 2)
    (he : (2*c2 + 3*c3) % 2 = 0) :
    c3 = 0 ∨ (∃ k2 k3 : Nat, k2 <= c2 ∧ k3 <= c3 ∧
      2*(2*k2 + 3*k3) = 2*c2 + 3*c3) := by
  by_cases h : c3 = 0
  · exact Or.inl h
  · right
    refine ⟨(p-1)/2,0,?_,by omega,?_⟩ <;> omega

-- Capacity margins for the contracted cubic matroid and the two distinct
-- quadratic pools. The floor is ordinary natural division.
theorem capacity_margins (p : Nat) (hp : p >= 17) :
    6*p-7 >= (5*p-5+(p-1)/3)+10 ∧
    6*p-7 >= 5*(p-1)+14 ∧
    6*p-25 > 4*p ∧
    6*p-35 > 4*(p-1) ∧
    6*p-39 > 2*(p-1) ∧
    6*p-25 >= 4*p-4 ∧
    6*p-29 >= 4*p-4 := by
  omega

#print axioms one_root_exponents
#print axioms two_root_balance
#print axioms one_two_interval
#print axioms half_with_one
#print axioms half_without_one
#print axioms capacity_margins
end ShortCorrection100
