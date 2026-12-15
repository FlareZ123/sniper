import Std

namespace Rank3FullSpan42

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Literal six projection codes and the three quadratic moment coordinates.
def coords (n : Nat) : List Nat := [n % 5, n / 5 % 5, n / 25 % 5]
def t (i j k : Nat) : Nat :=
  if i == 0 && j == 0 && k == 0 then 1 else
  if (i==1 && j==0 && k==0) || (i==0 && j==1 && k==0) || (i==0 && j==0 && k==1) then 4 else
  if (i==0 && j==2 && k==2) || (i==2 && j==0 && k==2) || (i==2 && j==2 && k==0) then 1 else
  if i==1 && j==1 && k==1 then 1 else 0

def moment (a k : Nat) : Nat :=
  ((List.range 3).foldl (fun s i => s + (List.range 3).foldl
    (fun s j => s + (coords a)[i]! * (coords a)[j]! * t i j k) 0) 0) % 5

def rigidCodes : List Nat := [9,16,110,35,106,31]
-- Actual order is 2*[17,23,55,80,68,93].
def literalRigid : List Nat := [9,16,110,35,106,31]
def doubleCode (a : Nat) : Nat :=
  (2*(a%5))%5 + 5*((2*(a/5%5))%5) + 25*((2*(a/25%5))%5)

theorem rigid_literal : [17,23,55,80,68,93].map doubleCode = literalRigid := by decide

theorem moment_table : literalRigid.map (fun a => coords a ++ (List.range 3).map (moment a)) =
  [[4,1,0,3,0,0],[1,3,0,0,3,0],[0,2,4,1,4,0],[0,2,1,1,4,0],
   [1,1,4,0,0,3],[1,1,1,0,0,2]] := by decide

-- The literal integer budget rules out all six rigid projections.
-- No primality or ring tactic is needed: reduce to congruences of natural counts.
theorem rigid_budget (a b c d e f : Nat)
    (h0 : (4*a+b+e+f)%5=3)
    (h1 : (a+3*b+2*c+2*d+e+f)%5=0)
    (h2 : (4*c+d+4*e+f)%5=0)
    (h3 : (3*a+c+d)%5=0)
    (h4 : (3*b+4*c+4*d)%5=4)
    (_h5 : (3*e+2*f)%5=0) : a+b+c+d+e+f ≠ 13 := by
  omega

-- Exact binary words of the twelve actual types, with no distinct-value assumption.
def bxor (m : Nat) : Nat :=
  (List.range 12).foldl (fun x i => if m.testBit i then x ^^^ (i+4) else x) 0

def masks : List Nat := (List.range 4096).filter (fun m => bxor m == 0)

theorem binary_masks_count : masks.length = 256 := by decide

theorem normal_projection_values :
  let ys := [17,17,23,23,55,55,80,80,68,68,93,93]
  let sums := (List.range 3).map fun i =>
    ((ys.map fun x => (coords x)[i]!).foldl (· + ·) 0) % 5
  sums = [2,0,0] := by decide

-- Generic exact subset sum enumeration by positions, not by distinct labels.
def subsetSums {α : Type} (z : α) (add : α → α → α) : List α → List α
  | [] => [z]
  | a::xs => subsetSums z add xs ++ (subsetSums z add xs).map (add a)

theorem subsetSums_spec {α : Type} (z : α) (add : α → α → α)
    (xs : List α) (s : α) :
    s ∈ subsetSums z add xs ↔ ∃ ys : List α, ys.Sublist xs ∧ ys.foldr add z = s := by
  induction xs generalizing s with
  | nil => simp [subsetSums, eq_comm]
  | cons a xs ih =>
    constructor
    · intro h
      rw [subsetSums, List.mem_append] at h
      rcases h with h | h
      · obtain ⟨ys,hy,hs⟩ := (ih s).mp h
        exact ⟨ys,hy.cons a,hs⟩
      · rw [List.mem_map] at h
        obtain ⟨v,hv,heq⟩ := h
        obtain ⟨ys,hy,hs⟩ := (ih v).mp hv
        exact ⟨a::ys,hy.cons_cons a,by simp [hs,heq]⟩
    · rintro ⟨ys,hy,hs⟩
      rw [subsetSums,List.mem_append]
      cases hy with
      | cons _ h => exact Or.inl ((ih s).mpr ⟨_,h,hs⟩)
      | cons_cons _ h =>
        apply Or.inr
        rw [List.mem_map]
        exact ⟨_,(ih _).mpr ⟨_,h,rfl⟩,hs⟩

#print axioms rigid_literal
#print axioms moment_table
#print axioms rigid_budget
#print axioms binary_masks_count
#print axioms normal_projection_values
#print axioms subsetSums_spec

end Rank3FullSpan42
