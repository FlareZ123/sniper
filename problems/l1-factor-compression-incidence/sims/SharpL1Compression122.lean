import Lean
open Lean.Grind
namespace SharpL1Compression122
attribute [local instance] Semiring.natCast
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

variable {R : Type} [CommRing R] [LE R] [LT R] [Std.IsLinearOrder R]
  [Std.LawfulOrderLT R] [OrderedRing R] [DecidableLE R]

/-- The probability threshold L(p) is a supporting tangent to the pivot
requirement. Its sum over r coordinates is exactly one when r*t=1. -/
def threshold (t p : R) : R := (1-4*t)*p+4*t*t

def loss (t : R) : R := 2*(1-t)*(1-t)

def slack (t p : R) : R := loss t-(1-p)*(1-2*p)

/-- A division-free exact factorization of the pivot inequality. -/
theorem tangent_identity (t p : R) :
    threshold t p * slack t p - p*(1-p) =
      2*(p-t)*(p-t)*((4*t-1)*p+4*t*t-8*t+2) := by
  simp [threshold,slack,loss]
  grind

/-- The factor on the right is bounded below by (1-2*t)^2 for p<=1. -/
theorem tangent_factor_nonneg (t p : R) (ht : 4*t ≤ 1) (hp : p ≤ 1) :
    0 ≤ (4*t-1)*p+4*t*t-8*t+2 := by
  have h := OrderedRing.mul_nonneg (show 0 ≤ 1-4*t by grind) (show 0 ≤ 1-p by grind)
  have hs := OrderedRing.sq_nonneg (a := 1-2*t)
  grind

/-- The denominator of the scalar pivot constraint is positive at all r>=4. -/
theorem slack_pos (t p : R) (ht0 : 0 < t) (ht : 4*t ≤ 1)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1) : 0 < slack t p := by
  have ht2 := OrderedRing.mul_pos ht0 ht0
  have h := OrderedRing.mul_nonneg hp0 (show 0 ≤ 1-p by grind)
  simp [slack,loss]
  grind

theorem threshold_pos (t p : R) (ht0 : 0 < t) (ht : 4*t ≤ 1)
    (hp0 : 0 ≤ p) : 0 < threshold t p := by
  have ht2 := OrderedRing.mul_pos ht0 ht0
  have h := OrderedRing.mul_nonneg (show 0 ≤ 1-4*t by grind) hp0
  simp [threshold]
  grind

/-- For any normalized pivot p,q with q>=threshold(t,p), the elimination
product bound q*(1-p)*(1-2*p)+p*(1-p) is at most q*loss(t).
The theorem is polynomial and holds over arbitrary ordered commutative rings. -/
theorem pivot_bound (t p q : R) (ht0 : 0 < t) (ht : 4*t ≤ 1)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hq : threshold t p ≤ q) :
    q*(1-p)*(1-2*p)+p*(1-p) ≤ q*loss t := by
  have hsp := slack_pos t p ht0 ht hp0 hp1
  have hf := tangent_factor_nonneg t p ht hp1
  have hs := OrderedRing.sq_nonneg (a := p-t)
  have hs' : 0 ≤ (p-t)*(p-t) := by grind
  have hn := OrderedRing.mul_nonneg hs' hf
  have hid := tangent_identity t p
  have hm := OrderedRing.mul_le_mul_of_nonneg_right hq (show 0 ≤ slack t p by grind)
  unfold slack at *
  grind

/-- A strict version for a nonuniform column-row weight p. -/
theorem pivot_bound_strict (t p q : R) (ht0 : 0 < t) (ht : 4*t ≤ 1)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hq : threshold t p ≤ q) (hne : p ≠ t) :
    q*(1-p)*(1-2*p)+p*(1-p) < q*loss t := by
  have hsp := slack_pos t p ht0 ht hp0 hp1
  have hh := OrderedRing.mul_nonneg (show 0 ≤ 1-4*t by grind) (show 0 ≤ 1-p by grind)
  have hh1 : 0 < 1-2*t := by grind
  have hh2 := OrderedRing.mul_pos hh1 hh1
  have hf : 0 < (4*t-1)*p+4*t*t-8*t+2 := by grind
  have hs : 0 < (p-t)*(p-t) := by
    by_cases h : p > t
    · exact OrderedRing.mul_pos (by grind) (by grind)
    · have hp : 0 < t-p := by grind
      have hpp := OrderedRing.mul_pos hp hp
      grind
  have hn := OrderedRing.mul_pos hs hf
  have hid := tangent_identity t p
  have hm := OrderedRing.mul_le_mul_of_nonneg_right hq (show 0 ≤ slack t p by grind)
  unfold slack at *
  grind

/-- Strict improvement also follows when q strictly exceeds the threshold. -/
theorem pivot_bound_strict_q (t p q : R) (ht0 : 0 < t) (ht : 4*t ≤ 1)
    (hp0 : 0 ≤ p) (hp1 : p ≤ 1) (hq : threshold t p < q) :
    q*(1-p)*(1-2*p)+p*(1-p) < q*loss t := by
  have hsp := slack_pos t p ht0 ht hp0 hp1
  have hf := tangent_factor_nonneg t p ht hp1
  have hs : 0 ≤ (p-t)*(p-t) := by have h := OrderedRing.sq_nonneg (a := p-t); grind
  have hn := OrderedRing.mul_nonneg hs hf
  have hid := tangent_identity t p
  have hm := OrderedRing.mul_lt_mul_of_pos_right hq hsp
  unfold slack at *
  grind

/-- For r=2 or 3 the maximal-coefficient pivot gives no loss. The normalized
single variable bound is (1+(r-2)p)(1-p)<=1 for 0<=p<=1. -/
theorem width_two (p : R) (hp : 0 ≤ p) : (1+(0:R)*p)*(1-p) ≤ 1 := by grind

theorem width_three (p : R) : (1+p)*(1-p) ≤ 1 := by
  have h := OrderedRing.sq_nonneg (a := p)
  grind

/-- Balanced incidence factors attain loss 2(1-1/r)^2, and r>=4 has loss>1. -/
theorem loss_strict (t : R) (ht0 : 0 < t) (ht : 4*t ≤ 1) : 1 < loss t := by
  have h := OrderedRing.mul_pos ht0 ht0
  simp [loss]
  grind

/-- Literal fixed-size r=4 loss is 9/8. -/
theorem quarter_loss (t : R) (ht : 4*t=1) : 8*loss t=9 := by
  have h := congrArg (fun x : R => x*x) ht
  simp [loss]
  grind

/-- The sum of the tangent thresholds over arbitrary finite lists. -/
theorem sum_threshold (t : R) (ps : List (R × R)) :
    (ps.map (fun x => threshold t x.1)).sum =
      (1-4*t)*(ps.map Prod.fst).sum+4*t*t*(Nat.cast ps.length : R) := by
  induction ps with
  | nil => simp [threshold,Semiring.natCast_zero]; grind
  | cons x xs ih =>
    simp only [List.map_cons,List.sum_cons,List.length_cons,Semiring.natCast_succ]
    rw [ih]
    unfold threshold
    grind

