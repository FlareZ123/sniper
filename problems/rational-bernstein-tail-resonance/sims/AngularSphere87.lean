import Std

/-! Algebraic core of the angular moment recurrence. No analytic estimates,
    norm inequalities, or spherical harmonic statements are asserted here. -/
namespace AngularSphere87
open Lean.Grind

variable {R : Type} [CommRing R]

-- A difference operator corresponding to a root r.
def rootDiff (r : R) (f : Nat → R) : Nat → R := fun m => f (m+1) - r * f m

def annihilate (rs : List R) (f : Nat → R) : Nat → R :=
  match rs with
  | [] => f
  | r :: ts => rootDiff r (annihilate ts f)

def rootProduct (lam : R) (rs : List R) : R :=
  match rs with
  | [] => 1
  | r :: ts => (lam-r) * rootProduct lam ts

def expSeq (lam c : R) : Nat → R := fun m => c * lam ^ m

def seqAdd (f g : Nat → R) : Nat → R := fun m => f m + g m

def momentSeq (atoms : List (R × R)) : Nat → R :=
  match atoms with
  | [] => fun _ => 0
  | (lam,c) :: ts => seqAdd (expSeq lam c) (momentSeq ts)

-- Exact product of commuting first-order factors on one exponential.
theorem annihilate_exp (rs : List R) (lam c : R) (m : Nat) :
    annihilate rs (expSeq lam c) m = c * lam^m * rootProduct lam rs := by
  induction rs generalizing m with
  | nil => simp [annihilate, expSeq, rootProduct, Semiring.mul_one]
  | cons r rs ih =>
    simp only [annihilate, rootDiff, rootProduct, ih, Semiring.pow_succ]
    grind

theorem rootProduct_zero_of_mem (rs : List R) (lam : R) (h : lam ∈ rs) :
    rootProduct lam rs = 0 := by
  induction rs with
  | nil => simp at h
  | cons r rs ih =>
    simp only [List.mem_cons] at h
    rcases h with e | e
    · subst r
      simp only [rootProduct]
      grind
    · simp [rootProduct, ih e, Semiring.mul_zero]

theorem annihilate_zero (rs : List R) (m : Nat) :
    annihilate rs (fun _ => 0) m = 0 := by
  induction rs generalizing m with
  | nil => rfl
  | cons r rs ih =>
    simp only [annihilate, rootDiff, ih]
    grind

theorem annihilate_add (rs : List R) (f g : Nat → R) (m : Nat) :
    annihilate rs (seqAdd f g) m = annihilate rs f m + annihilate rs g m := by
  induction rs generalizing m with
  | nil => rfl
  | cons r rs ih =>
    simp only [annihilate, rootDiff, ih]
    grind

-- All roots may coincide, and any may be zero. The statement is generic
-- over commutative rings, so applies to complex numbers in any model.
theorem annihilate_moments (atoms : List (R × R)) (rs : List R)
    (covers : ∀ a ∈ atoms, a.1 ∈ rs) (m : Nat) :
    annihilate rs (momentSeq atoms) m = 0 := by
  induction atoms with
  | nil => exact annihilate_zero rs m
  | cons a ats ih =>
    rcases a with ⟨lam,c⟩
    have hroot : lam ∈ rs := covers (lam,c) (List.mem_cons_self)
    have htail : ∀ a ∈ ats, a.1 ∈ rs := by
      intro a ha
      exact covers a (List.mem_cons_of_mem _ ha)
    rw [momentSeq, annihilate_add, annihilate_exp, rootProduct_zero_of_mem rs lam hroot, ih htail]
    grind

theorem finite_root_recurrence (atoms : List (R × R)) (m : Nat) :
    annihilate (atoms.map Prod.fst) (momentSeq atoms) m = 0 := by
  apply annihilate_moments
  intro a ha
  exact List.mem_map_of_mem ha

-- Exact geometric and Jacobi-integral algebraic identities.
theorem denominator_split (t z : R) :
    1 - 2*z*t + z^2 = (1 - t^2) + (t-z)^2 := by grind

theorem radial_identity (h r yy : R) :
    h^2 + r^2 + yy = 2*h*r + ((r-h)^2 + yy) := by grind

theorem factorization_cross_multiplied (A C Rr t : R)
    (h : C^2 - A*C + Rr^2 = 0) :
    C*(A - 2*Rr*t) = C^2 - 2*C*Rr*t + Rr^2 := by grind

#print axioms annihilate_exp
#print axioms rootProduct_zero_of_mem
#print axioms annihilate_add
#print axioms annihilate_moments
#print axioms finite_root_recurrence
#print axioms denominator_split
#print axioms radial_identity
#print axioms factorization_cross_multiplied
end AngularSphere87
