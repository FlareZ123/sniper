import Std
/-! Laurent support of polynomial restrictions to a nondegenerate ellipse. -/
namespace EllipseResonance109
inductive Expr where
  | const : Expr | z : Expr | zInv : Expr
  | add : Expr → Expr → Expr | sub : Expr → Expr → Expr | mul : Expr → Expr → Expr
  deriving Repr, DecidableEq
inductive Poly2 where
  | const : Poly2 | x : Poly2 | y : Poly2
  | add : Poly2 → Poly2 → Poly2 | sub : Poly2 → Poly2 → Poly2 | mul : Poly2 → Poly2 → Poly2
  deriving Repr, DecidableEq
def degree : Poly2 → Nat
  | .const => 0 | .x => 1 | .y => 1
  | .add p q => max (degree p) (degree q)
  | .sub p q => max (degree p) (degree q)
  | .mul p q => degree p + degree q
def substitute : Poly2 → Expr
  | .const => .const | .x => .add .z .zInv | .y => .sub .z .zInv
  | .add p q => .add (substitute p) (substitute q)
  | .sub p q => .sub (substitute p) (substitute q)
  | .mul p q => .mul (substitute p) (substitute q)
def exprDegree : Expr → Nat
  | .const => 0 | .z => 1 | .zInv => 1
  | .add p q => max (exprDegree p) (exprDegree q)
  | .sub p q => max (exprDegree p) (exprDegree q)
  | .mul p q => exprDegree p + exprDegree q
def exponents : Expr → List Int
  | .const => [0] | .z => [1] | .zInv => [-1]
  | .add p q => exponents p ++ exponents q
  | .sub p q => exponents p ++ exponents q
  | .mul p q => (exponents p).flatMap fun m => (exponents q).map fun n => m+n
theorem substitute_degree_le (p : Poly2) : exprDegree (substitute p) ≤ degree p := by
  induction p with
  | const => simp [substitute, exprDegree, degree]
  | x => simp [substitute, exprDegree, degree]
  | y => simp [substitute, exprDegree, degree]
  | add p q hp hq =>
      simp only [substitute, exprDegree, degree]
      exact Nat.max_le.mpr ⟨Nat.le_trans hp (Nat.le_max_left _ _), Nat.le_trans hq (Nat.le_max_right _ _)⟩
  | sub p q hp hq =>
      simp only [substitute, exprDegree, degree]
      exact Nat.max_le.mpr ⟨Nat.le_trans hp (Nat.le_max_left _ _), Nat.le_trans hq (Nat.le_max_right _ _)⟩
  | mul p q hp hq =>
      simp only [substitute, exprDegree, degree]
      exact Nat.add_le_add hp hq
theorem exponent_window (e : Expr) (m : Int) (hm : m ∈ exponents e) :
    -(Int.ofNat (exprDegree e)) ≤ m ∧ m ≤ Int.ofNat (exprDegree e) := by
  induction e generalizing m with
  | const => simp [exponents] at hm; subst m; simp [exprDegree]
  | z => simp [exponents] at hm; subst m; simp [exprDegree]
  | zInv => simp [exponents] at hm; subst m; simp [exprDegree]
  | add p q ihp ihq =>
      simp only [exponents, List.mem_append] at hm
      rcases hm with hm | hm
      · have h := ihp m hm
        have hle : Int.ofNat (exprDegree p) ≤ Int.ofNat (max (exprDegree p) (exprDegree q)) := Int.ofNat_le.mpr (Nat.le_max_left _ _)
        exact ⟨Int.le_trans (Int.neg_le_neg hle) h.1, Int.le_trans h.2 hle⟩
      · have h := ihq m hm
        have hle : Int.ofNat (exprDegree q) ≤ Int.ofNat (max (exprDegree p) (exprDegree q)) := Int.ofNat_le.mpr (Nat.le_max_right _ _)
        exact ⟨Int.le_trans (Int.neg_le_neg hle) h.1, Int.le_trans h.2 hle⟩
  | sub p q ihp ihq =>
      simp only [exponents, List.mem_append] at hm
      rcases hm with hm | hm
      · have h := ihp m hm
        have hle : Int.ofNat (exprDegree p) ≤ Int.ofNat (max (exprDegree p) (exprDegree q)) := Int.ofNat_le.mpr (Nat.le_max_left _ _)
        exact ⟨Int.le_trans (Int.neg_le_neg hle) h.1, Int.le_trans h.2 hle⟩
      · have h := ihq m hm
        have hle : Int.ofNat (exprDegree q) ≤ Int.ofNat (max (exprDegree p) (exprDegree q)) := Int.ofNat_le.mpr (Nat.le_max_right _ _)
        exact ⟨Int.le_trans (Int.neg_le_neg hle) h.1, Int.le_trans h.2 hle⟩
  | mul p q ihp ihq =>
      simp only [exponents, List.mem_flatMap] at hm
      rcases hm with ⟨a, ha, hm⟩
      simp only [List.mem_map] at hm
      rcases hm with ⟨b, hb, rfl⟩
      have hp := ihp a ha
      have hq := ihq b hb
      constructor
      · have h := Int.add_le_add hp.1 hq.1
        have hcast : Int.ofNat (exprDegree p + exprDegree q) = Int.ofNat (exprDegree p) + Int.ofNat (exprDegree q) := Int.natCast_add _ _
        change -(Int.ofNat (exprDegree p + exprDegree q)) ≤ a+b
        rw [hcast, Int.neg_add]
        exact h
      · have h := Int.add_le_add hp.2 hq.2
        have hcast : Int.ofNat (exprDegree p + exprDegree q) = Int.ofNat (exprDegree p) + Int.ofNat (exprDegree q) := Int.natCast_add _ _
        change a+b ≤ Int.ofNat (exprDegree p + exprDegree q)
        rw [hcast]
        exact h
theorem ellipse_polynomial_frequency_window (p : Poly2) (m : Int)
    (hm : m ∈ exponents (substitute p)) :
    -(Int.ofNat (degree p)) ≤ m ∧ m ≤ Int.ofNat (degree p) := by
  have h := exponent_window (substitute p) m hm
  have hd := substitute_degree_le p
  have hdeg : Int.ofNat (exprDegree (substitute p)) ≤ Int.ofNat (degree p) := Int.ofNat_le.mpr hd
  exact ⟨Int.le_trans (Int.neg_le_neg hdeg) h.1, Int.le_trans h.2 hdeg⟩
end EllipseResonance109
#print axioms EllipseResonance109.ellipse_polynomial_frequency_window
