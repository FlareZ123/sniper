import Std
set_option warningAsError true

namespace PartialCollisionBicirculant40

/-- A difference between two digits in {0,1,2} cannot be a nonzero
multiple of an odd prime. -/
theorem bounded_multiple_zero (p d k : Int) (hp : 3 <= p)
    (hd : -2 <= d ∧ d <= 2) (h : d = p*k) : d=0 := by
  by_cases hk : k=0
  · simp [hk] at h
    exact h
  · have hs : 1 <= k ∨ k <= -1 := by omega
    rcases hs with hs|hs
    · have h' := Int.mul_le_mul_of_nonneg_left hs (show 0 <= p by omega)
      rw [Int.mul_one] at h'
      omega
    · have h' := Int.mul_le_mul_of_nonneg_left hs (show 0 <= p by omega)
      rw [Int.mul_neg, Int.mul_one] at h'
      omega

/-- The nonzero Fourier blocks have size two. Two isolated residue
multiplicities determine the third one. -/
theorem third_multiplicity (a b c d : Nat) (h : a+b+c=2)
    (h' : a+b+d=2) : c=d := by omega

/-- If two missing multiplicity sets intersect only at the principal
frequency and are both nonempty, each consists only of its zero coordinate. -/
theorem singleton_rectangle {U V : Type} (u0 : U) (v0 : V)
    (A : U → Prop) (B : V → Prop)
    (ha : ∃ u, A u) (hb : ∃ v, B v)
    (h : ∀ u v, A u → B v → u=u0 ∧ v=v0) :
    (∀ u, A u → u=u0) ∧ (∀ v, B v → v=v0) := by
  obtain ⟨u, hu⟩ := ha
  obtain ⟨v, hv⟩ := hb
  exact ⟨fun x hx => (h x v hx hv).1, fun y hy => (h u y hu hy).2⟩

/-- An isolated multiplicity two at one coordinate cannot coexist with a
positive other multiplicity at any nonprincipal block. -/
theorem multiplicity_two_forces_origin {U V : Type} (u0 : U) (v0 : V)
    (A : V → Nat) (B : U → Nat)
    (h : ∀ u v, u≠u0 ∨ v≠v0 → A v+B u≤2)
    (ha : ∃ v, A v=2) (hb : ∃ u, B u≥1) :
    (∀ v, A v=2 → v=v0) ∧ (∀ u, B u≥1 → u=u0) := by
  have hh : ∀ u v, A v=2 → B u≥1 → u=u0 ∧ v=v0 := by
    intro u v hav hbu
    constructor
    · by_cases he : u=u0
      · exact he
      · have hk := h u v (Or.inl he)
        omega
    · by_cases he : v=v0
      · exact he
      · have hk := h u v (Or.inr he)
        omega
  obtain ⟨v,hv⟩ := ha
  obtain ⟨u,hu⟩ := hb
  exact ⟨fun y hy => (hh u y hy hu).2, fun x hx => (hh x v hv hx).1⟩

/-- A noncomplete complete multipartite graph of odd order has spectrum
{-s,0,(t-1)s}; these three distinct values are not an AP for odd t>=3. -/
theorem odd_multipartite_not_ap (s t : Int) (hs : 1 ≤ s)
    (ht : 3 ≤ t) : (t-1)*s ≠ s := by
  intro h
  have h' := Int.mul_le_mul_of_nonneg_right (show 2≤t-1 by omega)
    (show 0≤s by omega)
  omega

/-- A ternary correction on one coset cannot be compensated by sums
constant on a nontrivial odd-period partition. -/
theorem periodic_mass_obstruction (h d z : Int) (hh : 3≤h)
    (hd : -1≤d ∧ d≤1) (hz : d+h*z=0) : d=0 := by
  apply bounded_multiple_zero h d (-z) hh (by omega)
  rw [Int.mul_neg]
  omega

#print axioms bounded_multiple_zero
#print axioms third_multiplicity
#print axioms singleton_rectangle
#print axioms multiplicity_two_forces_origin
#print axioms odd_multipartite_not_ap
#print axioms periodic_mass_obstruction
end PartialCollisionBicirculant40
