import Std

namespace MutualPair67

/-- The corrected rational cofactor R=r+sigma/e has this exact
    denominator-cleared identity, including opposite signs. -/
theorem corrected_cofactor (e k p q r sigma t x : Int)
    (hp : p=1+2*e*k) (hq : q=p+2*e)
    (hx : x=(r*p+2*sigma*k)*q+t) :
    e*x=(r*e+sigma)*p*q-sigma*q+e*t := by grind

/-- The numerator of R2-T*R1 differs from -sigma2*D by a multiple
    of the larger exponent. -/
theorem numerator_identity (e1 e2 D T r1 r2 s1 s2 : Int)
    (he : e2=e1+D) :
    e1*e2*(r2-T*r1)+s2*e1-T*s1*e2 =
      e2*(e1*(r2-T*r1)-T*s1+s2)-s2*D := by grind

/-- A nonzero opposite-sign numerator cannot lie strictly between
    -D and D if the larger exponent is at least 2D. -/
theorem small_residue (e D N k s : Int)
    (he : e>=2*D) (hd : D>0) (hn : -D<N ∧ N<D)
    (hs : s= -1 ∨ s=0 ∨ s=1) (hN : N=e*k-s*D) :
    s=0 ∧ N=0 := by
  have hpos : e>0 := by omega
  have hsmall : -e<e*k ∧ e*k<e := by
    rcases hs with hs | hs | hs
    · simp [hs] at hN; omega
    · simp [hs] at hN; omega
    · simp [hs] at hN; omega
  have hk : k=0 := by
    by_cases hne : k=0
    · exact hne
    · have hor : k≤ -1 ∨ k≥1 := by omega
      rcases hor with hneg | hp
      · have hle : e*k≤e*(-1) := Int.mul_le_mul_of_nonneg_left hneg (by omega)
        omega
      · have hge : e*1≤e*k := Int.mul_le_mul_of_nonneg_left hp (by omega)
        omega
  subst k
  rcases hs with hs | hs | hs <;> simp [hs] at hN ⊢ <;> omega

/-- If the gap is 2e, the primitive cofactor is 1 mod 2e;
    mod 8 then forces at least four order steps when e is odd. -/
theorem odd_order_step (e j r : Nat)
    (he : e%2=1) (hj : j>0) (hr : r=1+2*e*j)
    (h8 : r%8=1) : j>=4 := by
  by_cases h : j>=4
  · exact h
  · have hh : j=1 ∨ j=2 ∨ j=3 := by omega
    rcases hh with hh | hh | hh <;> subst j <;> omega

/-- The 4u effective order case needs at least two order steps. -/
theorem even_order_step (u j r : Nat)
    (hu : u%2=1) (hj : j>0) (hr : r=1+4*u*j)
    (h8 : r%8=1) : j>=2 := by
  by_cases h : j>=2
  · exact h
  · have hj1 : j=1 := by omega
    subst j
    omega

#print axioms corrected_cofactor
#print axioms numerator_identity
#print axioms small_residue
#print axioms odd_order_step
#print axioms even_order_step
end MutualPair67