/-- If every pointwise inequality is strict on a nonempty finite list, the
sums are strictly ordered. This uses all lengths, not a finite test. -/
theorem sum_strict_of_all {A : Type} (f g : A → R) (xs : List A)
    (hne : xs ≠ []) (h : ∀ x ∈ xs, f x < g x) :
    (xs.map f).sum < (xs.map g).sum := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    have hx := h x (by simp)
    by_cases hz : xs = []
    · subst xs; simp only [List.map_cons,List.map_nil,List.sum_cons,List.sum_nil]; grind
    · have htail : ∀ y ∈ xs, f y < g y := by
        intro y hy
        exact h y (by simp [hy])
      have hi := ih hz htail
      simp only [List.map_cons,List.sum_cons]
      grind

/-- Every pair of normalized weight lists of length r has a legal pivot;
no assumption of uniform or maximal relation coefficients is needed. -/
theorem exists_threshold_pivot (t : R) (ps : List (R × R))
    (_ht0 : 0 < t) (hn : (Nat.cast ps.length : R)*t=1)
    (hp : (ps.map Prod.fst).sum=1) (hq : (ps.map Prod.snd).sum=1) :
    ∃ x ∈ ps, threshold t x.1 ≤ x.2 := by
  have hsum := sum_threshold t ps
  rw [hp] at hsum
  have hs : (ps.map (fun x => threshold t x.1)).sum=1 := by
    have hmul := congrArg (fun x : R => 4*t*x) hn
    grind
  apply Classical.byContradiction
  intro h
  have hne : ps ≠ [] := by
    intro hz; subst ps; simp [Semiring.natCast_zero] at hn; grind
  have hstrict : ∀ x ∈ ps, x.2 < threshold t x.1 := by
    intro x hx
    have hh : ¬ threshold t x.1 ≤ x.2 := fun hb => h ⟨x,hx,hb⟩
    grind
  have hb := sum_strict_of_all Prod.snd (fun x => threshold t x.1) ps hne hstrict
  rw [hq,hs] at hb
  grind

/-- Complete unbounded-length normalized scalar compression theorem. The
pair list stores (balanced rank-one weight, relation-coefficient weight).
Its output is a genuine positive-coefficient pivot and the sharp inequality. -/
theorem sharp_scalar_pivot (t : R) (ps : List (R × R))
    (ht0 : 0 < t) (ht : 4*t ≤ 1) (hn : (Nat.cast ps.length : R)*t=1)
    (hp : (ps.map Prod.fst).sum=1) (hq : (ps.map Prod.snd).sum=1)
    (hunit : ∀ x ∈ ps, 0 ≤ x.1 ∧ x.1 ≤ 1) :
    ∃ x ∈ ps, 0 < x.2 ∧
      x.2*(1-x.1)*(1-2*x.1)+x.1*(1-x.1) ≤ x.2*loss t := by
  obtain ⟨x,hx,hb⟩ := exists_threshold_pivot t ps ht0 hn hp hq
  obtain ⟨h0,h1⟩ := hunit x hx
  have hpos := threshold_pos t x.1 ht0 ht h0
  exact ⟨x,hx,by grind,pivot_bound t x.1 x.2 ht0 ht h0 h1 hb⟩

/-- Non-strict pointwise summation over arbitrary finite lists. -/
theorem sum_le_of_all {A : Type} (f g : A → R) (xs : List A)
    (h : ∀ x ∈ xs, f x ≤ g x) : (xs.map f).sum ≤ (xs.map g).sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ g y := fun y hy => h y (by simp [hy])
    have hi := ih ht
    simp only [List.map_cons,List.sum_cons]
    grind

/-- One strict summand and no reverse inequality give strict total sum. -/
theorem sum_lt_of_exists {A : Type} (f g : A → R) (xs : List A)
    (h : ∀ x ∈ xs, f x ≤ g x) (hstrict : ∃ x ∈ xs, f x < g x) :
    (xs.map f).sum < (xs.map g).sum := by
  induction xs with
  | nil => obtain ⟨x,hx,_⟩ := hstrict; simp at hx
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, f y ≤ g y := fun y hy => h y (by simp [hy])
    simp only [List.map_cons,List.sum_cons]
    obtain ⟨y,hy,hy'⟩ := hstrict
    rcases List.mem_cons.mp hy with hxy|hy
    · subst y
      have hi := sum_le_of_all f g xs ht
      grind
    · have hi := ih ht ⟨y,hy,hy'⟩
      grind

/-- At the sharp constant, both normalized weight lists must be uniform.
Otherwise at least one admissible pivot gives a strictly smaller bound. -/
theorem sharp_scalar_pivot_strict (t : R) (ps : List (R × R))
    (ht0 : 0 < t) (ht : 4*t ≤ 1) (hn : (Nat.cast ps.length : R)*t=1)
    (hp : (ps.map Prod.fst).sum=1) (hq : (ps.map Prod.snd).sum=1)
    (hunit : ∀ x ∈ ps, 0 ≤ x.1 ∧ x.1 ≤ 1)
    (hnu : ∃ x ∈ ps, x.1 ≠ t ∨ x.2 ≠ t) :
    ∃ x ∈ ps, 0 < x.2 ∧
      x.2*(1-x.1)*(1-2*x.1)+x.1*(1-x.1) < x.2*loss t := by
  by_cases h : ∃ x ∈ ps, threshold t x.1 < x.2
  · obtain ⟨x,hx,hb⟩ := h
    obtain ⟨h0,h1⟩ := hunit x hx
    have hpos := threshold_pos t x.1 ht0 ht h0
    exact ⟨x,hx,by grind,pivot_bound_strict_q t x.1 x.2 ht0 ht h0 h1 hb⟩
  · have hle : ∀ x ∈ ps, x.2 ≤ threshold t x.1 := by
      intro x hx
      have hb : ¬ threshold t x.1 < x.2 := fun hb => h ⟨x,hx,hb⟩
      grind
    have hsum := sum_threshold t ps
    rw [hp] at hsum
    have hs : (ps.map (fun x => threshold t x.1)).sum=1 := by
      have hmul := congrArg (fun x : R => 4*t*x) hn
      grind
    have heq : ∀ x ∈ ps, x.2 = threshold t x.1 := by
      intro x hx
      have hh := hle x hx
      by_cases hne : x.2 = threshold t x.1
      · exact hne
      · have hb : x.2 < threshold t x.1 := by grind
        have hs' := sum_lt_of_exists Prod.snd (fun x => threshold t x.1) ps hle ⟨x,hx,hb⟩
        rw [hq,hs] at hs'
        grind
    obtain ⟨x,hx,hb⟩ := hnu
    obtain ⟨h0,h1⟩ := hunit x hx
    have hxeq := heq x hx
    have hpos := threshold_pos t x.1 ht0 ht h0
    have hne : x.1 ≠ t := by
      intro he
      have hth : threshold t t = t := by unfold threshold; grind
      rw [he,hth] at hxeq
      grind
    exact ⟨x,hx,by grind,pivot_bound_strict t x.1 x.2 ht0 ht h0 h1 (by grind) hne⟩

