import Std

/-!
# Finite convex-combination contact transfer

This standalone module proves the algebraic part of the all-placement bridge.
A placement is represented by an arbitrary finite vector.  Its finite convex
combination uses actual recursively defined sums.  Affine inequalities are
computed from their coefficients, and active-inequality inheritance is derived
from positive weights, not assumed.  Two selected coordinates record a linear
(noncollapsed) part; the theorem selects a noncollapsed constituent retaining
every original active inequality and hence every original contact label.

External mathematical obligations: existence of a suitable polytope vertex
decomposition, the geometric identification of these affine inequalities with
polygon containment, the two selected coordinates with the complex similarity
multiplier, and any Smilansky or circle-incidence bound.  This file is not a
formal proof of those geometric statements or of the complete polygon theorem.
-/

namespace ContactTransfer34

open Lean.Grind

set_option maxRecDepth 4096

def finiteSum {K : Type} [Field K] : (n : Nat) → (Fin n → K) → K
  | 0, _ => 0
  | n+1, f => f 0 + finiteSum n (fun i => f i.succ)

def weightedSum {K : Type} [Field K] (n : Nat) (w x : Fin n → K) : K :=
  finiteSum n (fun i => w i * x i)

def mixture {K : Type} [Field K] (n d : Nat) (w : Fin n → K)
    (v : Fin n → Fin d → K) : Fin d → K :=
  fun a => weightedSum n w (fun i => v i a)

def affineEval {K : Type} [Field K] (d : Nat) (a : Fin d → K)
    (c : K) (x : Fin d → K) : K := c + finiteSum d (fun j => a j*x j)

