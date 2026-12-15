import Std

set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind

namespace ZeroSpectrum24

variable {K M : Type} [Field K] [AddCommGroup M] [SMul K M]

structure EndLin (K M : Type) [Field K] [AddCommGroup M] [SMul K M] where
  app : M → M
  zero : app 0 = 0
  sub (x y : M) : app (x-y) = app x - app y
  scalar (a : K) (x : M) : app (a • x) = a • app x

structure FuncLin (K M : Type) [Field K] [AddCommGroup M] [SMul K M] where
  app : M → K
  zero : app 0 = 0
  sub (x y : M) : app (x-y) = app x - app y
  scalar (a : K) (x : M) : app (a • x) = a * app x

instance : CoeFun (EndLin K M) (fun _ => M → M) := ⟨EndLin.app⟩
instance : CoeFun (FuncLin K M) (fun _ => M → K) := ⟨FuncLin.app⟩

variable (V T : EndLin K M) (l : FuncLin K M) (u : M)
variable (hT : ∀ x : M, T x = V x - l x • u)
variable (hinj : Function.Injective V)
variable (zero_smul : ∀ x : M, (0 : K) • x = 0)
variable (one_smul : ∀ x : M, (1 : K) • x = x)
variable (smul_mul : ∀ (a b : K) (x : M), a • (b • x) = (a*b) • x)

include hT hinj zero_smul one_smul smul_mul in
theorem no_zero_eigen_if_no_preimage (h : ∀ x, V x ≠ u) (x : M) (hx : T x = 0) :
    x = 0 := by
  have he : V x = l x • u := AddCommGroup.sub_eq_zero_iff.mp ((hT x).symm.trans hx)
  by_cases hl : l x = 0
  · apply hinj
    rw [he, hl, zero_smul, V.zero]
  · exfalso
    apply h ((l x)⁻¹ • x)
    rw [V.scalar, he, smul_mul, Field.inv_mul_cancel hl, one_smul]

include hT hinj in
theorem kernel_line (v : M) (hv : V v = u) (x : M) :
    T x = 0 ↔ x = l x • v := by
  constructor
  · intro hx
    apply hinj
    rw [V.scalar, hv]
    exact AddCommGroup.sub_eq_zero_iff.mp ((hT x).symm.trans hx)
  · intro hx
    rw [hT]
    apply AddCommGroup.sub_eq_zero_iff.mpr
    calc
      V x = V (l x • v) := congrArg (fun y => V y) hx
      _ = l x • V v := V.scalar _ _
      _ = l x • u := by rw [hv]

include hT one_smul in
theorem generator_in_kernel (v : M) (hv : V v = u) (hl : l v = 1) :
    T v = 0 := by
  rw [hT, hv, hl, one_smul, AddCommGroup.sub_self]

include hT in
theorem no_lift_if_no_second_preimage (v : M) (hv : V v = u)
    (h : ∀ y, V y ≠ v) : ∀ x, T x ≠ v := by
  intro x hx
  apply h (x - l x • v)
  rw [V.sub, V.scalar, hv, ← hT, hx]

include hT hinj in
theorem no_lift_if_second_moment_nonzero (v w : M)
    (hv : V v = u) (hl : l v = 1) (hw : V w = v) (hm : l w ≠ 0) :
    ∀ x, T x ≠ v := by
  intro x hx
  have he : x - l x • v = w := by
    apply hinj
    rw [V.sub, V.scalar, hv, ← hT, hx, hw]
  apply hm
  rw [← he, l.sub, l.scalar, hl, Semiring.mul_one, AddCommGroup.sub_self]

include hT hinj zero_smul one_smul smul_mul in
theorem ker_two_eq_ker_one (v : M) (hv : V v = u)
    (hno : ∀ x, T x ≠ v) (x : M) (hx : T (T x) = 0) : T x = 0 := by
  have he := (kernel_line V T l u hT hinj v hv (T x)).mp hx
  by_cases ha : l (T x) = 0
  · rw [he, ha, zero_smul]
  · exfalso
    apply hno ((l (T x))⁻¹ • x)
    rw [T.scalar]
    calc
      (l (T x))⁻¹ • T x = (l (T x))⁻¹ • (l (T x) • v) :=
        congrArg (fun y => (l (T x))⁻¹ • y) he
      _ = v := by rw [smul_mul, Field.inv_mul_cancel ha, one_smul]

def iter (f : M → M) : Nat → M → M
  | 0, x => x
  | n+1, x => f (iter f n x)

theorem iter_apply (f : M → M) (n : Nat) (x : M) :
    iter f n (f x) = f (iter f n x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [iter, ih]

theorem iter_zero (f : M → M) (hf : f 0 = 0) (n : Nat) : iter f n 0 = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iter, ih, hf]

theorem stable_all_powers (f : M → M) (hf : f 0 = 0)
    (h : ∀ x, f (f x) = 0 → f x = 0) (n : Nat) (x : M) :
    iter f (n+1) x = 0 ↔ f x = 0 := by
  constructor
  · intro hx
    induction n generalizing x with
    | zero => exact hx
    | succ n ih =>
      have hz : iter f (n+1) (f x) = 0 := by rw [iter_apply]; exact hx
      exact h x (ih (f x) hz)
  · intro hx
    change f (iter f n x) = 0
    rw [← iter_apply f n x, hx, iter_zero f hf]

include hT hinj zero_smul one_smul smul_mul in
theorem exact_zero_generalized_line (v : M) (hv : V v = u)
    (hno : ∀ x, T x ≠ v) (n : Nat) (x : M) :
    iter T (n+1) x = 0 ↔ x = l x • v := by
  rw [stable_all_powers T T.zero (ker_two_eq_ker_one V T l u hT hinj zero_smul one_smul smul_mul v hv hno),
    kernel_line V T l u hT hinj v hv]

#print axioms no_zero_eigen_if_no_preimage
#print axioms kernel_line
#print axioms generator_in_kernel
#print axioms no_lift_if_no_second_preimage
#print axioms no_lift_if_second_moment_nonzero
#print axioms ker_two_eq_ker_one
#print axioms stable_all_powers
#print axioms exact_zero_generalized_line

end ZeroSpectrum24
