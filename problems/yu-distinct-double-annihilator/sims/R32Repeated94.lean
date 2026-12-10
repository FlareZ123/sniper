import Std
open Lean.Grind

namespace R32Repeated94
set_option warningAsError true
set_option maxHeartbeats 0

-- A polynomial invariant under diagonal translation is determined by
-- restriction to any one coordinate hyperplane. This works even for an
-- arbitrary function; the proof uses exactly the required translation.
theorem invariant_slice_zero {K : Type u} [CommRing K] {I : Type v}
    (G : (I → K) → K) (i : I)
    (hinv : ∀ x a, G (fun j => x j+a) = G x)
    (hslice : ∀ x, x i=0 → G x=0) : ∀ x, G x=0 := by
  intro x
  have h := hinv x (-x i)
  rw [← h]
  apply hslice
  grind

-- Products indexed by actual lists of labels; repetitions are allowed.
def nodeProduct {K : Type u} [CommRing K] {I : Type v}
    (t : I → K) (z : K) (L : List I) : K :=
  (L.map (fun i => t i-z)).prod

theorem nodeProduct_zero {K : Type u} [CommRing K] {I : Type v}
    (t : I → K) (z : K) (L : List I) (i : I)
    (hi : i ∈ L) (hz : t i=z) : nodeProduct t z L=0 := by
  induction L with
  | nil => simp at hi
  | cons j L ih =>
    simp only [List.mem_cons] at hi
    simp only [nodeProduct,List.map_cons,List.prod_cons] at *
    rcases hi with h | h
    · subst j; grind
    · rw [ih h]; grind

theorem nodeProduct_ne_zero {K : Type u} [Field K] {I : Type v}
    (t : I → K) (z : K) (L : List I)
    (h : ∀ i ∈ L, t i≠z) : nodeProduct t z L≠0 := by
  induction L with
  | nil => simp [nodeProduct]; grind
  | cons i L ih =>
    have hi := h i (by simp)
    have hh := ih (by intro j hj; exact h j (by simp [hj]))
    simp only [nodeProduct,List.map_cons,List.prod_cons] at *
    grind

-- If the complement contains two distinct labels with the same node,
-- deletion of any one label leaves a zero factor. No distinct-node
-- assumption is made elsewhere in the complement.
theorem deletion_term_zero {K : Type u} [CommRing K] {I : Type v}
    (t : I → K) (z : K) (i j d : I) (L : List I)
    (hij : i≠j) (hi : t i=z) (hj : t j=z)
    (hkeep : ∀ a, (a=i ∨ a=j) → a≠d → a ∈ L) :
    nodeProduct t z L=0 := by
  by_cases h : i=d
  · apply nodeProduct_zero t z L j _ hj
    exact hkeep j (Or.inr rfl) (by intro e; exact hij (h.trans e.symm))
  · exact nodeProduct_zero t z L i (hkeep i (Or.inl rfl) h) hi

-- Exact coefficient step of the translation identity: one side is the
-- chosen coefficient times a nonvanishing product, while every complementary
-- deletion term contains a node equal to z and is therefore zero.
theorem repeated_node_coefficient_zero {K : Type u} [Field K] {I : Type v}
    (t : I → K) (z : K) (A : List I) (c sign : K)
    (terms : List (K × List I))
    (hA : ∀ i ∈ A, t i≠z)
    (hterms : ∀ q ∈ terms, ∃ i ∈ q.2, t i=z)
    (hidentity : c*nodeProduct t z A =
      sign*(terms.map (fun q => q.1*nodeProduct t z q.2)).sum) : c=0 := by
  have hz : (terms.map (fun q => q.1*nodeProduct t z q.2)).sum=0 := by
    induction terms with
    | nil => simp
    | cons q qs ih =>
      obtain ⟨i,hi,he⟩ := hterms q (by simp)
      have hp := nodeProduct_zero t z q.2 i hi he
      have ht := ih (by intro p hp; exact hterms p (by simp [hp]))
      simp only [List.map_cons,List.sum_cons,hp]; grind
  have hnon := nodeProduct_ne_zero t z A hA
  rw [hz] at hidentity
  grind

-- The alternative nondivisibility calculation needs no residue quotient.
-- These are the two scalar commutators on the actual homogeneous pieces:
-- [F,E] acts by 5 on F_t g; [F,H_t] acts by -2 F_t.
theorem weighted_commutator_elimination {R : Type u} [Ring R]
    (F E T H g : R)
    (hprim : F*g=0) (hweighted : T*(E*g)=0)
    (hTE : T*(E*g)=E*(T*g)+H*g)
    (hFT : F*(T*g)=T*(F*g))
    (hFE : F*(E*(T*g))=E*(F*(T*g))+5*(T*g))
    (hFH : F*(H*g)=H*(F*g)-2*(T*g)) :
    3*(T*g)=0 := by
  have he : E*(T*g)+H*g=0 := by rw [←hTE,hweighted]
  have hf : F*(E*(T*g)+H*g)=0 := by rw [he,Semiring.mul_zero]
  rw [Semiring.left_distrib,hFE,hFH,hFT,hprim] at hf
  have hz : (5:R)*(T*g)-2*(T*g)=0 := by grind
  have hc : (5:R)=3+2 := by grind
  rw [hc,Semiring.right_distrib] at hz
  grind

theorem weighted_diagonal_zero {R : Type u} [Ring R]
    (E T H g : R) (ht : T*g=0) (hweighted : T*(E*g)=0)
    (hTE : T*(E*g)=E*(T*g)+H*g) : H*g=0 := by
  rw [hweighted,ht] at hTE
  grind

-- A homogeneous fixed-weight polynomial with all node labels distinct
-- has only one possible extension of each (d-1)-subset in its support.
-- This is the exact weight-comparison step of the lowering contradiction.
theorem fixed_weight_extension_unique {K : Type u} [CommRing K]
    {I : Type v} (t : I → K) (hinj : Function.Injective t)
    (base w : K) (i j : I)
    (hi : base+t i=w) (hj : base+t j=w) : i=j := by
  apply hinj
  grind

-- In residual degree one, the two lowerings of u itself impose the
-- first two power sums. The second elementary symmetric function vanishes.
theorem three_node_cubic {K : Type u} [CommRing K] (a b c : K)
    (h1 : a+b+c=0)
    (hpow : a*a+b*b+c*c=0)
    (hcancel : ∀ x : K, 2*x=0 → x=0) :
    a*b+a*c+b*c=0 ∧ a*a*a=a*b*c ∧ b*b*b=a*b*c ∧ c*c*c=a*b*c := by
  have h := hcancel (a*b+a*c+b*c) (by grind)
  constructor
  · exact h
  · constructor
    · grind
    · constructor <;> grind

#print axioms invariant_slice_zero
#print axioms deletion_term_zero
#print axioms repeated_node_coefficient_zero
#print axioms weighted_commutator_elimination
#print axioms weighted_diagonal_zero
#print axioms fixed_weight_extension_unique
#print axioms three_node_cubic
end R32Repeated94
