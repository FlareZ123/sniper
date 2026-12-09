import Std

namespace GeneralGrowth55

def replaceSum {α : Type} (F : List α → Int) (pre : List α) : List (α × α) → Int
  | [] => 0
  | (a,b) :: xs =>
    F (pre ++ a :: xs.map Prod.fst) - F (pre ++ b :: xs.map Prod.fst)
      + replaceSum F (pre ++ [b]) xs

/-- Finite coordinate replacement; valid for formal signed edge sums as entries. -/
theorem replacement_telescope {α : Type} (F : List α → Int)
    (pre : List α) (xs : List (α × α)) :
    replaceSum F pre xs = F (pre ++ xs.map Prod.fst) - F (pre ++ xs.map Prod.snd) := by
  induction xs generalizing pre with
  | nil => simp [replaceSum]
  | cons p xs ih =>
    rcases p with ⟨a,b⟩
    simp only [replaceSum, List.map_cons, Prod.fst, Prod.snd]
    rw [ih]
    simp only [List.append_assoc, List.singleton_append]
    omega

def pathCost {α : Type} (w : α → α → Int) (a : α) : List α → Int
  | [] => 0
  | b::bs => w a b + pathCost w b bs

def lastVertex {α : Type} (a : α) : List α → α
  | [] => a
  | b::bs => lastVertex b bs

theorem edge_reweight {α : Type} (w c : α → α → Int) (d : α → Int)
    (h : ∀ a b, c a b = w a b + d a - d b)
    (a : α) (xs : List α) :
    pathCost c a xs = pathCost w a xs + d a - d (lastVertex a xs) := by
  induction xs generalizing a with
  | nil => simp [pathCost, lastVertex]
  | cons b bs ih =>
    simp only [pathCost, lastVertex]
    rw [h, ih]
    omega

theorem nonnegative_cost (L R W du dv : Int)
    (hL : du ≤ L) (hR : 0 ≤ R + dv) (hW : dv ≤ du + W) :
    0 ≤ L-du ∧ 0 ≤ R+dv ∧ 0 ≤ W+du-dv := by omega

#print axioms replacement_telescope
#print axioms edge_reweight
#print axioms nonnegative_cost
end GeneralGrowth55
