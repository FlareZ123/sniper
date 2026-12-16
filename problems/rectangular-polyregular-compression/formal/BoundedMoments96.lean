import Std
set_option autoImplicit false
namespace BoundedMoments96

def pd (x : Int) : List Int → Int
| [] => 1
| r :: rs => (x-r)*pd x rs

def ws (xs : List Int) (w : Int → Int) (roots : List Int) (k : Nat) : Int :=
  (xs.map (fun x => w x * x^k * pd x roots)).sum

theorem ws_roots_cons (xs : List Int) (w : Int → Int) (rs : List Int)
    (r : Int) (k : Nat) :
    ws xs w (r::rs) k = ws xs w rs (k+1) - r*ws xs w rs k := by
  induction xs with
  | nil => simp [ws]
  | cons x xs ih =>
    change w x * x^k * ((x-r)*pd x rs) + ws xs w (r::rs) k =
      w x * x^(k+1) * pd x rs + ws xs w rs (k+1) -
      r*(w x*x^k*pd x rs + ws xs w rs k)
    rw [ih,Int.pow_succ]
    grind

theorem all_weighted_zero (xs : List Int) (w : Int → Int)
    (h : ∀ k : Nat, ws xs w [] k = 0) :
    ∀ (roots : List Int) (k : Nat), ws xs w roots k = 0 := by
  intro roots
  induction roots with
  | nil => exact h
  | cons r rs ih =>
    intro k
    rw [ws_roots_cons, ih, ih]
    simp

theorem pd_zero_of_mem (x : Int) (rs : List Int) (h : x ∈ rs) :
    pd x rs = 0 := by
  induction rs with
  | nil => simp at h
  | cons r rs ih =>
    simp only [List.mem_cons] at h
    rcases h with h | h
    · simp [pd,h]
    · simp [pd,ih h]

theorem pd_ne_zero (x : Int) (rs : List Int) (h : x ∉ rs) :
    pd x rs ≠ 0 := by
  induction rs with
  | nil => simp [pd]
  | cons r rs ih =>
    have h1 : x ≠ r := fun e => h (by simp [e])
    have h2 : x ∉ rs := fun e => h (by simp [e])
    have h3 : x-r ≠ 0 := by omega
    exact Int.mul_ne_zero h3 (ih h2)

theorem ws_zero_on_roots (xs rs : List Int) (w : Int → Int) (k : Nat)
    (h : ∀ x ∈ xs, x ∈ rs) : ws xs w rs k = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx : x ∈ rs := h x (by simp)
    have ht : ∀ y ∈ xs, y ∈ rs := fun y hy => h y (by simp [hy])
    change w x * x^k * pd x rs + ws xs w rs k = 0
    rw [pd_zero_of_mem x rs hx, ih ht]
    simp

theorem head_weight_zero (a : Int) (xs : List Int) (w : Int → Int)
    (ha : a ∉ xs) (h : ∀ k : Nat, ws (a::xs) w [] k = 0) :
    w a = 0 := by
  have hh := all_weighted_zero (a::xs) w h xs 0
  have ht := ws_zero_on_roots xs xs w 0 (fun _ hx => hx)
  simp only [ws,List.map_cons,List.sum_cons,Int.pow_zero,Int.mul_one] at hh
  have he : (List.map (fun x => w x * pd x xs) xs).sum = 0 := by simpa [ws] using ht
  rw [he, Int.add_zero] at hh
  exact (Int.mul_eq_zero.mp hh).resolve_right (pd_ne_zero a xs ha)

theorem affine_pair_sum (a b s t : Nat) (h : t ≤ s) :
    (a+t)+(b+(s-t)) = (a+b)+s := by omega

#print axioms ws_roots_cons
#print axioms all_weighted_zero
#print axioms pd_zero_of_mem
#print axioms pd_ne_zero
#print axioms ws_zero_on_roots
#print axioms head_weight_zero
#print axioms affine_pair_sum
end BoundedMoments96