#print axioms tangent_identity
#print axioms tangent_factor_nonneg
#print axioms slack_pos
#print axioms threshold_pos
#print axioms pivot_bound
#print axioms pivot_bound_strict
#print axioms pivot_bound_strict_q
#print axioms width_two
#print axioms width_three
#print axioms loss_strict
#print axioms quarter_loss
#print axioms sum_threshold
#print axioms sum_strict_of_all
#print axioms exists_threshold_pivot
#print axioms sharp_scalar_pivot
#print axioms sum_le_of_all
#print axioms sum_lt_of_exists
#print axioms sharp_scalar_pivot_strict

end SharpL1Compression122

namespace L1Matrix122
open Lean.Grind SharpL1Compression122
attribute [local instance] Semiring.natCast
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1500000

variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
  [Std.LawfulOrderLT F] [OrderedRing F] [DecidableLE F]

/-- The actual entrywise absolute value, not an operator norm. -/
def ab (x : F) : F := if 0 ≤ x then x else -x

theorem ab_nonneg (x : F) : 0 ≤ ab x := by unfold ab; split <;> grind
theorem ab_of_nonneg {x : F} (h : 0 ≤ x) : ab x = x := ite_eq_left h
theorem ab_of_nonpos {x : F} (h : x ≤ 0) : ab x = -x := by unfold ab; split <;> grind
theorem ab_pos {x : F} (h : x ≠ 0) : 0 < ab x := by unfold ab; split <;> grind
theorem ab_zero : ab (0:F) = 0 := by unfold ab; split <;> grind
theorem le_ab (x : F) : x ≤ ab x := by unfold ab; split <;> grind
theorem neg_le_ab (x : F) : -x ≤ ab x := by unfold ab; split <;> grind
theorem ab_neg (x : F) : ab (-x) = ab x := by unfold ab; split <;> split <;> grind
theorem ab_triangle (x y : F) : ab (x+y) ≤ ab x+ab y := by
  have h1 := le_ab x; have h2 := le_ab y
  have h3 := neg_le_ab x; have h4 := neg_le_ab y
  unfold ab at ⊢; split <;> grind

theorem ab_sub (x y : F) : ab (x-y) ≤ ab x+ab y := by
  have h := ab_triangle x (-y)
  rw [ab_neg] at h
  have he : x-y=x+(-y) := by grind
  rw [he]; exact h

theorem ab_mul (x y : F) : ab (x*y) = ab x*ab y := by
  by_cases hx : 0 ≤ x <;> by_cases hy : 0 ≤ y
  · rw [ab_of_nonneg hx,ab_of_nonneg hy,ab_of_nonneg (OrderedRing.mul_nonneg hx hy)]
  · have hy' : y ≤ 0 := by grind
    rw [ab_of_nonneg hx,ab_of_nonpos hy',ab_of_nonpos (OrderedRing.mul_nonpos_of_nonneg_of_nonpos hx hy')]; grind
  · have hx' : x ≤ 0 := by grind
    rw [ab_of_nonpos hx',ab_of_nonneg hy,ab_of_nonpos (OrderedRing.mul_nonpos_of_nonpos_of_nonneg hx' hy)]; grind
  · have hx' : x ≤ 0 := by grind
    have hy' : y ≤ 0 := by grind
    rw [ab_of_nonpos hx',ab_of_nonpos hy',ab_of_nonneg (OrderedRing.mul_nonneg_of_nonpos_of_nonpos hx' hy')]; grind

theorem inv_pos {x : F} (h : 0 < x) : 0 < x⁻¹ := by
  have hn : x ≠ 0 := by grind
  have he := Field.mul_inv_cancel hn
  by_cases hi : 0 < x⁻¹
  · exact hi
  · have hnon : x⁻¹ ≤ 0 := by grind
    have hp := OrderedRing.mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ x by grind) hnon
    grind

theorem ab_inv_mul {x : F} (h : x ≠ 0) : ab x⁻¹ * ab x = 1 := by
  rw [← ab_mul,Field.inv_mul_cancel h,ab_of_nonneg (show (0:F) ≤ 1 by grind)]

theorem mul_le_cancel_pos {a b c : F} (hc : 0 < c) (h : c*a ≤ c*b) : a ≤ b := by
  by_cases h' : a ≤ b
  · exact h'
  · have ht := OrderedRing.mul_lt_mul_of_pos_left (show b<a by grind) hc
    grind

theorem mul_eq_cancel_pos {a b c : F} (hc : 0 < c) (h : c*a = c*b) : a = b := by
  have h1 := mul_le_cancel_pos hc (show c*a≤c*b by grind)
  have h2 := mul_le_cancel_pos hc (show c*b≤c*a by grind)
  grind

/-- Sum over a literal finite list of indices. This is equivalent to the
usual finite sum when the list is a duplicate-free enumeration. -/
def sumOn {I : Type} (ks : List I) (f : I → F) : F := (ks.map f).sum

@[simp] theorem sumOn_nil {I : Type} (f : I → F) : sumOn [] f = 0 := rfl
@[simp] theorem sumOn_cons {I : Type} (k : I) (ks : List I) (f : I → F) :
    sumOn (k::ks) f = f k+sumOn ks f := rfl

theorem sumOn_append {I : Type} (as bs : List I) (f : I → F) :
    sumOn (as++bs) f = sumOn as f+sumOn bs f := by
  induction as with
  | nil => simp; grind
  | cons a as ih => simp only [List.cons_append,sumOn_cons,ih]; grind

theorem sumOn_split {I : Type} (as bs : List I) (j : I) (f : I → F) :
    sumOn (as++j::bs) f = f j+sumOn (as++bs) f := by
  rw [sumOn_append,sumOn_cons,sumOn_append]
  grind

theorem sumOn_add {I : Type} (ks : List I) (f g : I → F) :
    sumOn ks (fun k => f k+g k) = sumOn ks f+sumOn ks g := by
  induction ks with
  | nil => simp; grind
  | cons k ks ih => simp only [sumOn_cons,ih]; grind

theorem sumOn_sub {I : Type} (ks : List I) (f g : I → F) :
    sumOn ks (fun k => f k-g k) = sumOn ks f-sumOn ks g := by
  induction ks with
  | nil => simp; grind
  | cons k ks ih => simp only [sumOn_cons,ih]; grind

