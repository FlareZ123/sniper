import Std

namespace GohCommonDifference37

def cnt {α : Type} (xs : List α) (p : α → Bool) : Nat :=
  match xs with
  | [] => 0
  | x :: tail => (if p x then 1 else 0) + cnt tail p

theorem union_inter {α : Type} (xs : List α) (p q : α → Bool) :
    cnt xs p + cnt xs q = cnt xs (fun x => p x || q x) + cnt xs (fun x => p x && q x) := by
  induction xs with
  | nil => simp [cnt]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [cnt, hp, hq] <;> omega

theorem cnt_mono {α : Type} (xs : List α) (p q : α → Bool)
    (h : ∀ x, p x = true → q x = true) : cnt xs p ≤ cnt xs q := by
  induction xs with
  | nil => simp [cnt]
  | cons x xs ih =>
    cases hp : p x <;> cases hq : q x <;> simp [cnt, hp, hq]
    · exact ih
    · omega
    · exact False.elim (Bool.noConfusion (hq.symm.trans (h x hp)))
    · omega

theorem cnt_pos_exists {α : Type} (xs : List α) (p : α → Bool)
    (h : cnt xs p > 0) : ∃ x, p x = true := by
  induction xs with
  | nil => simp [cnt] at h
  | cons x xs ih =>
    cases hp : p x
    · simp [cnt, hp] at h
      exact ih h
    · exact ⟨x, hp⟩

theorem half_intersect {α : Type} (xs : List α) (X f g : α → Bool)
    (hf : ∀ x, f x = true → X x = true)
    (hg : ∀ x, g x = true → X x = true)
    (h₁ : 2 * cnt xs f > cnt xs X)
    (h₂ : 2 * cnt xs g > cnt xs X) :
    ∃ x, f x = true ∧ g x = true := by
  have hu : ∀ x, (f x || g x) = true → X x = true := by
    intro x h
    cases hfx : f x <;> cases hgx : g x <;> simp [hfx, hgx] at h
    · exact hg x hgx
    · exact hf x hfx
    · exact hf x hfx
  have hm := cnt_mono xs (fun x => f x || g x) X hu
  have hi := union_inter xs f g
  have hp : cnt xs (fun x => f x && g x) > 0 := by omega
  obtain ⟨x, hx⟩ := cnt_pos_exists xs _ hp
  exact ⟨x, Bool.and_eq_true_iff.mp hx⟩

-- A difference support of a nonempty finite set is symmetric.  For a
-- general additive group, `shift x d` means x+d. The one displayed
-- translation identity is exactly the abelian-group identity used below.
theorem half_overlap_add_closed {G : Type} (xs : List G) (X : G → Bool)
    (shift add : G → G → G) (neg : G → G) (D : G → Prop)
    (hrep : ∀ d, D d ↔ ∃ x, X x = true ∧ X (shift x d) = true)
    (hsym : ∀ d, D d → D (neg d))
    (hshift : ∀ x d e, shift (shift x (neg e)) (add d e) = shift x d)
    (hhalf : ∀ d, D d → 2 * cnt xs (fun x => X x && X (shift x d)) > cnt xs X)
    (d e : G) (hd : D d) (he : D e) : D (add d e) := by
  have hsub : ∀ a x, (X x && X (shift x a)) = true → X x = true := by
    intro a x h
    exact (Bool.and_eq_true_iff.mp h).1
  obtain ⟨x, hx, hy⟩ := half_intersect xs X
    (fun x => X x && X (shift x d)) (fun x => X x && X (shift x (neg e)))
    (hsub d) (hsub (neg e)) (hhalf d hd) (hhalf (neg e) (hsym e he))
  apply (hrep (add d e)).2
  refine ⟨shift x (neg e), (Bool.and_eq_true_iff.mp hy).2, ?_⟩
  rw [hshift]
  exact (Bool.and_eq_true_iff.mp hx).2

-- The two rectangle inequalities with positive intersection margins force
-- equality of the actual difference supports.
theorem mutual_support {G : Type} (DP DY : G → Prop) (rP rY : G → Nat)
    (hP : ∀ d, DP d ↔ 0 < rP d) (hY : ∀ d, DY d ↔ 0 < rY d)
    (p t g z : Nat)
    (hr : ∀ d, DY d → 2*p ≤ z+rP d+2*g)
    (hc : ∀ d, DP d → 2*t ≤ z+rY d)
    (hp : z+2*g < 2*p) (ht : z < 2*t) : ∀ d, DP d ↔ DY d := by
  intro d
  constructor
  · intro hd
    have h := hc d hd
    apply (hY d).2
    omega
  · intro hd
    have h := hr d hd
    apply (hP d).2
    omega

-- Cardinality bound from one translate contained in two ambient sets.
-- Applied with U+l subset S and S+(l-l'), this gives the new start
-- near-period inequality without any group-specific counting assumption.
theorem common_translate_lower {G : Type} (xs : List G) (U S S' : G → Bool)
    (h₁ : ∀ x, U x = true → S x = true)
    (h₂ : ∀ x, U x = true → S' x = true) :
    cnt xs U ≤ cnt xs (fun x => S x && S' x) := by
  apply cnt_mono
  intro x hx
  exact Bool.and_eq_true_iff.mpr ⟨h₁ x hx, h₂ x hx⟩

-- If the sumset uses only a slack K beyond a large common translate, the
-- complement has precisely the same translation boundary (finite universe).
theorem equal_complement_boundary (q s u rS rU : Nat)
    (h₁ : s+u=q) (h₂ : rU+2*s=q+rS) : s-rS=u-rU := by omega

theorem rectangle_half_scalar (p y t g z RP RY : Nat)
    (hr : 2*p ≤ z+RP+2*g) (hc : 2*t ≤ z+RY)
    (hp : 3*p > 2*z+4*g ∨ 4*t > 2*z+y) :
    2*RP > p ∨ 2*RY > y := by omega

end GohCommonDifference37

#print axioms GohCommonDifference37.union_inter
#print axioms GohCommonDifference37.cnt_mono
#print axioms GohCommonDifference37.cnt_pos_exists
#print axioms GohCommonDifference37.half_intersect
#print axioms GohCommonDifference37.half_overlap_add_closed
#print axioms GohCommonDifference37.mutual_support
#print axioms GohCommonDifference37.common_translate_lower
#print axioms GohCommonDifference37.equal_complement_boundary
#print axioms GohCommonDifference37.rectangle_half_scalar
