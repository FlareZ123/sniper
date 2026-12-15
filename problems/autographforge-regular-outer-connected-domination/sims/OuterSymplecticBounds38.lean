import Std
set_option autoImplicit false
set_option warningAsError true

namespace OuterSymplecticBounds38

-- The one-unit concentration step in the sharp footprint product bound.
theorem concentrate (a b : Nat) (hab : a ≤ b) :
    a * (b + 2) ≤ (a + 1) * (b + 1) := by
  rw [Nat.mul_add, Nat.mul_add, Nat.add_mul, Nat.mul_one, Nat.one_mul]
  rw [show a*2 = a+a by omega]
  omega

-- Geometric series lower bound, sufficient to remove all deficient-rank covers.
theorem geometric_lower (q s : Nat) (hq : 2 ≤ q) (hs : 1 ≤ s) :
    (q-1)*(2*s-1) + 1 ≤ q^s := by
  induction s with
  | zero => omega
  | succ s ih =>
    by_cases hz : s = 0
    · subst s
      simp
      omega
    · have hpos : 1 ≤ s := by omega
      have hi := ih hpos
      have hm : 2 ≤ q^s := by
        have hp : q^s ≥ q^1 := Nat.pow_le_pow_right (by omega) hpos
        simp at hp
        omega
      have hqeq : q = (q-1)+1 := by omega
      rw [Nat.pow_succ]
      calc
        (q-1)*(2*(s+1)-1)+1 = (q-1)*(2*s-1)+1+(q-1)*2 := by
          rw [show 2*(s+1)-1 = (2*s-1)+2 by omega, Nat.mul_add]
          omega
        _ ≤ q^s + (q-1)*2 := Nat.add_le_add_right hi _
        _ ≤ q^s + (q-1)*q^s := Nat.add_le_add_left (Nat.mul_le_mul_left _ hm) _
        _ = q^s*q := by
          rw [show q^s*q = q^s*((q-1)+1) by rw [← hqeq], Nat.mul_add, Nat.mul_one, Nat.mul_comm (q-1)]
          omega

-- For q>=4, dimensions of the orthogonal above one incur strict cost.
theorem geometric_strict (q s : Nat) (hq : 4 ≤ q) (hs : 2 ≤ s) :
    (q-1)*(2*s-1)+1 < q^s := by
  cases s with
  | zero => omega
  | succ s =>
    have hp : 1 ≤ s := by omega
    have hi := geometric_lower q s (by omega) hp
    have hm : 2 < q^s := by
      have hpq : q^1 ≤ q^s := Nat.pow_le_pow_right (by omega) hp
      simp at hpq
      omega
    have hqeq : q = (q-1)+1 := by omega
    have hqp : 0 < q-1 := by omega
    rw [Nat.pow_succ]
    calc
      (q-1)*(2*(s+1)-1)+1 = (q-1)*(2*s-1)+1+(q-1)*2 := by
        rw [show 2*(s+1)-1 = (2*s-1)+2 by omega, Nat.mul_add]
        omega
      _ ≤ q^s + (q-1)*2 := Nat.add_le_add_right hi _
      _ < q^s + (q-1)*q^s := Nat.add_lt_add_left (Nat.mul_lt_mul_of_pos_left hm hqp) _
      _ = q^s*q := by
        rw [show q^s*q = q^s*((q-1)+1) by rw [← hqeq], Nat.mul_add, Nat.mul_one, Nat.mul_comm (q-1)]
        omega

-- Arithmetic after the geometric proof has produced the quotient counts.
theorem quotient_cost (q m s t l z : Nat) (hq : 2 ≤ q) (hs : 1 ≤ s)
    (hd : 2*s ≤ m) (hcover : (q-1)*(m-2*s) ≤ l+z)
    (hcount : q^s-1+l+(q^s-1)*z ≤ t) : (q-1)*(m-1) ≤ t := by
  have hpow : 2 ≤ q^s := by
    have hp : q^1 ≤ q^s := Nat.pow_le_pow_right (by omega) hs
    simp at hp
    omega
  have hprod : z ≤ (q^s-1)*z := by
    have h : 1 ≤ q^s-1 := by omega
    simpa using Nat.mul_le_mul_right z h
  have hgeo := geometric_lower q s hq hs
  have hsum : (q-1)*(m-1) = (q-1)*(m-2*s)+(q-1)*(2*s-1) := by
    rw [← Nat.mul_add, show m-2*s+(2*s-1) = m-1 by omega]
  omega

-- Dimension-four cardinality contradiction from the orthogonal footprint.
theorem dimension_four (q t p : Nat) (hq : 4 ≤ q)
    (ht : t ≤ 3*q-4) (hp : p ≤ t) (hfoot : 3*q ≤ p+1) : False := by omega

-- Dimension-six preliminary dense-dimension-two dichotomy.
theorem dim_six_plane (q t f p : Nat) (hq : 4 ≤ q) (ht : t ≤ 5*q-6)
    (hf : 2*q-1 ≤ f) (hp : 3*q ≤ p+1)
    (hstrong : 2*q ≤ f → 4*q ≤ p+1)
    (hdual : 4*q ≤ p+1 → 5*q ≤ f+1)
    (hsub : f ≤ t)
    (hsplit : f+p ≥ t+1 → f+1 < p+1 → f+1+2*q ≤ p+1) : False := by
  have hlt : p+1 < 4*q := by
    by_cases hn : p+1 < 4*q
    · exact hn
    · have h := hdual (by omega)
      omega
  have hfeq : f = 2*q-1 := by
    by_cases hn : f = 2*q-1
    · exact hn
    · have h := hstrong (by omega)
      omega
  have h := hsplit (by omega) (by omega)
  omega

-- Dimension-three radical cannot be a line; it is the full subspace.
theorem dim_six_three (q t f p rad : Nat) (hq : 4 ≤ q) (ht : t ≤ 5*q-6)
    (hf : 3*q-2 ≤ f) (hp : 3*q ≤ p+1)
    (hrad : rad = 1 ∨ rad = 3)
    (hinter : f+p ≤ t+(q^rad-1))
    (hself : rad = 3 → f=p)
    (hstrong : 3*q-1 ≤ f → 4*q ≤ p+1)
    (hdual : 4*q ≤ f+1 → 5*q ≤ f+1)
    (hsub : f ≤ t) : False := by
  have hre : rad = 3 := by
    rcases hrad with h|h
    · subst rad
      simp at hinter
      omega
    · exact h
  have heq := hself hre
  have h := hstrong (by omega)
  have hd := hdual (by omega)
  omega

-- A dense dimension-four subspace forces a dense orthogonal plane.
theorem dim_six_four_to_plane (q p : Nat) (hq : 4 ≤ q) (hp : 3*q ≤ p+1) :
    2*q-1 ≤ p := by omega

#print axioms concentrate
#print axioms geometric_lower
#print axioms geometric_strict
#print axioms quotient_cost
#print axioms dimension_four
#print axioms dim_six_plane
#print axioms dim_six_three
#print axioms dim_six_four_to_plane
end OuterSymplecticBounds38
