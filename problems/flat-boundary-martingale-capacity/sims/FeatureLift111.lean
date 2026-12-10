import Std
open Lean.Grind Std
namespace FeatureLift111
set_option maxHeartbeats 600000
set_option linter.unusedSectionVars false

section Price
variable {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
  [IsLinearOrder R] [OrderedRing R]
variable {I : Type}

-- If the perturbation of a family of affine functions is uniformly bounded,
-- its upper envelope is within the same bound of the convex price envelope.
-- Compactness/continuity supply the two maximizing witnesses in the paper.
theorem envelope_sandwich (A c : I → R) (q g B : R)
    (hq : ∀ i, A i ≤ q) (hqhit : ∃ i, A i = q)
    (hg : ∀ i, A i+c i ≤ g) (hghit : ∃ i, A i+c i = g)
    (hc : ∀ i, -B ≤ c i ∧ c i ≤ B) :
    q-B ≤ g ∧ g ≤ q+B := by
  obtain ⟨i, hi⟩ := hqhit
  obtain ⟨j, hj⟩ := hghit
  have hci := hc i
  have hcj := hc j
  have hgi := hg i
  have hqj := hq j
  grind

-- Shift the same affine function at every terminal feature.  This identity
-- is the pointwise invariance of the dual majorant under affine normalization.
theorem normalized_majorant (a h g ellU ellV : R) :
    (a+ellU)+(h+(ellV-ellU))+(g-ellV) = a+h+g := by grind

-- An affine price q evaluated at the source feature dominates -a; the
-- opposite price inequality is needed to bound the source dual variable.
theorem source_price_bound (a q : R) (h : -a ≤ q) : -q ≤ a := by grind

-- M,N are the two integrals of the nonnegative normalized convex price;
-- A,G are the two integrated dual terms.  eta is the Jensen-margin constant.
theorem price_coercivity (A G M N B P eta : R)
    (hval : A+G ≤ P) (hsource : -M ≤ A) (htarget : N-B ≤ G)
    (hmargin : M ≤ (1-eta)*N) : eta*N ≤ P+B := by grind

theorem positive_price_bound (N B P eta : R) (hη : 0 < eta)
    (h : eta*N ≤ P+B) : N ≤ (P+B)/eta := by
  have he : eta ≠ 0 := by grind
  have hm := Field.mul_inv_cancel he
  -- A positive divisor preserves the order.
  have heinv : 0 < eta⁻¹ := (Field.IsOrdered.inv_pos_iff).2 hη
  have hmul := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ eta⁻¹ by grind)
  grind
end Price

section Separation
variable {R : Type} [Field R]
variable {Y I : Type}

def evalProd (fs : List (Y → R)) (p : Y) : R :=
  (fs.map (fun f => f p)).prod

-- This version requires only a separating family of real-valued functions,
-- not Euclidean coordinates or an embedding into a fixed finite dimension.
theorem separator_factors (ψ : I → Y → R)
    (sep : ∀ p q : Y, p ≠ q → ∃ i, ψ i p ≠ ψ i q)
    (p : Y) (ys : List Y) (hne : ∀ q ∈ ys, q ≠ p) :
    ∃ fs : List (Y → R), fs.length = ys.length ∧
      (∀ f ∈ fs, ∃ i : I, ∃ a b : R, f = fun z => a*ψ i z+b) ∧
      evalProd fs p = 1 ∧ (∀ q ∈ ys, evalProd fs q = 0) := by
  induction ys with
  | nil => exact ⟨[], rfl, by simp, by simp [evalProd], by simp⟩
  | cons y ys ih =>
    have hy : y ≠ p := hne y (by simp)
    have ht : ∀ q ∈ ys, q ≠ p := by
      intro q hq
      exact hne q (by simp [hq])
    obtain ⟨fs, hlen, hf, hp, hz⟩ := ih ht
    obtain ⟨i, hi⟩ := sep p y (Ne.symm hy)
    have hd : ψ i p-ψ i y ≠ 0 := by grind
    let f : Y → R := fun z => (ψ i z-ψ i y)*(ψ i p-ψ i y)⁻¹
    refine ⟨f::fs, by simp [hlen], ?_, ?_, ?_⟩
    · intro g hg
      rcases List.mem_cons.mp hg with rfl | hg
      · refine ⟨i,(ψ i p-ψ i y)⁻¹,-ψ i y*(ψ i p-ψ i y)⁻¹,?_⟩
        funext z
        dsimp [f]
        grind
      · exact hf g hg
    · change f p * evalProd fs p = 1
      rw [hp]
      dsimp [f]
      grind [Field.mul_inv_cancel hd]
    · intro q hq
      rcases List.mem_cons.mp hq with rfl | hq
      · change f q * evalProd fs q = 0
        dsimp [f]
        grind
      · change f q * evalProd fs q = 0
        have hh := hz q hq
        grind

theorem sum_map_zero {A : Type} (xs : List A) (f : A → R)
    (h : ∀ q ∈ xs, f q = 0) : (xs.map f).sum = 0 := by
  induction xs with
  | nil => simp
  | cons y ys ih =>
    have hy := h y (by simp)
    have ht : ∀ q ∈ ys, f q = 0 := by
      intro q hq
      exact h q (by simp [hq])
    simp [hy,ih ht]
    grind

theorem isolated_coefficient (ψ : I → Y → R)
    (sep : ∀ p q : Y, p ≠ q → ∃ i, ψ i p ≠ ψ i q)
    (p : Y) (ys : List Y) (hne : ∀ q ∈ ys, q ≠ p) (c : Y → R)
    (h : ∀ fs : List (Y → R), fs.length = ys.length →
      (∀ f ∈ fs, ∃ i : I, ∃ a b : R, f = fun z => a*ψ i z+b) →
      c p * evalProd fs p + (ys.map fun q => c q * evalProd fs q).sum = 0) :
    c p = 0 := by
  obtain ⟨fs, hlen, hfac, hp, hz⟩ := separator_factors ψ sep p ys hne
  have hw := h fs hlen hfac
  have hs : (ys.map fun q => c q * evalProd fs q).sum = 0 := by
    apply sum_map_zero
    intro q hq
    have hh := hz q hq
    grind
  rw [hp,hs] at hw
  grind
end Separation

-- p moment constraints; n finite perturbation coordinates. The exceptional
-- projected contact stratum has codimension at least one, independent of p.
theorem feature_dimension_budget (n p : Nat) (hn : 1 ≤ n) :
    n+p-(p+1) = n-1 ∧ n+p-(p+1) < n := by omega

#print axioms envelope_sandwich
#print axioms normalized_majorant
#print axioms source_price_bound
#print axioms price_coercivity
#print axioms positive_price_bound
#print axioms separator_factors
#print axioms isolated_coefficient
#print axioms feature_dimension_budget
end FeatureLift111