theorem finiteSum_zero {K : Type} [Field K] (n : Nat) :
    finiteSum n (fun _ => (0 : K)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [finiteSum, ih, AddCommMonoid.zero_add]

theorem finiteSum_add {K : Type} [Field K] (n : Nat) (a b : Fin n → K) :
    finiteSum n (fun i => a i + b i) = finiteSum n a + finiteSum n b := by
  induction n with
  | zero => simp [finiteSum, AddCommMonoid.zero_add]
  | succ n ih => simp only [finiteSum, ih]; grind

theorem finiteSum_sub {K : Type} [Field K] (n : Nat) (a b : Fin n → K) :
    finiteSum n (fun i => a i - b i) = finiteSum n a - finiteSum n b := by
  induction n with
  | zero => simp [finiteSum, AddCommGroup.sub_self]
  | succ n ih => simp only [finiteSum, ih]; grind

theorem finiteSum_mul_right {K : Type} [Field K] (n : Nat)
    (a : Fin n → K) (c : K) :
    finiteSum n (fun i => a i*c) = finiteSum n a*c := by
  induction n with
  | zero => simp [finiteSum, Semiring.zero_mul]
  | succ n ih => simp only [finiteSum, ih]; grind

theorem finiteSum_mul_left {K : Type} [Field K] (n : Nat)
    (a : Fin n → K) (c : K) :
    finiteSum n (fun i => c*a i) = c*finiteSum n a := by
  induction n with
  | zero => simp [finiteSum, Semiring.mul_zero]
  | succ n ih => simp only [finiteSum, ih]; grind

theorem finiteSum_exchange {K : Type} [Field K] (n d : Nat)
    (f : Fin n → Fin d → K) :
    finiteSum n (fun i => finiteSum d (f i)) =
      finiteSum d (fun j => finiteSum n (fun i => f i j)) := by
  induction n with
  | zero => simp only [finiteSum, finiteSum_zero]
  | succ n ih =>
      simp only [finiteSum, finiteSum_add, ih]

/-- The actual affine evaluation of the actual coordinate mixture commutes
with normalized weighted summation.  No affine-commutation axiom is supplied. -/
theorem affineEval_mixture {K : Type} [Field K] (n d : Nat)
    (w : Fin n → K) (v : Fin n → Fin d → K)
    (a : Fin d → K) (c : K) (hw : finiteSum n w = 1) :
    affineEval d a c (mixture n d w v) =
      weightedSum n w (fun i => affineEval d a c (v i)) := by
  unfold affineEval mixture weightedSum
  have hdist :
      (fun i => w i * (c + finiteSum d (fun j => a j * v i j))) =
      (fun i => w i*c + finiteSum d (fun j => w i*(a j*v i j))) := by
    funext i
    rw [finiteSum_mul_left]
    grind
  rw [hdist, finiteSum_add, finiteSum_mul_right, hw]
  have heq :
      (fun j => a j * finiteSum n (fun i => w i * v i j)) =
      (fun j => finiteSum n (fun i => w i*(a j*v i j))) := by
    funext j
    rw [← finiteSum_mul_left]
    congr 1
    funext i
    grind
  rw [heq, finiteSum_exchange]
  grind

/-- If all constituent values of one coordinate vanish, its mixture vanishes. -/
theorem mixture_coordinate_zero {K : Type} [Field K] (n d : Nat)
    (w : Fin n → K) (v : Fin n → Fin d → K) (a : Fin d)
    (h : ∀ i, v i a = 0) : mixture n d w v a = 0 := by
  unfold mixture weightedSum
  have heq : (fun i => w i * v i a) = (fun _ => (0 : K)) := by
    funext i
    rw [h i, Semiring.mul_zero]
  rw [heq, finiteSum_zero]

/-- A nonzero mixture coordinate must be nonzero in some constituent. -/
theorem nonzero_coordinate_constituent {K : Type} [Field K] (n d : Nat)
    (w : Fin n → K) (v : Fin n → Fin d → K) (a : Fin d)
    (h : mixture n d w v a ≠ 0) : ∃ i, v i a ≠ 0 := by
  classical
  by_cases hn : ∃ i, v i a ≠ 0
  · exact hn
  · have hz : ∀ i, v i a = 0 := by grind
    exact False.elim (h (mixture_coordinate_zero n d w v a hz))

def Noncollapsed {K : Type} [Field K] {d : Nat}
    (r s : Fin d) (x : Fin d → K) : Prop := x r ≠ 0 ∨ x s ≠ 0

/-- This needs no sign or normalization assumption: it is pure finite linearity. -/
theorem noncollapsed_constituent {K : Type} [Field K] (n d : Nat)
    (w : Fin n → K) (v : Fin n → Fin d → K) (r s : Fin d)
    (h : Noncollapsed r s (mixture n d w v)) :
    ∃ i, Noncollapsed r s (v i) := by
  rcases h with hr | hs
  · obtain ⟨i,hi⟩ := nonzero_coordinate_constituent n d w v r hr
    exact ⟨i,Or.inl hi⟩
  · obtain ⟨i,hi⟩ := nonzero_coordinate_constituent n d w v s hs
    exact ⟨i,Or.inr hi⟩

section Ordered

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

theorem finiteSum_nonneg (n : Nat) (a : Fin n → K)
    (h : ∀ i, 0 ≤ a i) : 0 ≤ finiteSum n a := by
  induction n with
  | zero => exact Std.le_refl _
  | succ n ih =>
      have ht := ih (fun i => a i.succ) (fun i => h i.succ)
      have h0 := h 0
      change 0 ≤ a 0 + finiteSum n _
      grind

/-- Every term of an actual finite zero sum of nonnegative terms is zero. -/
theorem summand_zero_of_sum_zero (n : Nat) (a : Fin n → K)
    (h : ∀ i, 0 ≤ a i) (hs : finiteSum n a = 0) : ∀ i, a i = 0 := by
  induction n with
  | zero => intro i; exact Fin.elim0 i
  | succ n ih =>
      have ht := finiteSum_nonneg n (fun i => a i.succ) (fun i => h i.succ)
      have h0 := h 0
      have hs' : a 0 + finiteSum n (fun i => a i.succ) = 0 := hs
      have hz0 : a 0 = 0 := by grind
      have hzt : finiteSum n (fun i => a i.succ) = 0 := by grind
      have hz := ih (fun i => a i.succ) (fun i => h i.succ) hzt
      intro i
      exact Fin.cases hz0 hz i

/-- Arbitrary-length positive weighted averages cannot attain an upper bound
unless every constituent attains it.  The normalization and actual weighted
sum appear explicitly in the proposition. -/
theorem active_bound_inheritance (n : Nat) (w x : Fin n → K) (b : K)
    (hwpos : ∀ i, 0 < w i) (hwnorm : finiteSum n w = 1)
    (hx : ∀ i, x i ≤ b) (hactive : weightedSum n w x = b) :
    ∀ i, x i = b := by
  have hnonneg (i) : 0 ≤ w i * (b-x i) := by
    have hi := hx i
    exact OrderedRing.mul_nonneg (Std.le_of_lt (hwpos i)) (by grind)
  have hdeficit : finiteSum n (fun i => w i*(b-x i)) = 0 := by
    have heq : (fun i => w i*(b-x i)) = (fun i => w i*b-w i*x i) := by
      funext i
      grind
    rw [heq, finiteSum_sub, finiteSum_mul_right, hwnorm]
    change 1*b-weightedSum n w x = 0
    rw [hactive]
    grind
  have hz := summand_zero_of_sum_zero n (fun i => w i*(b-x i)) hnonneg hdeficit
  intro i
  have hwi := hwpos i
  have hi := hz i
  grind

/-- Unit-bound specialization matching normalized supporting inequalities. -/
theorem active_unit_inheritance (n : Nat) (w x : Fin n → K)
    (hwpos : ∀ i, 0 < w i) (hwnorm : finiteSum n w = 1)
    (hx : ∀ i, x i ≤ 1) (hactive : weightedSum n w x = 1) :
    ∀ i, x i = 1 :=
  active_bound_inheritance n w x 1 hwpos hwnorm hx hactive

/-- Active affine inequalities are inherited by every positive constituent.
The affine evaluation and mixture are computed inside this theorem. -/
theorem active_affine_inheritance (n d : Nat) (w : Fin n → K)
    (v : Fin n → Fin d → K) (a : Fin d → K) (c b : K)
    (hwpos : ∀ i, 0 < w i) (hwnorm : finiteSum n w = 1)
    (hfeasible : ∀ i, affineEval d a c (v i) ≤ b)
    (hactive : affineEval d a c (mixture n d w v) = b) :
    ∀ i, affineEval d a c (v i) = b := by
  rw [affineEval_mixture n d w v a c hwnorm] at hactive
  exact active_bound_inheritance n w (fun i => affineEval d a c (v i)) b
    hwpos hwnorm hfeasible hactive

/-- A noncollapsed mixture has a noncollapsed constituent retaining all active
members of an arbitrary finite family of affine inequalities. -/
theorem noncollapsed_active_constituent (n d m : Nat) (w : Fin n → K)
    (v : Fin n → Fin d → K) (a : Fin m → Fin d → K) (c b : Fin m → K)
    (r s : Fin d) (hwpos : ∀ i, 0 < w i) (hwnorm : finiteSum n w = 1)
    (hfeasible : ∀ i k, affineEval d (a k) (c k) (v i) ≤ b k)
    (hshape : Noncollapsed r s (mixture n d w v)) :
    ∃ i, Noncollapsed r s (v i) ∧ ∀ k,
      affineEval d (a k) (c k) (mixture n d w v) = b k →
        affineEval d (a k) (c k) (v i) = b k := by
  obtain ⟨i,hi⟩ := noncollapsed_constituent n d w v r s hshape
  refine ⟨i,hi,?_⟩
  intro k hk
  exact active_affine_inheritance n d w v (a k) (c k) (b k)
    hwpos hwnorm (fun j => hfeasible j k) hk i

end Ordered

/-- Count a finite predicate once per label; multiple witnesses do not
increase its count.  This matches counting vertices that touch any facet. -/
noncomputable def finiteCount : (n : Nat) → (Fin n → Prop) → Nat
  | 0, _ => 0
  | n+1, P => @ite Nat (P 0) (Classical.propDecidable _) 1 0 +
      finiteCount n (fun i => P i.succ)

theorem finiteCount_mono (n : Nat) (P Q : Fin n → Prop)
    (h : ∀ i, P i → Q i) : finiteCount n P ≤ finiteCount n Q := by
  classical
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
      have ht := ih (fun i => P i.succ) (fun i => Q i.succ) (fun i => h i.succ)
      have h0 := h 0
      by_cases hp : P 0
      · have hq := h0 hp
        simp only [finiteCount, hp, hq, ite_true]
        omega
      · by_cases hq : Q 0
        · simp only [finiteCount, hp, hq, ite_true, ite_false]
          omega
        · simp only [finiteCount, hp, hq, ite_false]
          omega

def HasContact {K : Type} [Field K] (d labels facets : Nat)
    (a : Fin labels → Fin facets → Fin d → K)
    (c b : Fin labels → Fin facets → K)
    (x : Fin d → K) (p : Fin labels) : Prop :=
  ∃ q, affineEval d (a p q) (c p q) x = b p q

noncomputable def contactCount {K : Type} [Field K] (d labels facets : Nat)
    (a : Fin labels → Fin facets → Fin d → K)
    (c b : Fin labels → Fin facets → K) (x : Fin d → K) : Nat :=
  finiteCount labels (HasContact d labels facets a c b x)

section ContactCounts

variable {K : Type} [Field K] [LE K] [LT K]
  [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K]

/-- A noncollapsed mixture has a noncollapsed constituent retaining every
contact label.  Labels may have several active facets and are counted once. -/
theorem noncollapsed_contact_constituent (n d labels facets : Nat)
    (w : Fin n → K) (v : Fin n → Fin d → K)
    (a : Fin labels → Fin facets → Fin d → K)
    (c b : Fin labels → Fin facets → K) (r s : Fin d)
    (hwpos : ∀ i, 0 < w i) (hwnorm : finiteSum n w = 1)
    (hfeasible : ∀ i p q, affineEval d (a p q) (c p q) (v i) ≤ b p q)
    (hshape : Noncollapsed r s (mixture n d w v)) :
    ∃ i, Noncollapsed r s (v i) ∧
      (∀ p, HasContact d labels facets a c b (mixture n d w v) p →
        HasContact d labels facets a c b (v i) p) ∧
      contactCount d labels facets a c b (mixture n d w v) ≤
        contactCount d labels facets a c b (v i) := by
  obtain ⟨i,hi⟩ := noncollapsed_constituent n d w v r s hshape
  have hinc (p) (hp : HasContact d labels facets a c b (mixture n d w v) p) :
      HasContact d labels facets a c b (v i) p := by
    obtain ⟨q,hq⟩ := hp
    refine ⟨q,?_⟩
    exact active_affine_inheritance n d w v (a p q) (c p q) (b p q)
      hwpos hwnorm (fun j => hfeasible j p q) hq i
  exact ⟨i,hi,hinc,finiteCount_mono labels _ _ hinc⟩

/-- Transfer a bound proved only for the noncollapsed constituents to the
original noncollapsed placement.  No all-placement bound or contact inclusion
is assumed; both follow from the finite weighted-sum lemmas above. -/
theorem all_placement_contact_bound (n d labels facets M : Nat)
    (w : Fin n → K) (v : Fin n → Fin d → K)
    (a : Fin labels → Fin facets → Fin d → K)
    (c b : Fin labels → Fin facets → K) (r s : Fin d)
    (hwpos : ∀ i, 0 < w i) (hwnorm : finiteSum n w = 1)
    (hfeasible : ∀ i p q, affineEval d (a p q) (c p q) (v i) ≤ b p q)
    (hshape : Noncollapsed r s (mixture n d w v))
    (hbound : ∀ i, Noncollapsed r s (v i) →
      contactCount d labels facets a c b (v i) ≤ M) :
    contactCount d labels facets a c b (mixture n d w v) ≤ M := by
  obtain ⟨i,hi,_,hcount⟩ := noncollapsed_contact_constituent n d labels facets
    w v a c b r s hwpos hwnorm hfeasible hshape
  exact Nat.le_trans hcount (hbound i hi)

end ContactCounts

end ContactTransfer34

#print axioms ContactTransfer34.affineEval_mixture
#print axioms ContactTransfer34.nonzero_coordinate_constituent
#print axioms ContactTransfer34.noncollapsed_constituent
#print axioms ContactTransfer34.summand_zero_of_sum_zero
#print axioms ContactTransfer34.active_bound_inheritance
#print axioms ContactTransfer34.active_unit_inheritance
#print axioms ContactTransfer34.active_affine_inheritance
#print axioms ContactTransfer34.noncollapsed_active_constituent

#print axioms ContactTransfer34.finiteCount_mono
#print axioms ContactTransfer34.noncollapsed_contact_constituent
#print axioms ContactTransfer34.all_placement_contact_bound
#check ContactTransfer34.all_placement_contact_bound
