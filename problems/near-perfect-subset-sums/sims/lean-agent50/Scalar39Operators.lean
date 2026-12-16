import Scalar39Indexed
import Scalar39Signature

namespace Scalar39Agent50
set_option maxRecDepth 100000
set_option maxHeartbeats 0
set_option exponentiation.threshold 10000

abbrev Res := Fin 11
abbrev CountRow := Nat → Res → Nat

def back (y : Res) (z : Nat) : Res := ⟨(y.val+11-z%11)%11, Nat.mod_lt _ (by decide)⟩
def shiftRow (d z : Nat) (F : CountRow) : CountRow := fun k y => if d≤k then F (k-d) (back y z) else 0
def rowAdd (F G : CountRow) : CountRow := fun k y => F k y+G k y
def rowScale (c : Nat) (F : CountRow) : CountRow := fun k y => c*F k y
def rowSum (xs : List CountRow) : CountRow := fun k y => (xs.map (fun F => F k y)).sum

def rowModEq (p : Nat) (F G : CountRow) : Prop := ∀ k y, F k y %p = G k y %p

theorem back_zero (y : Res) : back y 0 = y := by
  apply Fin.ext
  have hy := y.isLt
  simp [back, Nat.mod_eq_of_lt hy]

theorem back_add (y : Res) (z w : Nat) : back (back y z) w = back y (z+w) := by
  apply Fin.ext
  have hy := y.isLt
  simp only [back]
  omega

theorem shift_zero (F : CountRow) : shiftRow 0 0 F = F := by
  funext k y
  simp [shiftRow,back_zero]

theorem shift_comp (d z e w : Nat) (F : CountRow) :
    shiftRow d z (shiftRow e w F) = shiftRow (d+e) (z+w) F := by
  funext k y
  unfold shiftRow
  by_cases h : d+e≤k
  · have hd : d≤k := by omega
    have he : e≤k-d := by omega
    simp [h,hd,he,back_add,show k-d-e=k-(d+e) by omega]
  · by_cases hd:d≤k
    · have he : ¬e≤k-d := by omega
      simp [h,hd,he]
    · simp [h,hd]

theorem shift_comm (d z e w : Nat) (F : CountRow) :
    shiftRow d z (shiftRow e w F) = shiftRow e w (shiftRow d z F) := by
  rw [shift_comp,shift_comp,Nat.add_comm d e,Nat.add_comm z w]

theorem shift_add (d z : Nat) (F G : CountRow) :
    shiftRow d z (rowAdd F G) = rowAdd (shiftRow d z F) (shiftRow d z G) := by
  funext k y; by_cases h:d≤k <;> simp [shiftRow,rowAdd,h]

theorem shift_scale (d z c : Nat) (F : CountRow) :
    shiftRow d z (rowScale c F) = rowScale c (shiftRow d z F) := by
  funext k y; by_cases h:d≤k <;> simp [shiftRow,rowScale,h]

theorem rowSum_nil : rowSum [] = (fun _ _ => 0) := rfl

theorem rowSum_cons (F : CountRow) (xs : List CountRow) : rowSum (F::xs) = rowAdd F (rowSum xs) := rfl

theorem rowSum_append (xs ys : List CountRow) : rowSum (xs++ys) = rowAdd (rowSum xs) (rowSum ys) := by
  funext k y; simp [rowSum,rowAdd,List.sum_append]

theorem shift_sum (d z : Nat) (xs : List CountRow) :
    shiftRow d z (rowSum xs) = rowSum (xs.map (shiftRow d z)) := by
  induction xs with
  | nil => funext k y; simp [rowSum,shiftRow]
  | cons F xs ih => simp only [rowSum_cons,shift_add,ih,List.map_cons]

theorem sum_rowAdd (xs : List α) (F G : α → CountRow) :
    rowSum (xs.map fun x => rowAdd (F x) (G x)) = rowAdd (rowSum (xs.map F)) (rowSum (xs.map G)) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    simp only [List.map_cons,rowSum_cons,ih]
    funext k y; simp only [rowAdd]; omega

