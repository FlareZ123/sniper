import Std.Tactic

def allSel : List Nat → Nat
  | [] => 1
  | x :: xs => x * allSel xs

theorem sum_le_length (xs : List Nat) (h : ∀ x ∈ xs, x ≤ 1) :
    xs.sum ≤ xs.length := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have ha := h a (by simp)
    have hb : ∀ x ∈ xs, x ≤ 1 := by
      intro x hx
      exact h x (by simp [hx])
    have hh := ih hb
    simp
    omega

/-- 0/1 support product dominates the affine union bound. -/
theorem support_lower (xs : List Nat) (h : ∀ x ∈ xs, x ≤ 1) :
    xs.sum + 1 ≤ xs.length + allSel xs := by
  induction xs with
  | nil => simp [allSel]
  | cons a xs ih =>
    have ha : a ≤ 1 := h a (by simp)
    have hb : ∀ x ∈ xs, x ≤ 1 := by
      intro x hx
      exact h x (by simp [hx])
    have hh := ih hb
    have hs := sum_le_length xs hb
    have cases : a = 0 ∨ a = 1 := by omega
    rcases cases with rfl | rfl <;> simp [allSel] <;> omega

theorem conditional_clique (n z u : Nat) (hu : u ≤ 1) (hz : z ≤ n)
    (hc : u = 1 → z ≤ 1) : z + (n-1)*u ≤ n := by
  have h : u = 0 ∨ u = 1 := by omega
  rcases h with rfl | rfl
  · simpa using hz
  · simp
    have h := hc rfl
    omega

theorem fix_zero (U r goal value : Int) (x : Int)
    (hx : x = 0 ∨ x = 1) (hval : value ≥ goal)
    (hu : x = 1 → value ≤ U + min 0 r)
    (hcut : U + min 0 r < goal) : x = 0 := by
  rcases hx with h | h
  · exact h
  · have := hu h
    omega

theorem fix_one (U r goal value : Int) (x : Int)
    (hx : x = 0 ∨ x = 1) (hval : value ≥ goal)
    (hu : x = 0 → value ≤ U - max 0 r)
    (hcut : U - max 0 r < goal) : x = 1 := by
  rcases hx with h | h
  · have := hu h
    omega
  · exact h

#print axioms support_lower
#print axioms conditional_clique
#print axioms fix_zero
#print axioms fix_one
