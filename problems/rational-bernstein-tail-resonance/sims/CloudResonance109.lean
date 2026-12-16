import Std
namespace CloudResonance109

-- A finite difference kills lower moments and scales homogeneous terms.
-- The numerical lemma is the exact telescoping of exponent cancellation.
theorem dilationExponent (alpha k l : Int) (h : l=k) :
    -(alpha+k)+(alpha+l)=0 := by omega
theorem compensatedTail (alpha k l : Nat) (hl : k<l) :
    alpha+k+1 ≤ alpha+l := by omega

-- A large cloud is enough for linearly many copies of a fixed witness.
theorem copyBudget (m a : Nat) (ha : 0<a) (hm : a≤m) :
    a*(m/a) ≤ m ∧ m < 2*(a*(m/a)) := by
  have h1 := Nat.mod_add_div m a
  have h2 := Nat.mod_lt m ha
  have h3 : 1≤m/a := (Nat.le_div_iff_mul_le ha).2 (by simpa using hm)
  have h4 := Nat.mul_le_mul_left a h3
  omega

-- A capacity profile splits into large clouds and bounded-size clouds.
theorem halfMass (n large small : Nat) (h : n=large+small) :
    n≤2*large ∨ n≤2*small := by omega
theorem enoughSmallClouds (n large small g M ell : Nat)
    (h : n=large+small) (hsmall : small≤M*g)
    (hn : 2*(M*ell)≤n) (hlarge : 2*large<n) (hM : 0<M) :
    ell≤g := by
  by_cases hbad : ell≤g
  · exact hbad
  · have hlt : g<ell := by omega
    have h1 := Nat.mul_lt_mul_of_pos_left hlt hM
    omega

-- Uniform next-tail gap close to resonance.
theorem nearResonantMargins (beta a k delta : Rat)
    (hδ' : delta<1/2) (hhi : beta≤a+k+delta) :
    0<a+k+1-beta ∧ beta-a-k<1/2 := by grind

-- Fejer envelope derivative exponents used in the localization counterexample.
theorem fejerExponents (q N : Nat) (h : N+1≤q) :
    2*N+2≤2*q ∧ 2*N+1≤2*q := by omega

#print axioms dilationExponent
#print axioms compensatedTail
#print axioms copyBudget
#print axioms halfMass
#print axioms enoughSmallClouds
#print axioms nearResonantMargins
#print axioms fejerExponents
end CloudResonance109
