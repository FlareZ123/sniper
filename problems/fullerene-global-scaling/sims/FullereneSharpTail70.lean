import Std

set_option warningAsError true

namespace FullereneSharpTail70

/-- Integer Bezout coefficients for natural circumference coordinates. -/
theorem bezout (m n : Nat) : ∃ a b : Int,
    (m : Int)*a+(n : Int)*b = (Nat.gcd m n : Int) := by
  induction m, n using Nat.gcd.induction with
  | H0 n => exact ⟨0,1,by simp⟩
  | H1 m n hm ih =>
    obtain ⟨a,b,hab⟩ := ih
    refine ⟨b-(n/m : Nat)*a,a,?_⟩
    have heq : ((n%m : Nat) : Int)+(m : Int)*(n/m : Nat) = (n : Int) := by
      exact_mod_cast Nat.mod_add_div n m
    rw [Nat.gcd_rec m n, ← hab, ← heq]
    simp [Int.mul_sub, Int.add_mul, Int.mul_assoc]
    omega

/-- Every level is attained for a primitive circumference pair. -/
theorem primitive_level (c d : Nat) (k : Int) (h : Nat.gcd c d = 1) :
    ∃ a b : Int, (c : Int)*a+((c : Int)+(d : Int))*b=k := by
  obtain ⟨x,y,hxy⟩ := bezout c d
  rw [h] at hxy
  change (c : Int)*x+(d : Int)*y=1 at hxy
  refine ⟨(x-y)*k,y*k,?_⟩
  calc
    _ = ((c : Int)*(x-y)+((c : Int)+(d : Int))*y)*k := by
      rw [← Int.mul_assoc (c : Int), ← Int.mul_assoc ((c : Int)+(d : Int)), ← Int.add_mul]
    _ = ((c : Int)*x+(d : Int)*y)*k := by
      congr 1
      simp [Int.mul_sub, Int.add_mul]
      omega
    _ = k := by rw [hxy, Int.one_mul]

/-- The central coordinate can always be moved to a fundamental strip. -/
theorem fundamental_strip (m q : Int) (hq : 0<q) :
    ∃ k : Int, 0 ≤ m+k*q ∧ m+k*q<q := by
  refine ⟨-(m/q),?_⟩
  have h := Int.ediv_mul_add_emod m q
  have h0 := Int.emod_nonneg m (by omega : q ≠ 0)
  have h1 := Int.emod_lt_of_pos m hq
  simp [Int.neg_mul]
  omega

/-- Distinct residues in the strip cannot differ by a nonzero central period. -/
theorem strip_unique (x y q k : Int) (hq : 0<q)
    (hx : 0≤x ∧ x<q) (hy : 0≤y ∧ y<q) (he : y=x+k*q) : k=0 := by
  by_cases hn : k=0
  · exact hn
  exfalso
  have hk : 1≤k ∨ k≤-1 := by omega
  rcases hk with h | h
  · have hh := Int.mul_le_mul_of_nonneg_right h (by omega : 0≤q)
    simp at hh
    omega
  · have hh := Int.mul_le_mul_of_nonneg_right h (by omega : 0≤q)
    simp at hh
    omega

/-- Lattice scaling of the sixteen transverse real dimensions and two
    circumference dimensions. -/
theorem cusp_count_exponent (b : Nat) : b^16 * b^2 = b^18 := by
  rw [← Nat.pow_add]

#print axioms bezout
#print axioms primitive_level
#print axioms fundamental_strip
#print axioms strip_unique
#print axioms cusp_count_exponent

end FullereneSharpTail70
