import Std

namespace ConvexTranslateUpper

/-- The antitonic-increment inequality for a concave profile, evaluated on
    an arbitrary integer coordinate grid. The real concavity derivation is
    analytic; this certificate verifies the exact comparison and ties. -/
def ConcaveIncrements (f : Int → Int) : Prop :=
  ∀ (u v d : Int), u ≤ v → 0 ≤ d → f (v+d) - f v ≤ f (u+d) - f u

def InsideUpper (f : Int → Int) (qx qy px py : Int) : Prop :=
  py ≤ qy + f (px-qx)

theorem shifted_profile_ordered_diagonal_free
    (f : Int → Int) (hf : ConcaveIncrements f)
    (ax ay bx bY px py rx ry : Int)
    (hrow : bx ≤ ax) (hcol : px ≤ rx)
    (h11 : InsideUpper f ax ay px py)
    (h22 : InsideUpper f bx bY rx ry) :
    InsideUpper f ax ay rx ry ∨ InsideUpper f bx bY px py := by
  have hu : px-ax ≤ rx-ax := by omega
  have hd : 0 ≤ ax-bx := by omega
  have h := hf (px-ax) (rx-ax) (ax-bx) hu hd
  have hp : px-ax+(ax-bx) = px-bx := by omega
  have hr : rx-ax+(ax-bx) = rx-bx := by omega
  rw [hp, hr] at h
  unfold InsideUpper at *
  by_cases hc : ry ≤ ay + f (rx-ax)
  · exact Or.inl hc
  · right; omega

/-- If the profile has been extended negatively outside the domain at each
    relevant argument, an upper test at nonnegative height excludes those
    arguments automatically and is exactly membership in the original body. -/
theorem upper_test_exact
    (lo hi x y lower upper extended : Int)
    (hnonneg : 0 ≤ y)
    (hlower : lo ≤ x → x ≤ hi → lower ≤ 0)
    (heq : lo ≤ x → x ≤ hi → extended = upper)
    (hneg : (x < lo ∨ hi < x) → extended < 0) :
    (lo ≤ x ∧ x ≤ hi ∧ lower ≤ y ∧ y ≤ upper) ↔ y ≤ extended := by
  constructor
  · rintro ⟨hl, hh, _, hy⟩
    rw [heq hl hh]
    exact hy
  · intro hy
    have hl : lo ≤ x := by
      by_cases h : lo ≤ x
      · exact h
      · have hn := hneg (Or.inl (by omega))
        omega
    have hh : x ≤ hi := by
      by_cases h : x ≤ hi
      · exact h
      · have hn := hneg (Or.inr (by omega))
        omega
    exact ⟨hl, hh, Int.le_trans (hlower hl hh) hnonneg, by simpa [heq hl hh] using hy⟩

#print axioms shifted_profile_ordered_diagonal_free
#print axioms upper_test_exact

end ConvexTranslateUpper
