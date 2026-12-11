import Std

namespace BergmanBaseChange50
open Lean.Grind

structure Vec (I K : Type) where
  low : I → K
  u : K
  v : K

variable {I K : Type} [Field K]

def Zero (x : Vec I K) : Prop := (∀ i, x.low i = 0) ∧ x.u = 0 ∧ x.v = 0

def ell (a : I → K) (x : Vec I K) (i : I) := x.u + a i * x.v

def Kernel (a : I → K) (x y : Vec I K) : Prop :=
  (∀ i, ell a x i * y.low i + x.low i * ell a y i = 0) ∧
  x.u * y.u = 0 ∧ x.v * y.v = 0

theorem kernel_symmetric (a : I → K) (x y : Vec I K) :
    Kernel a x y ↔ Kernel a y x := by
  unfold Kernel
  constructor <;> intro h <;> obtain ⟨hl,hu,hv⟩ := h <;> refine ⟨?_,?_,?_⟩
  · intro i; have := hl i; grind
  · grind
  · grind
  · intro i; have := hl i; grind
  · grind
  · grind

-- A zero diagonal entry admits a nonzero kernel vector over any field.
theorem zero_low_diagonal (a : I → K) (x : Vec I K) (i : I)
    (hi : ell a x i = 0) : ∃ y : Vec I K, ¬ Zero y ∧ Kernel a x y := by
  classical
  let y : Vec I K := ⟨fun j => if j = i then 1 else 0, 0, 0⟩
  refine ⟨y, ?_, ?_⟩
  · intro hz
    have h := hz.1 i
    simp [y] at h
    exact Field.zero_ne_one h.symm
  · refine ⟨?_,?_,?_⟩
    · intro j
      by_cases hj : j = i
      · subst j; simp [y,ell] at *; grind
      · simp [y,ell,hj]; grind
    · simp [y]; grind
    · simp [y]; grind

-- When the lower diagonal entries are all nonzero, a vanishing special
-- diagonal is repaired by solving every upper row independently.
theorem zero_u_diagonal (a : I → K) (x : Vec I K) (hu : x.u = 0)
    (he : ∀ i, ell a x i ≠ 0) : ∃ y : Vec I K, ¬ Zero y ∧ Kernel a x y := by
  let y : Vec I K := ⟨fun i => -(x.low i) / ell a x i, 1, 0⟩
  refine ⟨y, ?_, ?_⟩
  · intro hz; exact Field.zero_ne_one hz.2.1.symm
  · refine ⟨?_,?_,?_⟩
    · intro i
      have hinv := Field.mul_inv_cancel (he i)
      simp only [y,ell,Field.div_eq_mul_inv] at *
      grind
    · simp [y,hu]; grind
    · simp [y]; grind

theorem zero_v_diagonal (a : I → K) (x : Vec I K) (hv : x.v = 0)
    (he : ∀ i, ell a x i ≠ 0) : ∃ y : Vec I K, ¬ Zero y ∧ Kernel a x y := by
  let y : Vec I K := ⟨fun i => -(x.low i * a i) / ell a x i, 0, 1⟩
  refine ⟨y, ?_, ?_⟩
  · intro hz; exact Field.zero_ne_one hz.2.2.symm
  · refine ⟨?_,?_,?_⟩
    · intro i
      have hinv := Field.mul_inv_cancel (he i)
      simp only [y,ell,Field.div_eq_mul_inv] at *
      grind
    · simp [y]; grind
    · simp [y,hv]; grind

-- Index the coefficients by all nonzero elements of a field. In the finite
-- field application there are exactly q-1 coefficients and q+1 coordinates.
theorem full_cover (a : I → K) (ha : ∀ t : K, t ≠ 0 → ∃ i, a i = t)
    (x : Vec I K) : ∃ y : Vec I K, ¬ Zero y ∧ Kernel a x y := by
  classical
  by_cases hlo : ∃ i, ell a x i = 0
  · obtain ⟨i,hi⟩ := hlo; exact zero_low_diagonal a x i hi
  have he : ∀ i, ell a x i ≠ 0 := by intro i hi; exact hlo ⟨i,hi⟩
  by_cases hu : x.u = 0
  · exact zero_u_diagonal a x hu he
  by_cases hv : x.v = 0
  · exact zero_v_diagonal a x hv he
  have ht : -x.u / x.v ≠ 0 := by
    have hi := Field.mul_inv_cancel hv
    simp only [Field.div_eq_mul_inv]
    grind
  obtain ⟨i,hi⟩ := ha (-x.u / x.v) ht
  have hi' := Field.mul_inv_cancel hv
  have hell : ell a x i = 0 := by
    simp only [ell,hi,Field.div_eq_mul_inv]
    grind
  exact zero_low_diagonal a x i hell

