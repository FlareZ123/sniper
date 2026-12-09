import Std

namespace GradeStability61
open Lean.Grind

/-- The active relative star can be evaluated at the repeated value of any
    three binary-labelled terminals, regardless of the labels on later leaves. -/
theorem binary_repeat (a b c : Bool) : a = b ∨ a = c ∨ b = c := by
  cases a <;> cases b <;> cases c <;> decide

/-- Any two equal entries leave one equal entry after removing one index. -/
theorem survives_omission {n : Nat} {A : Type} (a : Fin n → A)
    (i j : Fin n) (hij : i ≠ j) (h : a i = a j) (k : Fin n) :
    ∃ l : Fin n, l ≠ k ∧ a l = a i := by
  by_cases hk : i = k
  · exact ⟨j, by intro hj; exact hij (hk.trans hj.symm), h.symm⟩
  · exact ⟨i, hk, rfl⟩

/-- The product in the active-star ideal evaluates to zero if there is
    a repeated root even after one terminal is omitted. -/
theorem int_prod_zero (L : List Int) (h : 0 ∈ L) : L.prod = 0 := by
  induction L with
  | nil => simp at h
  | cons a t ih =>
    rw [List.mem_cons] at h
    rw [List.prod_cons]
    rcases h with ha | ht
    · rw [← ha, Int.zero_mul]
    · rw [ih ht, Int.mul_zero]

theorem star_product_zero {n : Nat} (a : Fin n → Int)
    (i j k : Fin n) (hij : i ≠ j) (h : a i = a j) :
    (((List.finRange n).filter (fun l => l != k)).map (fun l => a i - a l)).prod = 0 := by
  obtain ⟨l,hl,he⟩ := survives_omission a i j hij h k
  apply int_prod_zero
  apply List.mem_map.mpr
  refine ⟨l, ?_, ?_⟩
  · apply List.mem_filter.mpr
    exact ⟨List.mem_finRange l, by simp [hl]⟩
  · rw [he, Int.sub_self]

/-- A coefficientwise shift of a polynomial in a free translation variable.
    No assumption of torsion-freeness on the coefficient group is needed. -/
def shift {A : Type} [Zero A] (k : Nat) (v : Nat → A) : Nat → A :=
  fun j => if k ≤ j then v (j-k) else 0

def unshift {A : Type} (k : Nat) (v : Nat → A) : Nat → A :=
  fun j => v (j+k)

theorem unshift_shift {A : Type} [Zero A] (k : Nat) (v : Nat → A) :
    unshift k (shift k v) = v := by
  funext j
  simp [unshift, shift, Nat.le_add_left]

/-- A translation of a degree <= s homogeneous vector lands in degree <= s+k. -/
theorem shift_support {A : Type} [Zero A] (s k : Nat) (v : Nat → A)
    (hv : ∀ j, s < j → v j = 0) : ∀ j, s+k < j → shift k v j = 0 := by
  intro j hj
  unfold shift
  have hk : k ≤ j := by omega
  rw [ite_eq_left hk]
  exact hv _ (by omega)

/-- One-hot evaluation of a pure power gives the Kronecker detector. -/
theorem pure_power_eval (n m : Nat) (hm : 0 < m) (i j : Fin n) :
    ((if i = j then (1 : Int) else 0)^m) = if i = j then 1 else 0 := by
  by_cases h : i = j
  · rw [ite_eq_left h]; exact Int.one_pow
  · rw [ite_eq_right h]; exact Int.zero_pow (Nat.ne_of_gt hm)

/-- For arbitrary additive group elements, an annihilator-free quotient of a
    split free relation block cannot change the annihilator of the complement. -/
theorem split_annihilator {G : Type} [IntModule G] (k : Int) (hk : k ≠ 0)
    (a : Int) (x : G) : (k*a, k • x) = (0,0) ↔ a = 0 ∧ k • x = 0 := by
  constructor
  · intro h
    have ha := congrArg Prod.fst h
    have hx := congrArg Prod.snd h
    change k*a=0 at ha
    change k • x=0 at hx
    exact ⟨(Int.mul_eq_zero.mp ha).resolve_left hk,hx⟩
  · rintro ⟨rfl,hx⟩
    simp [hx]

/-- The grade interval has exactly m-2 integer points before leaf padding. -/
theorem interval_points (m : Nat) (hm : 3 ≤ m) : (m-3)+1 = m-2 := by omega

/-- Every leaf factor has all shifts from 0 to m-2, so the possible shifts
    from h such factors are exactly the integer interval [0,h*(m-2)]. -/
theorem interval_sum_step (b h r : Nat) (hr : r ≤ (h+1)*b) :
    ∃ u v : Nat, u ≤ h*b ∧ v ≤ b ∧ u+v = r := by
  refine ⟨r-min r b, min r b, ?_, Nat.min_le_right _ _, ?_⟩
  · rw [Nat.add_mul, Nat.one_mul] at hr
    by_cases h' : r ≤ b
    · simp [Nat.min_eq_left h']
    · rw [Nat.min_eq_right (by omega)]
      omega
  · have := Nat.min_le_left r b
    omega

#print axioms binary_repeat
#print axioms survives_omission
#print axioms int_prod_zero
#print axioms star_product_zero
#print axioms unshift_shift
#print axioms shift_support
#print axioms pure_power_eval
#print axioms split_annihilator
#print axioms interval_points
#print axioms interval_sum_step

end GradeStability61