theorem sumOn_mul_left {I : Type} (ks : List I) (c : F) (f : I → F) :
    sumOn ks (fun k => c*f k) = c*sumOn ks f := by
  induction ks with
  | nil => simp; grind
  | cons k ks ih => simp only [sumOn_cons,ih]; grind

theorem sumOn_mul_right {I : Type} (ks : List I) (c : F) (f : I → F) :
    sumOn ks (fun k => f k*c) = sumOn ks f*c := by
  induction ks with
  | nil => simp; grind
  | cons k ks ih => simp only [sumOn_cons,ih]; grind

theorem sumOn_congr {I : Type} (ks : List I) (f g : I → F) (h : ∀ k ∈ ks, f k=g k) :
    sumOn ks f=sumOn ks g := by
  unfold sumOn
  rw [List.map_congr_left h]

theorem sumOn_zero {I : Type} (ks : List I) : sumOn ks (fun _ => (0:F))=0 := by
  induction ks with
  | nil => rfl
  | cons k ks ih => simp only [sumOn_cons,ih]; grind

theorem sumOn_le {I : Type} (ks : List I) (f g : I → F) (h : ∀ k ∈ ks, f k ≤ g k) :
    sumOn ks f ≤ sumOn ks g := sum_le_of_all f g ks h

theorem sumOn_nonneg {I : Type} (ks : List I) (f : I → F) (h : ∀ k ∈ ks, 0 ≤ f k) :
    0 ≤ sumOn ks f := by
  have hh := sumOn_le ks (fun _ => 0) f h
  rwa [sumOn_zero] at hh

theorem sumOn_pos {I : Type} (ks : List I) (f : I → F)
    (h : ∀ k ∈ ks, 0 ≤ f k) (hpos : ∃ k ∈ ks, 0 < f k) : 0 < sumOn ks f := by
  have hh := sum_lt_of_exists (fun _ => (0:F)) f ks h hpos
  change sumOn ks (fun _ => 0) < sumOn ks f at hh
  rwa [sumOn_zero] at hh

theorem sumOn_ge_entry {I : Type} (ks : List I) (f : I → F) (j : I)
    (hj : j ∈ ks) (h : ∀ k ∈ ks, 0 ≤ f k) : f j ≤ sumOn ks f := by
  obtain ⟨as,bs,hs⟩ := List.append_of_mem hj
  have hsub : ∀ k ∈ as++bs, k ∈ ks := by
    intro k hk; rw [hs]; simp only [List.mem_append,List.mem_cons] at *; grind
  have hnon := sumOn_nonneg (as++bs) f (fun k hk => h k (hsub k hk))
  rw [hs,sumOn_split]
  grind

/-- L1 norm of one column or row, summing over the actual coordinates. -/
def vecNorm {I : Type} (is : List I) (f : I → F) : F := sumOn is (fun i => ab (f i))

theorem vecNorm_nonneg {I : Type} (is : List I) (f : I → F) : 0 ≤ vecNorm is f :=
  sumOn_nonneg is _ (fun i _ => ab_nonneg (f i))

theorem vecNorm_sub {I : Type} (is : List I) (f g : I → F) :
    vecNorm is (fun i => f i-g i) ≤ vecNorm is f+vecNorm is g := by
  unfold vecNorm
  have h := sumOn_le is (fun i => ab (f i-g i)) (fun i => ab (f i)+ab (g i)) (fun i _ => ab_sub (f i) (g i))
  rwa [sumOn_add] at h

theorem vecNorm_scale {I : Type} (is : List I) (c : F) (f : I → F) :
    vecNorm is (fun i => c*f i) = ab c*vecNorm is f := by
  unfold vecNorm
  have h := sumOn_congr is (fun i => ab (c*f i)) (fun i => ab c*ab (f i)) (fun i _ => ab_mul c (f i))
  rw [h,sumOn_mul_left]

theorem vecNorm_zero_entries {I : Type} (is : List I) (f : I → F) (h : vecNorm is f=0) :
    ∀ i ∈ is, f i=0 := by
  intro i hi
  have hb := sumOn_ge_entry is (fun j => ab (f j)) i hi (fun j _ => ab_nonneg (f j))
  change ab (f i) ≤ vecNorm is f at hb
  by_cases hn : f i=0
  · exact hn
  · have hp := ab_pos hn
    grind

/-- Literal matrix product with X stored as columns and Y as rows. -/
def productOn {K I J : Type} (ks : List K) (X : K → I → F) (Y : K → J → F)
    (i : I) (j : J) : F := sumOn ks (fun k => X k i*Y k j)

/-- Literal entrywise matrix norm, computed by summing column or row norms. -/
def matrixNorm {K I : Type} (ks : List K) (is : List I) (X : K → I → F) : F :=
    sumOn ks (fun k => vecNorm is (X k))

theorem matrixNorm_nonneg {K I : Type} (ks : List K) (is : List I) (X : K → I → F) :
    0 ≤ matrixNorm ks is X := sumOn_nonneg ks _ (fun k _ => vecNorm_nonneg is (X k))

/-- Remove one occurrence of the chosen relation pivot, implementing the
actual column operation; no rank assumption beyond a genuine relation. -/
def elimX {K I : Type} (X : K → I → F) (w : K → F) (pivot : K) (k : K) (i : I) : F :=
    X k i-(w k*(w pivot)⁻¹)*X pivot i

theorem elim_product {K I J : Type} (as bs : List K) (pivot : K)
    (X : K → I → F) (Y : K → J → F) (w : K → F) (hw : w pivot ≠ 0)
    (i : I) (j : J) (hrel : sumOn (as++pivot::bs) (fun k => w k*Y k j)=0) :
    productOn (as++bs) (elimX X w pivot) Y i j = productOn (as++pivot::bs) X Y i j := by
  rw [sumOn_split] at hrel
  have h1 : sumOn (as++bs) (fun k => w k*Y k j) = -(w pivot*Y pivot j) := by grind
  have hi := Field.inv_mul_cancel hw
  unfold productOn elimX
  have he := sumOn_congr (as++bs) (fun k => (X k i-w k*(w pivot)⁻¹*X pivot i)*Y k j)
      (fun k => X k i*Y k j-((w pivot)⁻¹*X pivot i)*(w k*Y k j)) (fun k _ => by grind)
  rw [he,sumOn_sub,sumOn_mul_left,h1,sumOn_split]
  grind

/-- The actual deletion preserves all entries of the product. -/
theorem elim_all_entries {K I J : Type} (as bs : List K) (pivot : K)
    (X : K → I → F) (Y : K → J → F) (w : K → F) (hw : w pivot ≠ 0)
    (js : List J) (hrel : ∀ j ∈ js, sumOn (as++pivot::bs) (fun k => w k*Y k j)=0) :
    ∀ i j, j ∈ js → productOn (as++bs) (elimX X w pivot) Y i j = productOn (as++pivot::bs) X Y i j := by
  intro i j hj
  exact elim_product as bs pivot X Y w hw i j (hrel j hj)