theorem full_cover_dual (a : I → K) (ha : ∀ t : K, t ≠ 0 → ∃ i, a i = t)
    (y : Vec I K) : ∃ x : Vec I K, ¬ Zero x ∧ Kernel a x y := by
  obtain ⟨x,hx,hk⟩ := full_cover a ha y
  exact ⟨x,hx,(kernel_symmetric a y x).mp hk⟩

-- Conversely the triangular pencil is injective whenever every diagonal
-- entry is nonzero. No determinant oracle is used.
theorem all_nonzero_diagonal (a : I → K) (x y : Vec I K)
    (hu : x.u ≠ 0) (hv : x.v ≠ 0) (he : ∀ i, ell a x i ≠ 0)
    (hk : Kernel a x y) : Zero y := by
  obtain ⟨hl,h1,h2⟩ := hk
  have hyu : y.u = 0 := (Field.of_mul_eq_zero h1).resolve_left hu
  have hyv : y.v = 0 := (Field.of_mul_eq_zero h2).resolve_left hv
  refine ⟨?_,hyu,hyv⟩
  intro i
  have h := hl i
  have hz : ell a x i * y.low i = 0 := by
    simp only [ell,hyu,hyv] at h ⊢
    grind
  exact (Field.of_mul_eq_zero hz).resolve_left (he i)

theorem kernel_nonzero_iff (a : I → K) (x : Vec I K) :
    (∃ y : Vec I K, ¬ Zero y ∧ Kernel a x y) ↔
    x.u = 0 ∨ x.v = 0 ∨ ∃ i, ell a x i = 0 := by
  classical
  constructor
  · rintro ⟨y,hy,hk⟩
    by_cases hu : x.u = 0
    · exact Or.inl hu
    by_cases hv : x.v = 0
    · exact Or.inr (Or.inl hv)
    by_cases he : ∃ i, ell a x i = 0
    · exact Or.inr (Or.inr he)
    exact False.elim (hy (all_nonzero_diagonal a x y hu hv (by intro i hi; exact he ⟨i,hi⟩) hk))
  · intro h
    by_cases he : ∃ i, ell a x i = 0
    · obtain ⟨i,hi⟩ := he; exact zero_low_diagonal a x i hi
    have he' : ∀ i, ell a x i ≠ 0 := by intro i hi; exact he ⟨i,hi⟩
    rcases h with hu | hv | hbad
    · exact zero_u_diagonal a x hu he'
    · exact zero_v_diagonal a x hv he'
    · exact False.elim (he hbad)

-- Any extension with an element outside the coefficient set yields a
-- vector with no nonzero rank-one witness: u=-t, v=1, all low entries zero.
theorem extension_failure (a : I → K) (t : K) (ht : t ≠ 0)
    (hout : ∀ i, a i ≠ t) :
    ∃ x : Vec I K, ¬ Zero x ∧ ∀ y, Kernel a x y → Zero y := by
  let x : Vec I K := ⟨fun _ => 0, -t, 1⟩
  refine ⟨x, ?_, ?_⟩
  · intro h; exact Field.zero_ne_one h.2.2.symm
  · intro y hk
    apply all_nonzero_diagonal a x y ?_ ?_ ?_ hk
    · simp [x]; grind
    · exact Field.zero_ne_one.symm
    · intro i
      have hi := hout i
      simp [ell,x]
      grind

theorem extension_failure_dual (a : I → K) (t : K) (ht : t ≠ 0)
    (hout : ∀ i, a i ≠ t) :
    ∃ y : Vec I K, ¬ Zero y ∧ ∀ x, Kernel a x y → Zero x := by
  obtain ⟨y,hy,h⟩ := extension_failure a t ht hout
  exact ⟨y,hy,fun x hk => h x ((kernel_symmetric a x y).mp hk)⟩

#print axioms kernel_symmetric
#print axioms zero_low_diagonal
#print axioms zero_u_diagonal
#print axioms zero_v_diagonal
#print axioms full_cover
#print axioms full_cover_dual
#print axioms all_nonzero_diagonal
#print axioms kernel_nonzero_iff
#print axioms extension_failure
#print axioms extension_failure_dual
end BergmanBaseChange50
