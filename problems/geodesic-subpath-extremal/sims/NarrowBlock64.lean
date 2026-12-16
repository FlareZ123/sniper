import Std

namespace NarrowBlock64

/-- The arithmetic condition used for an isolated incomplete cut. -/
theorem isolatedCutFinite : ∀ a b du dv : Fin 4,
    2 ≤ a.val → 2 ≤ b.val → 1 ≤ du.val → 1 ≤ dv.val →
    du.val < b.val → dv.val < a.val →
    2 * du.val * dv.val + du.val + dv.val ≤ a.val + b.val + 6 ∧
    (2 * du.val * dv.val + du.val + dv.val = a.val + b.val + 6 →
      a.val = 3 ∧ b.val = 3 ∧ du.val = 2 ∧ dv.val = 2) := by decide

/-- Two excluded, distinct vertices leave at most one candidate in a width-three layer. -/
theorem thirdUnique : ∀ u v p q : Fin 3,
    u ≠ v → p ≠ u → p ≠ v → q ≠ u → q ≠ v → p = q := by decide

/-- A direction change between unit steps revisits the preceding layer. -/
theorem turnRevisits (a b c : Int) (h₁ : b = a + 1 ∨ b = a - 1)
    (h₂ : c = b + 1 ∨ c = b - 1) (ht : b - a ≠ c - b) : c = a := by omega

/-- A simple path with only one allowed vertex at every layer cannot turn. -/
theorem noMiddleTurn (a b c : Int) (p q : Fin 3)
    (h₁ : b = a + 1 ∨ b = a - 1) (h₂ : c = b + 1 ∨ c = b - 1)
    (hinj : a = c → p = q) (hne : p ≠ q) : b - a = c - b := by
  by_cases ht : b - a = c - b
  · exact ht
  · exact False.elim (hne (hinj (turnRevisits a b c h₁ h₂ ht).symm))

/-- Prefix and suffix detours make a pair of monotone arms strictly shorter. -/
theorem shorterVia (p s a b : Nat) (hp : a < p) (hs : b < s) : a+b < p+s := by omega

/-- The two-sided replacement criterion is an exact affine-bilinear identity. -/
def gain (D L R T A B u v : Int) : Int :=
    D+(1+u)*L+(1+v)*R+(1+u)*(1+v)*T-u*A-v*B

theorem gainIdentity (D L R T A B u v : Int) :
    gain D L R T A B u v =
      (D+L+R+T)+u*(L+T-A)+v*(R+T-B)+u*v*T := by
  simp [gain, Int.add_mul, Int.mul_add, Int.mul_sub, Int.one_mul, Int.mul_one]
  omega

theorem positiveGain (D L R T A B u v : Int)
    (hs : 0 < D+L+R+T) (hl : 0 ≤ L+T-A) (hr : 0 ≤ R+T-B)
    (ht : 0 ≤ T) (hu : 0 ≤ u) (hv : 0 ≤ v) : 0 < gain D L R T A B u v := by
  rw [gainIdentity]
  have h1 := Int.mul_nonneg hu hl
  have h2 := Int.mul_nonneg hv hr
  have h3 := Int.mul_nonneg (Int.mul_nonneg hu hv) ht
  omega

/-- Width-two interval bound for layer separations at least two. -/
theorem pairBound (d : Nat) (h : 2 ≤ d) : 4+2*d ≤ 2^(d+1) := by
  induction d with
  | zero => omega
  | succ d ih =>
    by_cases h' : 2 ≤ d
    · have hp := ih h'
      rw [show d+1+1 = (d+1)+1 by omega, Nat.pow_succ]
      omega
    · have : d = 1 := by omega
      subst d
      decide

/-- A one-hole narrow matrix has operator norm at most (11/12) times
    that of the complete matrix: these are the two-by-two PSD checks
    after multiplying by 144. The matrix reduction is in the manuscript. -/
theorem normFinite : ∀ a b : Fin 4, 2 ≤ a.val → 2 ≤ b.val →
    144*(b.val-1) ≤ 121*a.val*b.val ∧
    144*b.val*(a.val-1) ≤ 121*a.val*b.val ∧
    144^2*(b.val-1)^2*(a.val-1) ≤
      (121*a.val*b.val-144*(b.val-1))*(121*a.val*b.val-144*b.val*(a.val-1)) := by decide

/-- Exact rational comparisons for the three infinite-series coefficients. -/
theorem seriesCaps :
    15233416966352426 ≤ 1165*13079773278275 ∧
    22402819592523023328 ≤ 3668*6108254120954425 ∧
    461062100733696 ≤ 388*1189070298025 := by decide

def poly (N : Nat) := 1165+3668*N+388*N*N

theorem threshold200 :
    2*poly 201*11^199*2^200 + 4*12^199 < 12^199*2^200 := by decide

theorem thresholdRatio (n : Nat) (h : 201 ≤ n) : 11*(n+1)^2 < 12*n^2 := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  simp [Nat.pow_succ, Nat.add_mul, Nat.mul_add]
  omega

#print axioms isolatedCutFinite
#print axioms thirdUnique
#print axioms turnRevisits
#print axioms noMiddleTurn
#print axioms gainIdentity
#print axioms positiveGain
#print axioms pairBound
#print axioms normFinite
#print axioms seriesCaps
#print axioms threshold200
#print axioms thresholdRatio
end NarrowBlock64