/-- The norm of one modified column is bounded by the triangle inequality. -/
theorem elim_vec_bound {K I : Type} (is : List I) (X : K → I → F) (w : K → F) (pivot k : K) :
    vecNorm is (elimX X w pivot k) ≤ vecNorm is (X k)+ab (w k)*ab (w pivot)⁻¹*vecNorm is (X pivot) := by
  unfold elimX
  have h := vecNorm_sub is (X k) (fun i => (w k*(w pivot)⁻¹)*X pivot i)
  rw [vecNorm_scale,ab_mul] at h
  exact h

/-- With every original column and row norm s(k), the deleted factor norms
are bounded by the exact arithmetic expressions in the manuscript. -/
theorem elim_norm_bound {K I J : Type} (as bs : List K) (pivot : K)
    (is : List I) (js : List J) (X : K → I → F) (Y : K → J → F) (w s : K → F)
    (hX : ∀ k ∈ as++pivot::bs, vecNorm is (X k)=s k)
    (hY : ∀ k ∈ as++pivot::bs, vecNorm js (Y k)=s k) :
    let T := sumOn (as++pivot::bs) s
    let W := sumOn (as++pivot::bs) (fun k => ab (w k))
    matrixNorm (as++bs) is (elimX X w pivot) ≤ T-s pivot+s pivot*ab (w pivot)⁻¹*(W-ab (w pivot)) ∧
    matrixNorm (as++bs) js Y = T-s pivot := by
  dsimp
  have hsub : ∀ k ∈ as++bs, k ∈ as++pivot::bs := by
    intro k hk; simp only [List.mem_append,List.mem_cons] at *; grind
  have hp : pivot ∈ as++pivot::bs := by simp
  have hx := hX pivot hp
  have h1 := sumOn_le (as++bs) (fun k => vecNorm is (elimX X w pivot k))
      (fun k => s k+(s pivot*ab (w pivot)⁻¹)*ab (w k)) (by
        intro k hk
        have hh := elim_vec_bound is X w pivot k
        rw [hX k (hsub k hk),hx] at hh
        grind)
  rw [sumOn_add,sumOn_mul_left] at h1
  have hs := sumOn_split as bs pivot s
  have hw := sumOn_split as bs pivot (fun k => ab (w k))
  have hy := sumOn_congr (as++bs) (fun k => vecNorm js (Y k)) s (fun k hk => hY k (hsub k hk))
  unfold matrixNorm
  constructor <;> grind

#print axioms elim_product
#print axioms elim_all_entries
#print axioms elim_vec_bound
#print axioms elim_norm_bound


/-- The probability normalization is obtained from the actual finite sums,
not supplied as an independent or unconnected hypothesis. -/
theorem normalized_matrix_pivot {K : Type} (ks : List K) (s w : K → F) (t : F)
    (ht0 : 0 < t) (ht : 4*t ≤ 1) (hn : (Nat.cast ks.length : F)*t=1)
    (hs : ∀ k ∈ ks, 0 ≤ s k)
    (hT : 0 < sumOn ks s) (hW : 0 < sumOn ks (fun k => ab (w k))) :
    ∃ k ∈ ks, let p := s k*(sumOn ks s)⁻¹
              let q := ab (w k)*(sumOn ks (fun j => ab (w j)))⁻¹
              w k ≠ 0 ∧ 0 < q ∧
              q*(1-p)*(1-2*p)+p*(1-p) ≤ q*loss t := by
  let T := sumOn ks s
  let W := sumOn ks (fun k => ab (w k))
  let p := fun k => s k*T⁻¹
  let q := fun k => ab (w k)*W⁻¹
  let ps := ks.map (fun k => (p k,q k))
  have hTi := inv_pos hT
  have hWi := inv_pos hW
  have hTp : T*T⁻¹=1 := Field.mul_inv_cancel (by change T ≠ 0; grind)
  have hWp : W*W⁻¹=1 := Field.mul_inv_cancel (by change W ≠ 0; grind)
  have hpn : (ps.map Prod.fst).sum=1 := by
    change sumOn ps Prod.fst=1
    have he : sumOn ps Prod.fst = sumOn ks p := by simp [sumOn,ps,List.map_map,Function.comp_def]
    rw [he]; change sumOn ks (fun k => s k*T⁻¹)=1
    rw [sumOn_mul_right]; exact hTp
  have hqn : (ps.map Prod.snd).sum=1 := by
    change sumOn ps Prod.snd=1
    have he : sumOn ps Prod.snd = sumOn ks q := by simp [sumOn,ps,List.map_map,Function.comp_def]
    rw [he]; change sumOn ks (fun k => ab (w k)*W⁻¹)=1
    rw [sumOn_mul_right]; exact hWp
  have hlen : (Nat.cast ps.length : F)*t=1 := by simpa [ps] using hn
  have hu : ∀ x ∈ ps, 0 ≤ x.1 ∧ x.1 ≤ 1 := by
    intro x hx
    obtain ⟨k,hk,hx'⟩ := List.mem_map.mp hx
    subst x
    change 0 ≤ s k*T⁻¹ ∧ s k*T⁻¹ ≤ 1
    have h1 := OrderedRing.mul_nonneg (hs k hk) (show 0 ≤ T⁻¹ by grind)
    have hb := sumOn_ge_entry ks s k hk hs
    change s k ≤ T at hb
    have h2 := OrderedRing.mul_le_mul_of_nonneg_right hb (show 0 ≤ T⁻¹ by grind)
    grind
  obtain ⟨x,hx,hq,hb⟩ := sharp_scalar_pivot t ps ht0 ht hlen hpn hqn hu
  obtain ⟨k,hk,hx'⟩ := List.mem_map.mp hx
  subst x
  change 0 < q k at hq
  have hw : w k ≠ 0 := by
    intro h
    simp [q,h,ab_zero] at hq
    grind
  exact ⟨k,hk,hw,hq,hb⟩

