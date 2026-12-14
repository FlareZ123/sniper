import Std
namespace MakZeroDetector14

def Good (lo hi x : Nat) : Prop := lo ≤ x ∧ x ≤ hi

instance (lo hi x : Nat) : Decidable (Good lo hi x) := by
  unfold Good
  infer_instance

def above (hi x : Nat) : Nat := if hi < x then 1 else 0

def firstBad (lo hi x : Nat) : Nat := if Good lo hi x then 0 else 1

def down (x y : Nat) : Nat := if y ≤ x then 1 else 0

-- A bad edge is a nonincrease or an exit from the designated interval.
def edgeBad (lo hi x y : Nat) : Nat :=
  if y ≤ x ∨ (Good lo hi x ∧ ¬ Good lo hi y) then 1 else 0

def walkBad (lo hi : Nat) (x : Nat) (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | y :: ys => edgeBad lo hi x y + walkBad lo hi y ys

def walkDown (x : Nat) (xs : List Nat) : Nat :=
  match xs with
  | [] => 0
  | y :: ys => down x y + walkDown y ys

def endVal (x : Nat) (xs : List Nat) : Nat :=
  match xs with
  | [] => x
  | y :: ys => endVal y ys

def goodIncreasing (lo hi : Nat) (x : Nat) (xs : List Nat) : Prop :=
  Good lo hi x ∧
    match xs with
    | [] => True
    | y :: ys => x < y ∧ goodIncreasing lo hi y ys

def detector (lo hi x : Nat) (xs : List Nat) : Nat :=
  firstBad lo hi x + walkBad lo hi x xs

theorem firstBad_zero (lo hi x : Nat) :
    firstBad lo hi x = 0 ↔ Good lo hi x := by
  unfold firstBad
  split <;> simp_all

theorem edgeBad_zero (lo hi x y : Nat) (hx : Good lo hi x) :
    edgeBad lo hi x y = 0 ↔ x < y ∧ Good lo hi y := by
  unfold edgeBad
  by_cases h : y ≤ x
  · simp [h, Nat.not_lt_of_ge h]
  · have hxy : x < y := by omega
    by_cases hy : Good lo hi y <;> simp [h, hx, hxy, hy]

theorem goodIncreasing_head (lo hi x : Nat) (xs : List Nat)
    (h : goodIncreasing lo hi x xs) : Good lo hi x := by
  cases xs <;> exact h.1

theorem walkBad_zero (lo hi : Nat) (x : Nat) (xs : List Nat)
    (hx : Good lo hi x) :
    walkBad lo hi x xs = 0 ↔ goodIncreasing lo hi x xs := by
  induction xs generalizing x with
  | nil => simp [walkBad, goodIncreasing, hx]
  | cons y ys ih =>
      constructor
      · intro h
        have hsum : edgeBad lo hi x y + walkBad lo hi y ys = 0 := h
        have he : edgeBad lo hi x y = 0 := by omega
        have hw : walkBad lo hi y ys = 0 := by omega
        have hxy := (edgeBad_zero lo hi x y hx).mp he
        exact ⟨hx, hxy.1, (ih y hxy.2).mp hw⟩
      · intro h
        have h' : Good lo hi x ∧ x < y ∧ goodIncreasing lo hi y ys := h
        have hy : Good lo hi y := goodIncreasing_head lo hi y ys h'.2.2
        have he := (edgeBad_zero lo hi x y hx).mpr ⟨h'.2.1, hy⟩
        have hw := (ih y hy).mpr h'.2.2
        simp [walkBad, he, hw]

theorem detector_zero (lo hi x : Nat) (xs : List Nat) :
    detector lo hi x xs = 0 ↔ goodIncreasing lo hi x xs := by
  constructor
  · intro h
    have hsum : firstBad lo hi x + walkBad lo hi x xs = 0 := h
    have hb : firstBad lo hi x = 0 := by omega
    have hw : walkBad lo hi x xs = 0 := by omega
    exact (walkBad_zero lo hi x xs ((firstBad_zero lo hi x).mp hb)).mp hw
  · intro h
    have hx : Good lo hi x := goodIncreasing_head lo hi x xs h
    simp [detector, (firstBad_zero lo hi x).mpr hx,
      (walkBad_zero lo hi x xs hx).mpr h]

theorem edge_potential (lo hi x y : Nat) :
    edgeBad lo hi x y + above hi x ≤ 2 * down x y + above hi y := by
  unfold edgeBad above down Good
  split <;> split <;> split <;> split <;> omega

theorem walk_potential (lo hi x : Nat) (xs : List Nat) :
    walkBad lo hi x xs + above hi x ≤
      2 * walkDown x xs + above hi (endVal x xs) := by
  induction xs generalizing x with
  | nil => simp [walkBad, walkDown, endVal]
  | cons y ys ih =>
      have he := edge_potential lo hi x y
      have hw := ih y
      simp only [walkBad, walkDown, endVal]
      omega

theorem detector_bound (lo hi x : Nat) (xs : List Nat) :
    detector lo hi x xs ≤ 2 * walkDown x xs + 2 := by
  have hp := walk_potential lo hi x xs
  have hf : firstBad lo hi x ≤ 1 := by unfold firstBad; split <;> omega
  have ha : above hi (endVal x xs) ≤ 1 := by unfold above; split <;> omega
  unfold detector
  omega

-- The final linear domination once the run bound is known.
theorem domination (a k d g : Nat) (hk : 1 ≤ k)
    (hd : d + 1 ≤ a + 2 * k) (hg : g ≤ 2 * d + 2) :
    g ≤ (2 * a + 4) * k := by
  have h : 2 * a ≤ 2 * a * k := Nat.le_mul_of_pos_right (2 * a) (by omega)
  rw [Nat.add_mul]
  omega

#print axioms firstBad_zero
#print axioms edgeBad_zero
#print axioms walkBad_zero
#print axioms detector_zero
#print axioms edge_potential
#print axioms walk_potential
#print axioms detector_bound
#print axioms domination

end MakZeroDetector14
