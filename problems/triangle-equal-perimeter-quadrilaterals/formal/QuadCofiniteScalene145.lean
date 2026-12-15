import Std

/-! Algebraic, finite combinatorial and linearized-rank core for the
cofinite exact-count scalene strip construction. The real IFT, geometry,
level-set perturbations, and circle-intersection arguments are analytic. -/
namespace QuadCofiniteScalene145
open Lean.Grind

section Field
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

/-- The extra acute strip-margin inequality makes both horizontal lengths
strictly smaller than the shortest cross length B. -/
theorem horizontal_below_cross (A B G d k gap l t : F)
    (hA : 0 < A) (hk : 0 ≤ k)
    (hlo : -k*G ≤ d) (hhi : d ≤ k*G)
    (hbudget : A*G ≤ 2*gap) (hmargin : (1+k)*gap < B)
    (hl : 2*l=A*(G-d)) (ht : 2*t=A*(G+d)) : l < B ∧ t < B := by
  have ha0 : 0 ≤ A := by grind
  have hk1 : 0 ≤ 1+k := by grind
  have h1 : A*(G-d) ≤ A*((1+k)*G) :=
    OrderedRing.mul_le_mul_of_nonneg_left (by grind) ha0
  have h2 : A*(G+d) ≤ A*((1+k)*G) :=
    OrderedRing.mul_le_mul_of_nonneg_left (by grind) ha0
  have h3 : (1+k)*(A*G) ≤ (1+k)*(2*gap) :=
    OrderedRing.mul_le_mul_of_nonneg_left hbudget hk1
  grind

/-- Strict displacement bound makes both widths positive; unequal shifts
make the two horizontal side lengths distinct. -/
theorem horizontal_distinct_positive (A G d k l t : F)
    (hA : 0 < A) (hG : 0 < G) (hk : k < 1)
    (hlo : -k*G ≤ d) (hhi : d ≤ k*G) (hd : d ≠ 0)
    (hl : 2*l=A*(G-d)) (ht : 2*t=A*(G+d)) :
    0 < l ∧ 0 < t ∧ l ≠ t := by
  have hgap : 0 < (1-k)*G := OrderedRing.mul_pos (by grind) hG
  have h1 : 0 < G-d := by grind
  have h2 : 0 < G+d := by grind
  have h3 := OrderedRing.mul_pos hA h1
  have h4 := OrderedRing.mul_pos hA h2
  have hAd : A*d ≠ 0 := by
    intro hz
    rcases Field.of_mul_eq_zero hz with h | h
    · grind
    · exact hd h
  grind

/-- At the limiting corner parameters s=1, the normalized gap is
(a+c-b)/4 and B=b/2. For k<1, the extra horizontal margin is strict. -/
theorem limiting_margin (a b c k gap B : F)
    (hb : 0 < b) (ha : a ≤ b) (hc : c ≤ b)
    (hk0 : 0 ≤ k) (hk1 : k < 1)
    (hg : 4*gap=a+c-b) (hB : 2*B=b) :
    (1+k)*gap < B := by
  have h1 : 0 ≤ 1+k := by grind
  have h2 : (1+k)*(a+c-b) ≤ (1+k)*b :=
    OrderedRing.mul_le_mul_of_nonneg_left (by grind) h1
  have h3 : 0 < (1-k)*b := OrderedRing.mul_pos (by grind) hb
  have he : 4*((1+k)*gap)=(1+k)*(a+c-b) := by grind
  grind

/-- Fixed outer side and spoke, plus fixed perimeter, determine the
sum of the two remaining side lengths. Thus fixing one fixes the other. -/
theorem outer_side_sum (L a d e f e' f' : F)
    (h : a+d+e+f=L) (h' : a+d+e'+f'=L) (hf : f=f') : e=e' := by grind

/-- A finite-prefix sum with no assumptions about a Euclidean space. -/
def sumN (f : Nat → F) : Nat → F
  | 0 => 0
  | n+1 => sumN f n+f n

theorem sumN_add (f g : Nat → F) (m : Nat) :
    sumN (fun i => f i+g i) m=sumN f m+sumN g m := by
  induction m with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN]; grind

theorem sumN_mul (a : F) (f : Nat → F) (m : Nat) :
    sumN (fun i => a*f i) m=a*sumN f m := by
  induction m with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN]; grind

theorem sumN_telescopes (u : Nat → F) (m : Nat) :
    sumN (fun i => u (i+1)-u i) m=u m-u 0 := by
  induction m with
  | zero => simp [sumN]; grind
  | succ n ih => simp only [sumN]; grind

theorem sumN_zero (f : Nat → F) (m : Nat) (h : ∀ i, i<m → f i=0) :
    sumN f m=0 := by
  induction m with
  | zero => rfl
  | succ n ih =>
    have hpre := ih (fun i hi => h i (by omega))
    have hlast := h n (by omega)
    simp only [sumN]; grind

