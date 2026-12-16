import Init
import Std.Tactic

theorem eliminate_first (di ei : Int) : ei * di - di * ei = 0 := by
  rw [Int.mul_comm ei di, Int.sub_self]

def killed (x y : Int) : Prop :=
  (0 < x ∨ 0 < y) ∧ (x < 0 ∨ y < 0)

theorem zero_column_survives (y : Int) : ¬ killed 0 y := by
  simp [killed]
  omega

theorem quadrant_lemma (pp pn np nn : Bool)
    (h1 : ¬ (pp = true ∧ nn = true))
    (h2 : ¬ (pn = true ∧ np = true)) :
    (pp = false ∧ pn = false) ∨ (np = false ∧ nn = false) ∨
    (pp = false ∧ np = false) ∨ (pn = false ∧ nn = false) := by
  cases pp <;> cases pn <;> cases np <;> cases nn <;> simp_all

theorem exclusive_minor (di dj ej : Int) :
    di * ej - 0 * dj = di * ej := by simp

theorem product_lower (k s t a b : Nat)
    (ha : s ≤ k * a) (hb : t ≤ k * b) : s * t ≤ k * k * (a * b) := by
  calc
    s * t ≤ (k * a) * (k * b) := Nat.mul_le_mul ha hb
    _ = k * k * (a * b) := by ac_rfl

def P (h c : Nat) : Nat := 2*c*c+(2*h+15)*c+2*h*h+15*h+35

theorem P_step (h c : Nat) : P h c < P h (c+1) := by
  unfold P
  simp only [Nat.add_mul, Nat.mul_add]
  omega

#print axioms eliminate_first
#print axioms zero_column_survives
#print axioms quadrant_lemma
#print axioms exclusive_minor
#print axioms product_lower
#print axioms P_step
