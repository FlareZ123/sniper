import Std

namespace HookPuncture44

def hookShifts (a b : Nat) : List Nat :=
  List.range (a - 1) ++ List.range b

def hookSize (a b : Nat) : Nat := a + b - 1

def hookCap (a b : Nat) : Nat := max (a - 2) (b - 1)

def risingWord (t : Int) (shifts : List Nat) : Int :=
  (shifts.map (fun (s : Nat) => t + (s : Int))).prod

theorem hook_shifts_length (a b : Nat) (ha : 1 ≤ a) :
    (hookShifts a b).length = hookSize a b := by
  simp [hookShifts, hookSize, List.length_range]
  omega

theorem hook_shifts_bounded (a b : Nat) :
    ∀ s ∈ hookShifts a b, s ≤ hookCap a b := by
  intro s hs
  simp only [hookShifts, List.mem_append, List.mem_range] at hs
  rcases hs with hs | hs
  · have hlt : s < a - 1 := hs
    have hle : s ≤ a - 2 := by omega
    exact Nat.le_trans hle (Nat.le_max_left _ _)
  · have hlt : s < b := hs
    have hle : s ≤ b - 1 := by omega
    exact Nat.le_trans hle (Nat.le_max_right _ _)

theorem hook_cap_eq_height_minus_one (a b : Nat) (ha : 1 ≤ a) :
    hookCap a b = max (a - 1) b - 1 := by
  simp [hookCap]
  omega

/-- The coefficient is abstracted: in the manuscript it is
    Nat.choose (a+b-1) (a-1), the chain interleaving count. -/
def hookNormalized (a b : Nat) (m : Nat) (t : Int) : Int :=
  (m : Int) * risingWord t (List.range (a - 1)) *
    risingWord t (List.range b)

theorem hook_normalized_is_bounded_word (a b : Nat) (m : Nat) (t : Int) :
    hookNormalized a b m t =
      (m : Int) * risingWord t (hookShifts a b) := by
  simp [hookNormalized, hookShifts, risingWord, List.map_append,
    List.prod_append, Int.mul_assoc]

#print axioms hook_shifts_bounded
#print axioms hook_normalized_is_bounded_word

end HookPuncture44