/-- Convert the normalized inequality into an upper bound for the actual
product of two matrix norms. The multiplication by q removes all division. -/
theorem unnormalize_product_bound (T W s v c p q C A B : F)
    (hT : 0 ≤ T) (hp : p*T=s) (hq : q*W=v) (hc : c*v=1)
    (hq0 : 0 < q) (hB0 : 0 ≤ B)
    (hA : A ≤ T-s+s*c*(W-v)) (hB : B=T-s)
    (hb : q*(1-p)*(1-2*p)+p*(1-p) ≤ q*C) : A*B ≤ C*T*T := by
  let U := T-s+s*c*(W-v)
  have hqcw : q*c*W=1 := by
    have h := congrArg (fun x : F => c*x) hq
    grind
  have hqcv : q*c*v=q := by
    have h := congrArg (fun x : F => q*x) hc
    grind
  have h1 : q*U=q*(T-2*s)+s := by
    have h := congrArg (fun x : F => s*x) hqcw
    have h' := congrArg (fun x : F => s*x) hqcv
    dsimp [U]; grind
  have h2 : q*U*B=T*T*(q*(1-p)*(1-2*p)+p*(1-p)) := by
    rw [h1,hB,← hp]; grind
  have hT2 := OrderedRing.mul_nonneg hT hT
  have h3 := OrderedRing.mul_le_mul_of_nonneg_left hb hT2
  rw [← h2] at h3
  have h4 : q*(U*B) ≤ q*(C*T*T) := by grind
  have h5 := mul_le_cancel_pos hq0 h4
  have h6 := OrderedRing.mul_le_mul_of_nonneg_right hA hB0
  change A*B≤U*B at h6
  grind

/-- Actual balanced matrix compression, arbitrary inner dimension at least 4.
All entries of the product and the literal entrywise norms are in the conclusion.
The retained index list is exactly one element shorter. -/
theorem balanced_matrix_compress {K I J : Type} (ks : List K) (is : List I) (js : List J)
    (X : K → I → F) (Y : K → J → F) (w s : K → F) (t : F)
    (ht0 : 0 < t) (ht : 4*t ≤ 1) (hn : (Nat.cast ks.length : F)*t=1)
    (hX : ∀ k ∈ ks, vecNorm is (X k)=s k)
    (hY : ∀ k ∈ ks, vecNorm js (Y k)=s k)
    (hT : 0 < sumOn ks s) (hW : 0 < sumOn ks (fun k => ab (w k)))
    (hrel : ∀ j ∈ js, sumOn ks (fun k => w k*Y k j)=0) :
    ∃ (pivot : K) (as bs : List K),
      ks=as++pivot::bs ∧ w pivot ≠ 0 ∧ (as++bs).length+1=ks.length ∧
      (∀ i j, j ∈ js → productOn (as++bs) (elimX X w pivot) Y i j=productOn ks X Y i j) ∧
      matrixNorm (as++bs) is (elimX X w pivot)*matrixNorm (as++bs) js Y ≤
        loss t*(sumOn ks s)*(sumOn ks s) := by
  have hs : ∀ k ∈ ks, 0 ≤ s k := by
    intro k hk; rw [← hX k hk]; exact vecNorm_nonneg is (X k)
  obtain ⟨pivot,hp,hw,hq,hb⟩ := normalized_matrix_pivot ks s w t ht0 ht hn hs hT hW
  obtain ⟨as,bs,hks⟩ := List.append_of_mem hp
  rw [hks] at hX hY hrel
  have hprod := elim_all_entries as bs pivot X Y w hw js hrel
  have hnorm := elim_norm_bound as bs pivot is js X Y w s hX hY
  rw [← hks] at hprod hnorm
  obtain ⟨hA,hB⟩ := hnorm
  let T := sumOn ks s
  let W := sumOn ks (fun k => ab (w k))
  let v := ab (w pivot)
  let p := s pivot*T⁻¹
  let q := v*W⁻¹
  have hTp : T*T⁻¹=1 := Field.mul_inv_cancel (by change T ≠ 0; grind)
  have hWp : W*W⁻¹=1 := Field.mul_inv_cancel (by change W ≠ 0; grind)
  have hpT : p*T=s pivot := by dsimp [p]; grind
  have hqW : q*W=v := by dsimp [q]; grind
  have hv : 0 < v := ab_pos hw
  have hc : ab ((w pivot)⁻¹)*v=1 := ab_inv_mul hw
  have hB0 := matrixNorm_nonneg (as++bs) js Y
  have hbound := unnormalize_product_bound T W (s pivot) v (ab ((w pivot)⁻¹)) p q (loss t)
      (matrixNorm (as++bs) is (elimX X w pivot)) (matrixNorm (as++bs) js Y)
      (by grind) hpT hqW hc hq hB0 (by simpa [T,W,v] using hA) (by simpa [T] using hB) hb
  exact ⟨pivot,as,bs,hks,hw,by rw [hks]; simp; omega,hprod,hbound⟩

#print axioms normalized_matrix_pivot
#print axioms unnormalize_product_bound
#print axioms balanced_matrix_compress


/-- The nonnegative two-coordinate inequality behind the finite-list
Cauchy--Schwarz bound; it requires only the exact square-root identities. -/
theorem pair_cs (a b c d s u : F) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hs : 0 ≤ s) (hu : 0 ≤ u) (hsq : s*s=a*b) (huq : u*u=c*d) :
    2*s*u ≤ a*d+c*b := by
  have h1 := OrderedRing.mul_nonneg ha hd
  have h2 := OrderedRing.mul_nonneg hc hb
  have h3 := OrderedRing.mul_nonneg hs hu
  have h4 := OrderedRing.sq_nonneg (a := a*d-c*b)
  have he : (a*d+c*b)*(a*d+c*b)-(2*s*u)*(2*s*u)=(a*d-c*b)*(a*d-c*b) := by
    have h := congrArg (fun x : F => x*(u*u)) hsq
    have h' := congrArg (fun x : F => a*b*x) huq
    grind
  by_cases hn : 2*s*u ≤ a*d+c*b
  · exact hn
  · have hh : 0 < 2*s*u-(a*d+c*b) := by grind
    have hp : 0 < 2*s*u+(a*d+c*b) := by grind
    have hmul := OrderedRing.mul_pos hh hp
    grind

/-- Full finite-list Cauchy--Schwarz for the positive balancing weights. -/
theorem sum_cs {K : Type} (ks : List K) (a b s : K → F)
    (ha : ∀ k ∈ ks, 0 ≤ a k) (hb : ∀ k ∈ ks, 0 ≤ b k)
    (hs : ∀ k ∈ ks, 0 ≤ s k) (hq : ∀ k ∈ ks, s k*s k=a k*b k) :
    sumOn ks s*sumOn ks s ≤ sumOn ks a*sumOn ks b := by
  induction ks with
  | nil => simp
  | cons k ks ih =>
    have hk : k ∈ k::ks := by simp
    have hta : ∀ i ∈ ks, 0 ≤ a i := fun i hi => ha i (by simp [hi])
    have htb : ∀ i ∈ ks, 0 ≤ b i := fun i hi => hb i (by simp [hi])
    have hts : ∀ i ∈ ks, 0 ≤ s i := fun i hi => hs i (by simp [hi])
    have htq : ∀ i ∈ ks, s i*s i=a i*b i := fun i hi => hq i (by simp [hi])
    have ht := ih hta htb hts htq
    have hcross := sumOn_le ks (fun i => (2*s k)*s i) (fun i => a k*b i+b k*a i) (by
      intro i hi
      have hh := pair_cs (a k) (b k) (a i) (b i) (s k) (s i)
        (ha k hk) (hb k hk) (hta i hi) (htb i hi) (hs k hk) (hts i hi) (hq k hk) (htq i hi)
      grind)
    rw [sumOn_mul_left,sumOn_add,sumOn_mul_left,sumOn_mul_left] at hcross
    simp only [sumOn_cons]
    have h0 := hq k hk
    grind