theorem sum_rowScale (xs : List α) (F : α → CountRow) (c : Nat) :
    rowSum (xs.map fun x => rowScale c (F x)) = rowScale c (rowSum (xs.map F)) := by
  induction xs with
  | nil => funext k y; simp [rowSum,rowScale]
  | cons x xs ih => simp only [List.map_cons,rowSum_cons,ih]; funext k y; simp [rowAdd,rowScale,Nat.mul_add]

theorem rowSum_perm {xs ys : List CountRow} (h : xs.Perm ys) : rowSum xs=rowSum ys := by
  induction h with
  | nil => rfl
  | cons a h ih => rw [rowSum_cons,rowSum_cons,ih]
  | swap x y l => funext k y'; simp [rowSum,rowAdd,Nat.add_comm,Nat.add_left_comm]
  | trans p q hp hq => exact hp.trans hq

theorem rowSum_replicate (n : Nat) (F : CountRow) : rowSum (List.replicate n F) = rowScale n F := by
  induction n with
  | zero => funext k y; simp [rowSum,rowScale]
  | succ n ih => simp only [List.replicate_succ,rowSum_cons,ih]; funext k y; simp [rowAdd,rowScale,Nat.add_mul,Nat.add_comm]

theorem rowSum_flatMap (xs : List α) (F : α → List CountRow) :
    rowSum (xs.flatMap F) = rowSum (xs.map (fun x => rowSum (F x))) := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [List.flatMap_cons,rowSum_append,rowSum_cons,ih]

-- Degrees of all indexed subsets of n distinct occurrences, with repetitions.
def degrees : Nat → List Nat
  | 0 => [0]
  | n+1 => degrees n ++ (degrees n).map (·+1)

def powerRow (d z n : Nat) (F : CountRow) : CountRow := rowSum ((degrees n).map fun j => shiftRow (d*j) (z*j) F)

theorem power_zero (d z : Nat) (F : CountRow) : powerRow d z 0 F=F := by
  funext k y; simp [powerRow,degrees,rowSum,shiftRow,back_zero]

theorem power_succ (d z n : Nat) (F : CountRow) :
    powerRow d z (n+1) F = rowAdd (powerRow d z n F) (shiftRow d z (powerRow d z n F)) := by
  unfold powerRow
  rw [degrees,List.map_append,rowSum_append,shift_sum,List.map_map,List.map_map]
  congr 1
  congr 1
  apply List.map_congr_left
  intro j hj
  simp only [Function.comp_apply,shift_comp,Nat.mul_add,Nat.mul_one,Nat.add_comm d,Nat.add_comm z]

def weightedDegrees (n : Nat) : List Nat := (List.range (n+1)).flatMap fun j => List.replicate (choose n j) j

theorem degrees_bound (n : Nat) : ∀ j∈degrees n,j≤n := by
  induction n with
  | zero => simp [degrees]
  | succ n ih =>
    intro j hj
    simp only [degrees,List.mem_append] at hj
    rcases hj with hj|hj
    · have h := ih j hj; omega
    · obtain ⟨i,hi,rfl⟩ := List.mem_map.mp hj
      have h := ih i hi; omega

theorem weighted_bound (n : Nat) : ∀ j∈weightedDegrees n,j≤n := by
  intro j hj
  unfold weightedDegrees at hj
  obtain ⟨i,hi,hj⟩ := List.mem_flatMap.mp hj
  have he : j=i := (List.mem_replicate.mp hj).2
  subst j
  have hi' := List.mem_range.mp hi
  omega

