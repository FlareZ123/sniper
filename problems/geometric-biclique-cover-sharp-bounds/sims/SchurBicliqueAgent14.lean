import Std
namespace S

def summ {α : Type} (l : List α) (f : α → Rat) : Rat := (l.map f).sum

theorem sum_add {α : Type} (l : List α) (f g : α → Rat) :
    summ l (fun x => f x + g x) = summ l f + summ l g := by
  induction l with
  | nil => simp [summ] <;> grind
  | cons a l ih => simp only [summ, List.map_cons, List.sum_cons] at *; grind

theorem sum_mul {α : Type} (l : List α) (f : α → Rat) (c : Rat) :
    summ l (fun x => c * f x) = c * summ l f := by
  induction l with
  | nil => simp [summ] <;> grind
  | cons a l ih => simp only [summ, List.map_cons, List.sum_cons] at *; grind

theorem sum_le {α : Type} (l : List α) (f g : α → Rat)
    (h : ∀ x ∈ l, f x ≤ g x) : summ l f ≤ summ l g := by
  induction l with
  | nil => simp [summ] <;> grind
  | cons a l ih =>
    have h1 := h a (by simp)
    have h2 := ih (fun x hx => h x (by simp [hx]))
    simp only [summ,List.map_cons,List.sum_cons] at *
    grind

theorem sum_const {α : Type} (l : List α) (c : Rat) :
    summ l (fun _ => c) = (l.length : Rat)*c := by
  induction l with
  | nil => simp [summ] <;> grind
  | cons a l ih =>
    simp only [summ,List.map_cons,List.sum_cons,List.length_cons] at *
    grind

theorem sum_swap {α β : Type} (l : List α) (r : List β) (f : α → β → Rat) :
    summ l (fun x => summ r (f x)) = summ r (fun y => summ l (fun x => f x y)) := by
  induction l with
  | nil =>
    change 0 = summ r (fun _ => 0)
    rw [sum_const]
    grind
  | cons a l ih =>
    change summ r (f a) + summ l (fun x => summ r (f x)) = summ r (fun y => f a y + summ l (fun x => f x y))
    rw [sum_add, ih]

theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hh := Rat.mul_nonneg hn hn
    grind

theorem amgm (x y : Rat) : 2*x*y ≤ x*x+y*y := by
  have h := square_nonneg (x-y)
  grind

theorem pointwise_charge (w p q : Rat) (hw : 0 ≤ w) (hp : 0 < p) (hq : 0 < q) :
    2*w ≤ w*q/p + w*p/q := by
  have h1 := Rat.mul_lt_mul_of_pos_left hq hp
  have h2 : 0 < p*q := by simpa using h1
  have hp0 : p ≠ 0 := by grind
  have hq0 : q ≠ 0 := by grind
  have ha := Rat.mul_le_mul_of_nonneg_left (amgm p q) hw
  have hcp : (w*q/p)*p = w*q := Rat.div_mul_cancel hp0
  have hcq : (w*p/q)*q = w*p := Rat.div_mul_cancel hq0
  apply Rat.le_of_mul_le_mul_right (c := p*q) _ h2
  grind

theorem div_row (s c p : Rat) (hp : 0 < p) (h : s ≤ c*p) : s/p ≤ c := by
  have hp0 : p ≠ 0 := by grind
  apply Rat.le_of_mul_le_mul_right (c := p) _ hp
  simpa [Rat.div_mul_cancel hp0] using h

theorem sum_div {α : Type} (l : List α) (f : α → Rat) (p : Rat) :
    summ l (fun x => f x / p) = summ l f / p := by
  induction l with
  | nil => simp [summ] <;> grind
  | cons a l ih =>
    simp only [summ,List.map_cons,List.sum_cons] at *
    rw [ih]
    grind

-- Both row bounds are unnormalized. Finite lists are enough for every biclique.
theorem schur_cost {α β : Type} (l : List α) (r : List β)
    (w : α → β → Rat) (p : α → Rat) (q : β → Rat) (C : Rat)
    (hp : ∀ x ∈ l, 0 < p x) (hq : ∀ y ∈ r, 0 < q y)
    (hw : ∀ x ∈ l, ∀ y ∈ r, 0 ≤ w x y)
    (hrow : ∀ x ∈ l, summ r (fun y => w x y*q y) ≤ C*p x)
    (hcol : ∀ y ∈ r, summ l (fun x => w x y*p x) ≤ C*q y) :
    2 * summ l (fun x => summ r (w x)) ≤ C * ((l.length : Rat)+(r.length : Rat)) := by
  let f := fun x y => w x y*q y/p x
  let g := fun x y => w x y*p x/q y
  have hr : ∀ x ∈ l, summ r (f x) ≤ C := by
    intro x hx
    dsimp [f]
    rw [sum_div]
    exact div_row _ _ _ (hp x hx) (hrow x hx)
  have hc : ∀ y ∈ r, summ l (fun x => g x y) ≤ C := by
    intro y hy
    dsimp [g]
    rw [sum_div]
    exact div_row _ _ _ (hq y hy) (hcol y hy)
  have hpt : ∀ x ∈ l, summ r (fun y => 2*w x y) ≤ summ r (fun y => f x y + g x y) := by
    intro x hx
    apply sum_le
    intro y hy
    exact pointwise_charge _ _ _ (hw x hx y hy) (hp x hx) (hq y hy)
  have hsum := sum_le l _ _ hpt
  have hR := sum_le l _ (fun _ => C) hr
  have hC := sum_le r _ (fun _ => C) hc
  rw [sum_const] at hR hC
  have hA : summ l (fun x => summ r (fun y => 2*w x y)) = 2*summ l (fun x => summ r (w x)) := by
    have h : (fun x => summ r (fun y => 2*w x y)) = (fun x => 2*summ r (w x)) := by
      funext x
      exact sum_mul r (w x) 2
    rw [h,sum_mul]
  have hB : summ l (fun x => summ r (fun y => f x y + g x y)) = summ l (fun x => summ r (f x)) + summ r (fun y => summ l (fun x => g x y)) := by
    have h : (fun x => summ r (fun y => f x y + g x y)) = (fun x => summ r (f x) + summ r (g x)) := by
      funext x
      exact sum_add r (f x) (g x)
    rw [h,sum_add,sum_swap l r g]
  rw [hA,hB] at hsum
  grind

#print axioms schur_cost
end S
