import Lean
import Std

namespace ModFive49
abbrev F := Fin 5

def pow (x : F) : Nat → F
  | 0 => 1
  | n+1 => pow x n * x

-- Literal evaluations of the shears and reversal over the prime field.
def homogeneous (m : Nat) (f : F → F → F) : Prop :=
  ∀ c x y, f (c*x) (c*y) = pow c m * f x y

def shearEigen (f : F → F → F) : Prop :=
  ∀ x y, f x (x+y) + f (x+y) y = 3 * f x y

def reversal (s : F) (f : F → F → F) : Prop :=
  ∀ x y, f y x = s * f x y

-- Kernel-checkable finite-field identities, not native computations.
theorem pairZero : ∀ a b : F, a = 3*b → 3*a = b → a = 0 ∧ b = 0 := by decide

theorem threeZero : ∀ a : F, 3*a = 0 → a = 0 := by decide

theorem minusFixed : ∀ a : F, a = 4*a → a = 0 := by decide

theorem mulZero : ∀ a : F, a*0 = 0 := by decide

theorem fourCycle : ∀ a x : F, x ≠ 0 → (((a*x)*x)*x)*x = a := by decide

theorem powPeriod (x : F) (hx : x ≠ 0) (n : Nat) : pow x (n+4) = pow x n := by
  change (((pow x n * x)*x)*x)*x = pow x n
  exact fourCycle _ x hx

theorem powResidue (x : F) (hx : x ≠ 0) (k r : Nat) : pow x (4*k+r) = pow x r := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show 4*(k+1)+r = (4*k+r)+4 by omega, powPeriod x hx, ih]

def sixZero (f : F → F → F) : Prop :=
  (∀ t : F, f 1 t = 0) ∧ f 0 1 = 0

-- Exact projective evaluation obstruction for both alternating residues of m.
-- The passage from these six zeros to polynomial divisibility by x^5*y-x*y^5
-- is a separate algebraic step in the manuscript.
theorem projectiveZero (m : Nat) (s : F) (f : F → F → F)
    (hr : (∃ k : Nat, m = 4*k+3 ∧ s = 1) ∨ (∃ k : Nat, m = 4*k+1 ∧ s = 4))
    (hh : homogeneous m f) (he : shearEigen f) (hj : reversal s f) : sixZero f := by
  have h4 : pow 4 m = 4 := by
    rcases hr with ⟨k, hm, _⟩ | ⟨k, hm, _⟩
    · rw [hm, powResidue 4 (by decide)]; decide
    · rw [hm, powResidue 4 (by decide)]; decide
  have h02 := he 1 0
  change f 1 1 + f 1 0 = 3 * f 1 0 at h02
  have h01 : f 1 1 = 2 * f 1 0 :=
    (show ∀ a b : F, a+b=3*b → a=2*b by decide) _ _ h02
  have hinf := hj 1 0
  have h11 := hj 1 1
  have h4e := he 1 4
  change f 1 0 + f 0 4 = 3 * f 1 4 at h4e
  have h4h := hh 4 0 1
  change f 0 4 = pow 4 m * f 0 1 at h4h
  rw [h4, hinf] at h4h
  rw [h4h] at h4e
  have ha4 : f 1 4 = 0 := by
    rcases hr with ⟨_, _, hs⟩ | ⟨_, _, hs⟩
    · rw [hs] at h4e
      exact (show ∀ a b : F, a+4*(1*a)=3*b → b=0 by decide) _ _ h4e
    · rw [hs] at h11 h4e
      have hz := minusFixed _ h11
      exact (show ∀ a b c : F, c=2*a → c=0 → a+4*(4*a)=3*b → b=0 by decide) _ _ _ h01 hz h4e
  have h21 := hh 2 1 3
  change f 2 1 = pow 2 m * f 1 3 at h21
  have hj12 := hj 1 2
  rw [hj12] at h21
  have ha23 : f 1 2 = 3 * f 1 3 := by
    rcases hr with ⟨k, hm, hs⟩ | ⟨k, hm, hs⟩
    · rw [hm, hs, powResidue 2 (by decide)] at h21
      exact (show ∀ a b : F, 1*a=pow 2 3*b → a=3*b by decide) _ _ h21
    · rw [hm, hs, powResidue 2 (by decide)] at h21
      exact (show ∀ a b : F, 4*a=pow 2 1*b → a=3*b by decide) _ _ h21
  have h32 := hh 3 1 4
  change f 3 2 = pow 3 m * f 1 4 at h32
  rw [ha4, mulZero] at h32
  have he12 := he 1 2
  change f 1 3 + f 3 2 = 3 * f 1 2 at he12
  rw [h32] at he12
  have ha32 : 3 * f 1 2 = f 1 3 :=
    (show ∀ a b : F, a+0=3*b → 3*b=a by decide) _ _ he12
  have ⟨ha2,ha3⟩ := pairZero _ _ ha23 ha32
  have he11 := he 1 1
  change f 1 2 + f 2 1 = 3 * f 1 1 at he11
  rw [hj12, ha2, mulZero] at he11
  have ha1 : f 1 1 = 0 := (show ∀ a : F, 0+0=3*a → a=0 by decide) _ he11
  have ha0 : f 1 0 = 0 := (show ∀ a b : F, a=2*b → a=0 → b=0 by decide) _ _ h01 ha1
  rw [ha0, mulZero] at hinf
  refine ⟨?_,hinf⟩
  intro t
  have ht : t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 := (show ∀ t : F, t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 by decide) t
  rcases ht with h|h|h|h|h
  · rwa [h]
  · rwa [h]
  · rwa [h]
  · rwa [h]
  · rwa [h]

#print axioms projectiveZero
end ModFive49