/-- Reciprocal scaling of the actual factors, including the transformed
row dependence. All equalities are over the literal matrix entries. -/
theorem scale_to_balance {K I J : Type} (ks : List K) (is : List I) (js : List J)
    (X : K → I → F) (Y : K → J → F) (w s : K → F)
    (hX : ∀ k ∈ ks, 0 < vecNorm is (X k))
    (_hY : ∀ k ∈ ks, 0 < vecNorm js (Y k))
    (hs : ∀ k ∈ ks, 0 < s k)
    (hsq : ∀ k ∈ ks, s k*s k=vecNorm is (X k)*vecNorm js (Y k))
    (hrel : ∀ j ∈ js, sumOn ks (fun k => w k*Y k j)=0) :
    let c := fun k => s k*(vecNorm is (X k))⁻¹
    let Xb := fun k i => c k*X k i
    let Yb := fun k j => (c k)⁻¹*Y k j
    let wb := fun k => w k*c k
    (∀ k ∈ ks, 0 < c k) ∧
    (∀ k ∈ ks, vecNorm is (Xb k)=s k ∧ vecNorm js (Yb k)=s k) ∧
    (∀ i j, productOn ks Xb Yb i j=productOn ks X Y i j) ∧
    (∀ j ∈ js, sumOn ks (fun k => wb k*Yb k j)=0) ∧
    (∀ k ∈ ks, w k ≠ 0 → wb k ≠ 0) := by
  dsimp
  let c := fun k => s k*(vecNorm is (X k))⁻¹
  have hc : ∀ k ∈ ks, 0 < c k := by
    intro k hk; exact OrderedRing.mul_pos (hs k hk) (inv_pos (hX k hk))
  have hnorm : ∀ k ∈ ks, vecNorm is (fun i => c k*X k i)=s k ∧
      vecNorm js (fun j => (c k)⁻¹*Y k j)=s k := by
    intro k hk
    let a := vecNorm is (X k)
    let b := vecNorm js (Y k)
    have ha := hX k hk
    have ha' : 0 < a := ha
    have hci := inv_pos (hc k hk)
    have hai : a*a⁻¹=1 := Field.mul_inv_cancel (by grind)
    have hcinv : c k*(c k)⁻¹=1 := Field.mul_inv_cancel (by have h := hc k hk; grind)
    have hca : c k*a=s k := by dsimp [c]; change s k*a⁻¹*a=s k; grind
    have he : c k*s k=b := by
      have h := hsq k hk
      change s k*s k=a*b at h
      apply mul_eq_cancel_pos ha'
      have h' := congrArg (fun x : F => x*s k) hca
      grind
    have he' : (c k)⁻¹*b=s k := by
      apply mul_eq_cancel_pos (hc k hk)
      grind
    constructor
    · rw [vecNorm_scale,ab_of_nonneg (show 0 ≤ c k by have h := hc k hk; grind)]; exact hca
    · rw [vecNorm_scale,ab_of_nonneg (show 0 ≤ (c k)⁻¹ by grind)]; exact he'
  refine ⟨hc,hnorm,?_,?_,?_⟩
  · intro i j
    unfold productOn
    apply sumOn_congr
    intro k hk
    have hcn : c k ≠ 0 := by have h := hc k hk; grind
    have hi := Field.mul_inv_cancel hcn
    change c k*X k i*((c k)⁻¹*Y k j)=X k i*Y k j
    grind
  · intro j hj
    have he := sumOn_congr ks (fun k => (w k*c k)*((c k)⁻¹*Y k j)) (fun k => w k*Y k j) (by
      intro k hk
      have hcn : c k ≠ 0 := by have h := hc k hk; grind
      have hi := Field.mul_inv_cancel hcn
      grind)
    change sumOn ks (fun k => (w k*c k)*((c k)⁻¹*Y k j))=0
    rw [he]; exact hrel j hj
  · intro k hk hw
    have hc' := hc k hk
    change w k*c k ≠ 0
    intro h
    have hi := Field.mul_inv_cancel (show c k ≠ 0 by grind)
    have he := congrArg (fun x : F => x*(c k)⁻¹) h
    grind

#print axioms pair_cs
#print axioms sum_cs
#print axioms scale_to_balance


/-- The nonzero-term case of sharp compression of arbitrary, unbalanced
actual matrices, with a square-root witness for each positive weight. -/
theorem sharp_matrix_compress_positive {K I J : Type} (ks : List K) (is : List I) (js : List J)
    (X : K → I → F) (Y : K → J → F) (w s : K → F) (t : F)
    (ht0 : 0 < t) (ht : 4*t ≤ 1) (hn : (Nat.cast ks.length : F)*t=1)
    (hX : ∀ k ∈ ks, 0 < vecNorm is (X k))
    (hY : ∀ k ∈ ks, 0 < vecNorm js (Y k))
    (hs : ∀ k ∈ ks, 0 < s k)
    (hsq : ∀ k ∈ ks, s k*s k=vecNorm is (X k)*vecNorm js (Y k))
    (hw : ∃ k ∈ ks, w k ≠ 0)
    (hrel : ∀ j ∈ js, sumOn ks (fun k => w k*Y k j)=0) :
    ∃ (pivot : K) (as bs : List K) (U : K → I → F) (V : K → J → F),
      ks=as++pivot::bs ∧ (as++bs).length+1=ks.length ∧
      (∀ i j, j ∈ js → productOn (as++bs) U V i j=productOn ks X Y i j) ∧
      matrixNorm (as++bs) is U*matrixNorm (as++bs) js V ≤
        loss t*(matrixNorm ks is X)*(matrixNorm ks js Y) := by
  let c := fun k => s k*(vecNorm is (X k))⁻¹
  let Xb := fun k i => c k*X k i
  let Yb := fun k j => (c k)⁻¹*Y k j
  let wb := fun k => w k*c k
  obtain ⟨hc,hnorm,hprod,hrelb,hnon⟩ := scale_to_balance ks is js X Y w s hX hY hs hsq hrel
  obtain ⟨k,hk,hkw⟩ := hw
  have hT := sumOn_pos ks s (fun k hk => by have h := hs k hk; grind) ⟨k,hk,hs k hk⟩
  have hW := sumOn_pos ks (fun k => ab (wb k)) (fun k _ => ab_nonneg (wb k))
    ⟨k,hk,ab_pos (hnon k hk hkw)⟩
  obtain ⟨p,as,bs,hks,hwp,hlen,hproduct,hbound⟩ := balanced_matrix_compress ks is js Xb Yb wb s t ht0 ht hn
    (fun k hk => (hnorm k hk).1) (fun k hk => (hnorm k hk).2) hT hW hrelb
  have hcs := sum_cs ks (fun k => vecNorm is (X k)) (fun k => vecNorm js (Y k)) s
    (fun k _ => vecNorm_nonneg is (X k)) (fun k _ => vecNorm_nonneg js (Y k))
    (fun k hk => by have h := hs k hk; grind) hsq
  have hlt := loss_strict t ht0 ht
  have hb := OrderedRing.mul_le_mul_of_nonneg_left hcs (show 0 ≤ loss t by grind)
  refine ⟨p,as,bs,elimX Xb wb p,Yb,hks,hlen,?_,?_⟩
  · intro i j hj
    rw [hproduct i j hj,hprod i j]
  · change sumOn ks s*sumOn ks s ≤ matrixNorm ks is X*matrixNorm ks js Y at hcs
    change loss t*(sumOn ks s*sumOn ks s) ≤ loss t*(matrixNorm ks is X*matrixNorm ks js Y) at hb
    grind

