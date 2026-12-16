import Std

namespace HalasiTranspose39

def dot {ι : Type} (l : List ι) (x y : ι → Rat) : Rat :=
  (l.map (fun i => x i * y i)).sum

theorem dot_symm {ι : Type} (l : List ι) (x y : ι → Rat) :
    dot l x y = dot l y x := by
  unfold dot
  rw [List.map_congr_left (fun i _ => Rat.mul_comm (x i) (y i))]

def Block (a b : Nat) := (Fin a → Fin b → Rat) × (Fin a → Fin a → Rat)

def zeroBlock (a b : Nat) : Block a b := (fun _ _ => 0, fun _ _ => 0)

def mulBlock {a b : Nat} (u v : Block a b) : Block a b :=
  (fun _ _ => 0, fun i j => dot (List.finRange b) (u.1 i) (v.1 j))

theorem dot_zero_left {ι : Type} (l : List ι) (y : ι → Rat) :
    dot l (fun _ => 0) y = 0 := by
  induction l with
  | nil => rfl
  | cons i l ih => simp [dot, Rat.zero_mul, Rat.zero_add, dot] at ih ⊢; exact ih

theorem dot_zero_right {ι : Type} (l : List ι) (x : ι → Rat) :
    dot l x (fun _ => 0) = 0 := by
  rw [dot_symm]; exact dot_zero_left l x

theorem cube_zero_left {a b : Nat} (u v w : Block a b) :
    mulBlock (mulBlock u v) w = zeroBlock a b := by
  unfold mulBlock zeroBlock
  congr 1
  funext i j
  exact dot_zero_left _ _

theorem cube_zero_right {a b : Nat} (u v w : Block a b) :
    mulBlock u (mulBlock v w) = zeroBlock a b := by
  unfold mulBlock zeroBlock
  congr 1
  funext i j
  exact dot_zero_right _ _

theorem associative {a b : Nat} (u v w : Block a b) :
    mulBlock (mulBlock u v) w = mulBlock u (mulBlock v w) := by
  rw [cube_zero_left, cube_zero_right]

theorem comm_diagonal_zero {a b : Nat} (u v : Block a b) (i : Fin a) :
    (mulBlock u v).2 i i - (mulBlock v u).2 i i = 0 := by
  change dot (List.finRange b) (u.1 i) (v.1 i) - dot (List.finRange b) (v.1 i) (u.1 i) = 0
  rw [dot_symm (List.finRange b) (u.1 i) (v.1 i), Rat.sub_self]

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases (Rat.le_total : 0 ≤ x ∨ x ≤ 0) with h|h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by simpa using Rat.neg_le_neg h
    have hh := Rat.mul_nonneg hn hn
    rwa [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg] at hh

theorem square_eq_zero (x : Rat) (h : x*x = 0) : x = 0 := by
  by_cases hn : x = 0
  · exact hn
  exfalso
  rcases (Rat.le_total : 0 ≤ x ∨ x ≤ 0) with hp|hp
  · have ht := Rat.lt_of_le_of_ne hp (Ne.symm hn)
    have hs := Rat.mul_pos ht ht
    rw [h] at hs
    exact Rat.lt_irrefl hs
  · have ht := Rat.lt_of_le_of_ne hp hn
    have ht' : 0 < -x := by simpa using Rat.neg_lt_neg ht
    have hs := Rat.mul_pos ht' ht'
    rw [Rat.neg_mul, Rat.mul_neg, Rat.neg_neg, h] at hs
    exact Rat.lt_irrefl hs

theorem sum_squares_nonneg {ι : Type} (l : List ι) (x : ι → Rat) : 0 ≤ dot l x x := by
  induction l with
  | nil => exact Rat.le_refl
  | cons i l ih => exact Rat.add_nonneg (square_nonneg (x i)) ih

theorem zero_sum_squares {ι : Type} (l : List ι) (x : ι → Rat)
    (h : dot l x x = 0) : ∀ i ∈ l, x i = 0 := by
  induction l with
  | nil => simp
  | cons j l ih =>
    change x j * x j + dot l x x = 0 at h
    have hp := square_nonneg (x j)
    have hq := sum_squares_nonneg l x
    have h1 : x j * x j ≤ 0 := by
      calc
        x j * x j = x j * x j + 0 := (Rat.add_zero _).symm
        _ ≤ x j * x j + dot l x x := Rat.add_le_add_left.mpr hq
        _ = 0 := h
    have h2 : dot l x x = 0 := by
      have hh := Rat.le_antisymm h1 hp
      simpa [hh, Rat.zero_add] using h
    intro i hi
    rcases List.mem_cons.mp hi with he|he
    · subst i; exact square_eq_zero _ (Rat.le_antisymm h1 hp)
    · exact ih h2 i he

theorem diagonal_square_forces_zero {a b : Nat} (u : Block a b)
    (h : ∀ i, (mulBlock u u).2 i i = 0) : u.1 = fun _ _ => 0 := by
  funext i j
  apply zero_sum_squares (List.finRange b) (u.1 i) (h i) j
  simp

end HalasiTranspose39

#print axioms HalasiTranspose39.associative
#print axioms HalasiTranspose39.comm_diagonal_zero
#print axioms HalasiTranspose39.diagonal_square_forces_zero