/-- The variation of shift z1 occurs in exactly the first two strips. -/
theorem sumN_two_bumps (a : F) (m : Nat) (hm : 2 ≤ m) :
    sumN (fun i => if i<2 then a else 0) m=2*a := by
  induction m with
  | zero => omega
  | succ n ih =>
    by_cases hn : 2 ≤ n
    · have hp := ih hn
      have hh : ¬ n<2 := by omega
      simp only [sumN, ite_eq_right hh]; grind
    · have hn1 : n=1 := by omega
      subst n
      simp [sumN]; grind

/-- Square Jacobian used for IFT: vary all interior mean positions u_i
and one interior shift v. At the parallelogram the linearized equations
have trivial kernel, hence the m-by-m Jacobian is invertible. This theorem
formalizes the actual kernel algebra for arbitrary m, not a sampled rank. -/
theorem strip_linearized_kernel (A d v : F) (u : Nat → F) (m : Nat)
    (hm : 2 ≤ m) (hA : 0 < A) (hd : 0 < d)
    (hu0 : u 0=0) (hum : u m=0)
    (hEq : ∀ i, i<m → 2*A*(u (i+1)-u i)+(if i<2 then d*v else 0)=0) :
    v=0 ∧ ∀ i, i≤m → u i=0 := by
  have hsum := sumN_zero (fun i => 2*A*(u (i+1)-u i)+(if i<2 then d*v else 0)) m hEq
  rw [sumN_add, sumN_mul, sumN_telescopes, sumN_two_bumps (d*v) m hm] at hsum
  have hdne : d ≠ 0 := by grind
  have hdv : d*v=0 := by grind
  have hv : v=0 := by
    rcases Field.of_mul_eq_zero hdv with h | h
    · exact False.elim (hdne h)
    · exact h
  have hstep : ∀ i, i<m → u (i+1)=u i := by
    intro i hi
    have he := hEq i hi
    have hd' : (if i<2 then d*v else 0)=0 := by simp [hv]; grind
    have hp : (2*A)*(u (i+1)-u i)=0 := by grind
    rcases Field.of_mul_eq_zero hp with hz | hz
    · grind
    · grind
  refine ⟨hv,?_⟩
  intro i hi
  induction i with
  | zero => exact hu0
  | succ n ih => have hprev := ih (by omega); have hnext := hstep n (by omega); grind
end Field

/-- Cyclic cut labels are 0,1,...,m-1,0. For m>=3 their consecutive
unordered index pairs are all distinct. -/
def nextCut (m i : Nat) : Nat := if i+1=m then 0 else i+1

theorem nextCut_lt (m i : Nat) (hi : i<m) : nextCut m i<m := by
  unfold nextCut
  split <;> omega

theorem nextCut_ne (m i : Nat) (hm : 3≤m) (_hi : i<m) : nextCut m i≠i := by
  unfold nextCut
  split <;> omega

theorem cycle_pairs_unique (m i j : Nat) (hm : 3≤m) (_hi : i<m) (_hj : j<m)
    (h : (i=j ∧ nextCut m i=nextCut m j) ∨ (i=nextCut m j ∧ nextCut m i=j)) : i=j := by
  rcases h with h | h
  · exact h.1
  · unfold nextCut at h
    rcases h with ⟨h1,h2⟩
    split at h1 <;> split at h2 <;> omega

/-- Injective cross lengths on the m labels make the cross-length pairs
unique, even when the first and last boundary cut have the same length. -/
theorem cross_pairs_unique {X : Type} (z : Nat → X) (m i j : Nat)
    (hm : 3≤m) (hi : i<m) (hj : j<m)
    (hinj : ∀ r s, r<m → s<m → z r=z s → r=s)
    (h : (z i=z j ∧ z (nextCut m i)=z (nextCut m j)) ∨
      (z i=z (nextCut m j) ∧ z (nextCut m i)=z j)) : i=j := by
  rcases h with h | h
  · exact hinj i j hi hj h.1
  · apply cycle_pairs_unique m i j hm hi hj
    exact Or.inr ⟨hinj i _ hi (nextCut_lt m j hj) h.1,
      hinj _ j (nextCut_lt m i hi) hj h.2⟩

#print axioms horizontal_below_cross
#print axioms horizontal_distinct_positive
#print axioms limiting_margin
#print axioms outer_side_sum
#print axioms sumN_add
#print axioms sumN_mul
#print axioms sumN_telescopes
#print axioms sumN_zero
#print axioms sumN_two_bumps
#print axioms strip_linearized_kernel
#print axioms nextCut_lt
#print axioms nextCut_ne
#print axioms cycle_pairs_unique
#print axioms cross_pairs_unique
end QuadCofiniteScalene145