/-- If one rank-one term is zero, simply delete it; both norm budgets
are then nonincreasing. The zero norm hypothesis implies literal zero
coordinates on the enumerated rows or columns. -/
theorem delete_zero_term {K I J : Type} (as bs : List K) (p : K) (is : List I) (js : List J)
    (X : K → I → F) (Y : K → J → F)
    (hz : vecNorm is (X p)=0 ∨ vecNorm js (Y p)=0) :
    (∀ i ∈ is, ∀ j ∈ js, productOn (as++bs) X Y i j=productOn (as++p::bs) X Y i j) ∧
    matrixNorm (as++bs) is X ≤ matrixNorm (as++p::bs) is X ∧
    matrixNorm (as++bs) js Y ≤ matrixNorm (as++p::bs) js Y := by
  refine ⟨?_,?_,?_⟩
  · intro i hi j hj
    have hterm : X p i*Y p j=0 := by
      rcases hz with h|h
      · rw [vecNorm_zero_entries is (X p) h i hi]; grind
      · rw [vecNorm_zero_entries js (Y p) h j hj]; grind
    unfold productOn
    rw [sumOn_split,hterm]; grind
  · unfold matrixNorm; rw [sumOn_split]
    have h := vecNorm_nonneg is (X p); grind
  · unfold matrixNorm; rw [sumOn_split]
    have h := vecNorm_nonneg js (Y p); grind

/-- Full universal upper theorem over any ordered field with positive
square roots. This includes the real field. The finite index lists can be
chosen as duplicate-free enumerations of matrix row/column index sets.
The row-dependence hypothesis is literal, rather than a numerical test. -/
theorem sharp_matrix_compress {K I J : Type} (ks : List K) (is : List I) (js : List J)
    (X : K → I → F) (Y : K → J → F) (w : K → F) (t : F)
    (ht0 : 0 < t) (ht : 4*t ≤ 1) (hn : (Nat.cast ks.length : F)*t=1)
    (sqrt_exists : ∀ a : F, 0 < a → ∃ s : F, 0 < s ∧ s*s=a)
    (hw : ∃ k ∈ ks, w k ≠ 0)
    (hrel : ∀ j ∈ js, sumOn ks (fun k => w k*Y k j)=0) :
    ∃ (pivot : K) (as bs : List K) (U : K → I → F) (V : K → J → F),
      ks=as++pivot::bs ∧ (as++bs).length+1=ks.length ∧
      (∀ i ∈ is, ∀ j ∈ js, productOn (as++bs) U V i j=productOn ks X Y i j) ∧
      matrixNorm (as++bs) is U*matrixNorm (as++bs) js V ≤
        loss t*(matrixNorm ks is X)*(matrixNorm ks js Y) := by
  classical
  by_cases hz : ∃ k ∈ ks, vecNorm is (X k)=0 ∨ vecNorm js (Y k)=0
  · obtain ⟨k,hk,hz⟩ := hz
    obtain ⟨as,bs,hks⟩ := List.append_of_mem hk
    obtain ⟨hprod,hX,hY⟩ := delete_zero_term as bs k is js X Y hz
    rw [← hks] at hprod hX hY
    have hX0 := matrixNorm_nonneg (as++bs) is X
    have hY0 := matrixNorm_nonneg (as++bs) js Y
    have hXX := matrixNorm_nonneg ks is X
    have hYY := matrixNorm_nonneg ks js Y
    have hb1 := OrderedRing.mul_le_mul_of_nonneg_right hX hY0
    have hb2 := OrderedRing.mul_le_mul_of_nonneg_left hY hXX
    have hl := loss_strict t ht0 ht
    have hb3 := OrderedRing.mul_le_mul_of_nonneg_right (show (1:F) ≤ loss t by grind) (OrderedRing.mul_nonneg hXX hYY)
    exact ⟨k,as,bs,X,Y,hks,by rw [hks]; simp; omega,hprod,by grind⟩
  · have hX : ∀ k ∈ ks, 0 < vecNorm is (X k) := by
      intro k hk
      have hp := vecNorm_nonneg is (X k)
      have hn : vecNorm is (X k) ≠ 0 := fun h => hz ⟨k,hk,Or.inl h⟩
      grind
    have hY : ∀ k ∈ ks, 0 < vecNorm js (Y k) := by
      intro k hk
      have hp := vecNorm_nonneg js (Y k)
      have hn : vecNorm js (Y k) ≠ 0 := fun h => hz ⟨k,hk,Or.inr h⟩
      grind
    have hs : ∀ k : K, ∃ s : F, k ∈ ks → 0 < s ∧ s*s=vecNorm is (X k)*vecNorm js (Y k) := by
      intro k
      by_cases hk : k ∈ ks
      · obtain ⟨s,hpos,heq⟩ := sqrt_exists _ (OrderedRing.mul_pos (hX k hk) (hY k hk))
        exact ⟨s,fun _ => ⟨hpos,heq⟩⟩
      · exact ⟨0,fun h => False.elim (hk h)⟩
    let s := fun k => Classical.choose (hs k)
    have hsq : ∀ k ∈ ks, 0 < s k ∧ s k*s k=vecNorm is (X k)*vecNorm js (Y k) := fun k hk => Classical.choose_spec (hs k) hk
    obtain ⟨p,as,bs,U,V,hks,hlen,hprod,hbound⟩ := sharp_matrix_compress_positive ks is js X Y w s t ht0 ht hn hX hY
      (fun k hk => (hsq k hk).1) (fun k hk => (hsq k hk).2) hw hrel
    exact ⟨p,as,bs,U,V,hks,hlen,fun i _ j hj => hprod i j hj,hbound⟩

#print axioms sharp_matrix_compress_positive
#print axioms delete_zero_term
#print axioms sharp_matrix_compress

end L1Matrix122
