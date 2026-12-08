import Std
import Lean

namespace MedialQuotientCenters6

variable {A B : Type}

def op (star : B) (aa : A → A → B) (ab : A → B → B) :
    Sum A B → Sum A B → Sum A B
  | .inl a, .inl b => .inr (aa a b)
  | .inl a, .inr b => .inr (ab a b)
  | .inr b, .inl a => .inr (ab a b)
  | .inr _, .inr _ => .inr star

theorem image_right (star : B) (aa : A → A → B) (ab : A → B → B)
    (x y : Sum A B) : ∃ b, op star aa ab x y = .inr b := by
  cases x <;> cases y <;> exact ⟨_, rfl⟩

theorem comm (star : B) (aa : A → A → B) (ab : A → B → B)
    (ha : ∀ a b, aa a b = aa b a) (x y : Sum A B) :
    op star aa ab x y = op star aa ab y x := by
  cases x <;> cases y <;> simp [op, ha]

theorem collapse (star : B) (aa : A → A → B) (ab : A → B → B)
    (x y z w : Sum A B) :
    op star aa ab (op star aa ab x y) (op star aa ab z w) = .inr star := by
  obtain ⟨b, hb⟩ := image_right star aa ab x y
  obtain ⟨c, hc⟩ := image_right star aa ab z w
  rw [hb, hc]
  rfl

theorem medial (star : B) (aa : A → A → B) (ab : A → B → B)
    (x y z w : Sum A B) :
    op star aa ab (op star aa ab x y) (op star aa ab z w) =
    op star aa ab (op star aa ab x z) (op star aa ab y w) := by
  rw [collapse, collapse]

theorem min_split (a b c d : Nat) :
    min (a+b) (c+d) ≤ min a c + min a d + min b c + min b d := by
  simp only [Nat.min_def]
  split <;> split <;> split <;> split <;> split <;> omega

theorem excluded_matching_color (a b : Nat) :
    min (a+1) (b+1) = min a b + 1 := by omega

-- At a common point of two B rows, private ownership is unique.
theorem distinct_private_min (a b p r C : Nat)
    (ha : a ≤ C) (hb : b ≤ C) (h : p = 0 ∨ r = 0) :
    min (a+p) (b+r) ≤ C := by
  rcases h with hp|hr <;> omega

-- One exceptional point of at most eight, plus ordinary points.
theorem ab_eight_points (U C : Nat) :
    max (U+7*C) (8*C) ≤ max U C + 7*C := by omega

theorem hall_equal_capacity (s : Nat) :
    s*((s+1)^2+(s+1)+1)+1 = (s+1)^3 := by grind

def theta : Rat := 93/1000
def privateRate : Rat := 7/50
def aaLead : Rat := 28*theta + 2*privateRate*privateRate
def abLead : Rat := (32-28*privateRate)*theta
def bbLead : Rat := 2+8*(1-privateRate)*theta
def upperLead : Rat := 1652/625

theorem lead_values :
    aaLead = upperLead ∧ abLead = (32643/12500 : Rat) ∧
    bbLead = (16499/6250 : Rat) := by decide +kernel

theorem lead_envelope :
    aaLead ≤ upperLead ∧ abLead ≤ upperLead ∧ bbLead ≤ upperLead := by decide +kernel

theorem cube_exact :
    upperLead^3 / (8*theta)^2 = (4508479808/135140625 : Rat) := by decide +kernel

theorem strict_upper :
    upperLead^3 / (8*theta)^2 < (161/50 : Rat)^3 := by decide +kernel

theorem improves_old :
    (161/50 : Rat)^3 < (125/2 : Rat) := by decide +kernel

#print axioms image_right
#print axioms comm
#print axioms collapse
#print axioms medial
#print axioms min_split
#print axioms excluded_matching_color
#print axioms distinct_private_min
#print axioms ab_eight_points
#print axioms hall_equal_capacity
#print axioms lead_values
#print axioms lead_envelope
#print axioms cube_exact
#print axioms strict_upper
#print axioms improves_old
end MedialQuotientCenters6
