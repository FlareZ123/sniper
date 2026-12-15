import Std

/-! Independent literal counterexample and the exact arithmetic behind
the even/odd cycle transfer-matrix bound. The polynomial coefficient
identity, Nullstellensatz and group embedding remain mathematical prose. -/
namespace SunCircularReview7

def aSet (x : Fin 7) : Prop := x = 0 ∨ x = 1
def bSet (x : Fin 7) : Prop := x = 0 ∨ x = 1 ∨ x = 3 ∨ x = 4
def cSet (x : Fin 7) : Prop := x = 3 ∨ x = 4 ∨ x = 6
def dSet (x : Fin 7) : Prop := x = 0 ∨ x = 1 ∨ x = 3 ∨ x = 4 ∨ x = 6
instance (x : Fin 7) : Decidable (aSet x) := by unfold aSet; infer_instance
instance (x : Fin 7) : Decidable (bSet x) := by unfold bSet; infer_instance
instance (x : Fin 7) : Decidable (cSet x) := by unfold cSet; infer_instance
instance (x : Fin 7) : Decidable (dSet x) := by unfold dSet; infer_instance

def occurs (s : Fin 7) : Prop :=
  ∃ x y z w : Fin 7, aSet x ∧ bSet y ∧ cSet z ∧ dSet w ∧
    x ≠ y ∧ y ≠ z ∧ z ≠ w ∧ w ≠ x ∧ x+y+z+w = s
instance (s : Fin 7) : Decidable (occurs s) := by unfold occurs; infer_instance

def count (P : Fin 7 → Prop) [DecidablePred P] : Nat :=
  ((List.finRange 7).filter fun x => decide (P x)).length

theorem literal_image : ∀ s : Fin 7, occurs s ↔ s ≠ 2 := by decide
theorem literal_failure :
    count aSet = 2 ∧ count bSet = 4 ∧ count cSet = 3 ∧ count dSet = 5 ∧
    count occurs = 6 ∧
    count occurs < min 7 (count aSet + count bSet + count cSet + count dSet - 2*4 + 1) := by
  decide

structure Mat where
  a : Int
  b : Int
  c : Int
  d : Int

def mul (u v : Mat) : Mat :=
  ⟨u.a*v.a+u.b*v.c, u.a*v.b+u.b*v.d,
   u.c*v.a+u.d*v.c, u.c*v.b+u.d*v.d⟩
def det (u : Mat) : Int := u.a*u.d-u.b*u.c
def tr (u : Mat) : Int := u.a+u.d
def M (k : Int) : Mat := ⟨k,-1,k*(k-1),-k⟩
def one : Mat := ⟨1,0,0,1⟩
def word : List Int → Mat
  | [] => one
  | k::ks => mul (M k) (word ks)

theorem det_mul (u v : Mat) : det (mul u v) = det u * det v := by
  unfold det mul
  simp only
  grind

theorem det_M (k : Int) : det (M k) = -k := by
  unfold det M
  grind

theorem det_word (ks : List Int) : det (word ks) = (ks.map fun k => -k).prod := by
  induction ks with
  | nil => simp [word, one, det]
  | cons k ks ih =>
    simp only [word, det_mul, det_M, ih, List.map_cons, List.prod_cons]

def f (a b c d k : Int) : Int := b*k*(k-1)+(a-d)*k-c

theorem trace_formula (a b c d k : Int) :
    tr (mul ⟨a,b,c,d⟩ (M k)) = f a b c d k := by
  unfold tr mul M f
  grind

/-- Two consecutive zero evaluations force nonnegative determinant.
This excludes them for the complement of an even cycle over Q. -/
theorem no_adjacent_zeros (a b c d k : Int) (hk : 1 ≤ k)
    (hd : a*d-b*c < 0) :
    f a b c d k ≠ 0 ∨ f a b c d (k-1) ≠ 0 := by
  by_cases h : f a b c d k = 0
  · right
    intro h'
    unfold f at h h'
    have hdiff : a-d = -2*b*(k-1) := by grind
    have hc : c = -b*k*(k-1) := by grind
    have hid : 4*(a*d-b*c) = (a+d)*(a+d)+4*(k-1)*b*b := by grind
    have sq_nonneg (x : Int) : 0 ≤ x*x := by
      by_cases hx : 0 ≤ x
      · exact Int.mul_nonneg hx hx
      · have hn : 0 ≤ -x := by omega
        have hn2 := Int.mul_nonneg hn hn
        have he : (-x)*(-x)=x*x := by grind
        omega
    have hsq : 0 ≤ (a+d)*(a+d) := sq_nonneg _
    have hb : 0 ≤ b*b := sq_nonneg _
    have hkb := Int.mul_nonneg (show 0 ≤ 4*(k-1) by omega) hb
    have heq : 4*(k-1)*b*b = (4*(k-1))*(b*b) := by grind
    omega
  · exact Or.inl h

/-- Three consecutive zero evaluations force a scalar complement.
The same proof by second finite differences works in every field of
characteristic other than two. -/
theorem three_zeros_scalar (a b c d k : Int)
    (h0 : f a b c d k = 0) (h1 : f a b c d (k-1) = 0)
    (h2 : f a b c d (k-2) = 0) : a = d ∧ b = 0 ∧ c = 0 := by
  unfold f at h0 h1 h2
  have hb : 2*b = 0 := by grind
  have hb0 : b = 0 := by omega
  rw [hb0] at h0 h1
  have ha : a-d = 0 := by grind
  have hc : c = 0 := by grind
  omega

/-- Two distinct predecessor endings are sufficient to avoid any next
color. This is the logical core of the automaton's permanent-full prune. -/
theorem robust_avoid {α β : Type} (R : α → β → Prop)
    (h : ∀ s : β, ∃ x y : α, x ≠ y ∧ R x s ∧ R y s)
    (b : α) (s : β) : ∃ x : α, x ≠ b ∧ R x s := by
  obtain ⟨x,y,hxy,hx,hy⟩ := h s
  classical
  by_cases he : x = b
  · exact ⟨y, by intro h'; exact hxy (he.trans h'.symm), hy⟩
  · exact ⟨x,he,hx⟩

#print axioms literal_image
#print axioms literal_failure
#print axioms det_mul
#print axioms det_M
#print axioms det_word
#print axioms trace_formula
#print axioms no_adjacent_zeros
#print axioms three_zeros_scalar
#print axioms robust_avoid
end SunCircularReview7