-- Only the small exponents 0..11 are used. Exact count equality is checked
-- in the kernel; support bounds cover all other natural degrees.
theorem degrees_perm (n : Nat) (hn:n≤11) : (degrees n).Perm (weightedDegrees n) := by
  apply List.perm_iff_count.mpr
  intro j
  by_cases hj:j≤11
  · exact (show ∀ n j : Fin 12, (degrees n.val).count j.val=(weightedDegrees n.val).count j.val by decide +kernel) ⟨n,by omega⟩ ⟨j,by omega⟩
  · have h1:j∉degrees n := fun h => hj (Nat.le_trans (degrees_bound n j h) hn)
    have h2:j∉weightedDegrees n := fun h => hj (Nat.le_trans (weighted_bound n j h) hn)
    simp [List.count_eq_zero.mpr h1,List.count_eq_zero.mpr h2]

theorem power_weighted (d z n : Nat) (F : CountRow) (hn:n≤11) :
    powerRow d z n F = rowSum ((List.range (n+1)).map fun j => rowScale (choose n j) (shiftRow (d*j) (z*j) F)) := by
  unfold powerRow
  rw [rowSum_perm ((degrees_perm n hn).map _)]
  unfold weightedDegrees
  rw [List.map_flatMap,rowSum_flatMap]
  congr 1
  apply List.map_congr_left
  intro j hj
  rw [List.map_replicate,rowSum_replicate]

def counts (xs : List Nat) : CountRow := fun k y => countAt xs k y.val

theorem counts_cons (x : Nat) (xs : List Nat) : counts (x::xs) = rowAdd (counts xs) (shiftRow 1 x (counts xs)) := by
  funext k y
  have h := countAt_step x xs k y.val y.isLt
  unfold counts rowAdd shiftRow back
  rw [h]
  by_cases hk:k=0
  · simp [hk]
  · simp [hk,show 1≤k by omega]

theorem counts_repeat (n x : Nat) (xs : List Nat) :
    counts (List.replicate n x ++ xs) = powerRow 1 x n (counts xs) := by
  induction n with
  | zero => simp [power_zero]
  | succ n ih => simp only [List.replicate_succ,List.cons_append,counts_cons,ih,power_succ]

-- Congruence is preserved by every integer linear combination of shifts.
theorem shift_modEq (p d z : Nat) (F G : CountRow) (h:rowModEq p F G) : rowModEq p (shiftRow d z F) (shiftRow d z G) := by
  intro k y; by_cases hh:d≤k
  · simp only [shiftRow,if_pos hh]; exact h _ _
  · simp [shiftRow,hh]

theorem add_modEq (p : Nat) (F G H J : CountRow) (h:rowModEq p F G) (hh:rowModEq p H J) :
    rowModEq p (rowAdd F H) (rowAdd G J) := by
  intro k y; simp only [rowAdd]; rw [Nat.add_mod,h k y,hh k y,← Nat.add_mod]

theorem scale_modEq (p c : Nat) (F G : CountRow) (h:rowModEq p F G) : rowModEq p (rowScale c F) (rowScale c G) := by
  intro k y; simp only [rowScale]; rw [Nat.mul_mod,h k y,← Nat.mul_mod]

theorem sum_modEq (p : Nat) (xs : List α) (F G : α → CountRow) (h : ∀ x∈xs,rowModEq p (F x) (G x)) :
    rowModEq p (rowSum (xs.map F)) (rowSum (xs.map G)) := by
  induction xs with
  | nil => intro k y; rfl
  | cons x xs ih =>
    simp only [List.map_cons,rowSum_cons]
    exact add_modEq _ _ _ _ _ (h x (by simp)) (ih (fun t ht => h t (by simp [ht])))

theorem power_modEq (p d z n : Nat) (F G : CountRow) (h:rowModEq p F G) : rowModEq p (powerRow d z n F) (powerRow d z n G) :=
  sum_modEq p _ _ _ (fun j _ => shift_modEq p _ _ _ _ h)

#print axioms shift_comp
#print axioms degrees_perm
#print axioms counts_repeat
end Scalar39Agent50
