import Std

namespace FKMObstruction60

def mag (A : Nat) (w : List Nat) : Nat :=
  w.foldr (fun a z => (A + 1 - a) * z) 1

theorem mag_pos (A : Nat) (w : List Nat) (h : ∀ a ∈ w, a ≤ A) :
    0 < mag A w := by
  induction w with
  | nil => simp [mag]
  | cons a w ih =>
    have ha : a ≤ A := h a (by simp)
    have hw : ∀ b ∈ w, b ≤ A := by
      intro b hb
      exact h b (by simp [hb])
    have hpos : 0 < A + 1 - a := by omega
    simp only [mag, List.foldr_cons]
    exact Nat.mul_pos hpos (ih hw)

def eval (A : Nat) (w : List Nat) : Int :=
  w.foldr (fun (a : Nat) (z : Int) => ((a : Int) - (A : Int) - 1) * z) 1

theorem eval_sign (A : Nat) (w : List Nat) (h : ∀ a ∈ w, a ≤ A) :
    eval A w = (-1 : Int)^w.length * (mag A w : Int) := by
  induction w with
  | nil => simp [eval, mag]
  | cons a w ih =>
    have ha : a ≤ A := h a (by simp)
    have hw : ∀ b ∈ w, b ≤ A := by
      intro b hb
      exact h b (by simp [hb])
    have hx : (a : Int) - (A : Int) - 1 = -((A+1-a : Nat) : Int) := by omega
    simp only [eval, mag, List.foldr_cons, List.length_cons]
    change ((a : Int) - (A : Int) - 1) * eval A w =
      (-1 : Int)^(w.length+1) * (↑((A + 1 - a) * mag A w) : Int)
    rw [ih hw, hx, Int.natCast_mul, Int.pow_succ]
    simp [Int.mul_assoc, Int.mul_comm, Int.mul_left_comm, Int.mul_neg, Int.neg_mul]

def total (A : Nat) (W : List (List Nat)) : Nat := (W.map (mag A)).sum

theorem total_pos (A : Nat) (W : List (List Nat)) (hn : W ≠ [])
    (h : ∀ w ∈ W, ∀ a ∈ w, a ≤ A) : 0 < total A W := by
  cases W with
  | nil => contradiction
  | cons w W =>
    have hw : 0 < mag A w := mag_pos A w (h w (by simp))
    simp [total]
    omega

theorem sum_sign (A n : Nat) (W : List (List Nat))
    (h : ∀ w ∈ W, w.length = n ∧ ∀ a ∈ w, a ≤ A) :
    (W.map (eval A)).sum = (-1 : Int)^n * (total A W : Int) := by
  induction W with
  | nil => simp [total]
  | cons w W ih =>
    have hw := h w (by simp)
    have hW : ∀ v ∈ W, v.length = n ∧ ∀ a ∈ v, a ≤ A := by
      intro v hv
      exact h v (by simp [hv])
    have he := eval_sign A w hw.2
    rw [hw.1] at he
    simp only [List.map_cons, List.sum_cons]
    rw [he, ih hW]
    simp [total, Int.mul_add]

theorem nonzero_at_minus_A_minus_one (A n : Nat) (W : List (List Nat))
    (hn : W ≠ []) (h : ∀ w ∈ W, w.length = n ∧ ∀ a ∈ w, a ≤ A) :
    (W.map (eval A)).sum ≠ 0 := by
  rw [sum_sign A n W h]
  have hp := total_pos A W hn (fun w hw => (h w hw).2)
  exact Int.mul_ne_zero (Int.pow_ne_zero (by decide)) (by omega)

example : eval 3 [0,1,1,2,2,2,3,3,4] = 0 := by decide

#print axioms nonzero_at_minus_A_minus_one
end FKMObstruction60
