import Std

namespace ThinAnnulus80

def caps (A : Nat) : List Nat → Prop
  | [] => True
  | c :: cs => c ≤ A ∧ caps (2 * A) cs

def angularCost : List Nat → Nat
  | [] => 0
  | c :: cs => c * 4^(cs.length + 1) + angularCost cs

theorem dyadic_angular_budget (A : Nat) (cs : List Nat) (h : caps A cs) :
    angularCost cs ≤ 2 * A * 4^cs.length := by
  induction cs generalizing A with
  | nil => simp [angularCost]
  | cons c cs ih =>
    simp only [caps] at h
    simp only [angularCost, List.length_cons]
    have h1 := Nat.mul_le_mul_right (4^(cs.length + 1)) h.1
    have h2 := ih (2*A) h.2
    calc
      c * 4^(cs.length + 1) + angularCost cs ≤
          A * 4^(cs.length + 1) + 2 * (2*A) * 4^cs.length := Nat.add_le_add h1 h2
      _ = 2 * A * 4^(cs.length + 1) := by
        rw [Nat.pow_succ]
        calc
          A * (4^cs.length * 4) + 2 * (2*A) * 4^cs.length =
              4 * (A * 4^cs.length) + (2*2) * (A * 4^cs.length) := by ac_rfl
          _ = 2 * A * (4^cs.length * 4) := by
            rw [← Nat.add_mul]
            change 8 * (A * 4^cs.length) = _
            change (2*4) * (A * 4^cs.length) = _
            ac_rfl

theorem integer_level_range (lo hi k : Int) (_hlo : lo ≤ k) (hhi : k ≤ hi) :
    (k-lo).toNat < (hi-lo).toNat + 1 := by omega

theorem integer_level_injective (lo a b : Int) (ha : lo ≤ a) (hb : lo ≤ b)
    (h : (a-lo).toNat = (b-lo).toNat) : a = b := by omega

theorem balanced_cover_budget (C U badArcs pointsPerArc lineLevels angularSum : Nat)
    (hb : badArcs ≤ C * U^3) (hp : pointsPerArc ≤ C * U^4)
    (hl : lineLevels ≤ C * U^2) (ha : angularSum ≤ C * U^5) :
    badArcs * pointsPerArc + lineLevels * angularSum ≤ 2 * C^2 * U^7 := by
  calc
    badArcs * pointsPerArc + lineLevels * angularSum ≤
      (C * U^3) * (C * U^4) + (C * U^2) * (C * U^5) :=
        Nat.add_le_add (Nat.mul_le_mul hb hp) (Nat.mul_le_mul hl ha)
    _ = 2 * C^2 * U^7 := by
      have h34 : U^3 * U^4 = U^7 := by rw [← Nat.pow_add]
      have h25 : U^2 * U^5 = U^7 := by rw [← Nat.pow_add]
      calc
        (C * U^3) * (C * U^4) + (C * U^2) * (C * U^5) =
          (C*C)*(U^3*U^4) + (C*C)*(U^2*U^5) := by ac_rfl
        _ = 2 * C^2 * U^7 := by
          rw [h34, h25, ← Nat.pow_two, ← Nat.add_mul]
          congr 1
          omega

#print axioms dyadic_angular_budget
#print axioms integer_level_range
#print axioms integer_level_injective
#print axioms balanced_cover_budget

end ThinAnnulus80
