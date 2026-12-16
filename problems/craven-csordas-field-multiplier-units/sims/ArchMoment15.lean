import Std
namespace ArchMoment15
open Lean.Grind

section Ring
variable {K : Type} [CommRing K]

-- Polynomial evaluation on ascending coefficient lists.
def eval (cs : List K) (x : K) : K :=
  match cs with
  | [] => 0
  | a::as => a+x*eval as x

def moments (zs : List (K × K)) (j : Nat) : K :=
  match zs with
  | [] => 0
  | (w,z)::rest => w*z^j + moments rest j

def weightedEval (zs : List (K × K)) (cs : List K) (j : Nat) : K :=
  match zs with
  | [] => 0
  | (w,z)::rest => w*z^j*eval cs z + weightedEval rest cs j

def momentEval (zs : List (K × K)) (cs : List K) (j : Nat) : K :=
  match cs with
  | [] => 0
  | a::as => a*moments zs j + momentEval zs as (j+1)

theorem weighted_cons_coeff (zs : List (K × K)) (a : K) (cs : List K) (j : Nat) :
    weightedEval zs (a::cs) j = a*moments zs j + weightedEval zs cs (j+1) := by
  induction zs with
  | nil => simp [weightedEval,moments]; grind
  | cons p zs ih =>
    rcases p with ⟨w,z⟩
    simp only [weightedEval,eval,moments,ih]
    grind

theorem momentEval_eq (zs : List (K × K)) (cs : List K) (j : Nat) :
    momentEval zs cs j = weightedEval zs cs j := by
  induction cs generalizing j with
  | nil =>
    simp only [momentEval]
    induction zs with
    | nil => rfl
    | cons p zs ih => rcases p with ⟨w,z⟩; simp [weightedEval,eval,← ih]; grind
  | cons a cs ih =>
    simp only [momentEval,ih,weighted_cons_coeff]

theorem annihilating_recurrence (zs : List (K × K)) (cs : List K)
    (hz : ∀ wz∈zs, eval cs wz.2=0) (j : Nat) : momentEval zs cs j=0 := by
  rw [momentEval_eq]
  induction zs with
  | nil => rfl
  | cons p zs ih =>
    rcases p with ⟨w,z⟩
    have hp := hz (w,z) (by simp)
    have ht : ∀ wz∈zs, eval cs wz.2=0 := fun wz hw => hz wz (by simp [hw])
    simp only [weightedEval,hp,ih ht]
    grind

-- The quadratic form of the Hankel matrix, written by iterated moments.
def hankelForm (zs : List (K × K)) (cs ds : List K) (j : Nat) : K :=
  match cs with
  | [] => 0
  | a::as => a*momentEval zs ds j + hankelForm zs as ds (j+1)

def weightedPair (zs : List (K × K)) (cs ds : List K) (j : Nat) : K :=
  match zs with
  | [] => 0
  | (w,z)::rest => w*z^j*eval cs z*eval ds z + weightedPair rest cs ds j

theorem weightedPair_cons (zs : List (K × K)) (a : K) (cs ds : List K) (j : Nat) :
    weightedPair zs (a::cs) ds j = a*weightedEval zs ds j + weightedPair zs cs ds (j+1) := by
  induction zs with
  | nil => simp [weightedPair,weightedEval]; grind
  | cons p zs ih =>
    rcases p with ⟨w,z⟩
    simp only [weightedPair,eval,weightedEval,ih]
    grind

theorem hankelForm_eq (zs : List (K × K)) (cs ds : List K) (j : Nat) :
    hankelForm zs cs ds j = weightedPair zs cs ds j := by
  induction cs generalizing j with
  | nil =>
    simp only [hankelForm]
    induction zs with
    | nil => rfl
    | cons p zs ih => rcases p with ⟨w,z⟩; simp [weightedPair,eval,← ih]; grind
  | cons a cs ih =>
    simp only [hankelForm,ih,momentEval_eq,weightedPair_cons]

-- Exact coefficients of the truncated quotient by 1-u*x^2.
def quotientEven (g : Nat → K) (u : K) (j : Nat) : K :=
  if j < 2 then g j else g j+u*quotientEven g u (j-2)
termination_by j

theorem quotient_first (g : Nat → K) (u : K) :
    quotientEven g u 0=g 0 ∧ quotientEven g u 1=g 1 := by
  simp [quotientEven]

theorem quotient_recurrence (g : Nat → K) (u : K) (j : Nat) :
    quotientEven g u (j+2)-u*quotientEven g u j=g (j+2) := by
  rw [quotientEven]
  have h : ¬ j+2<2 := by omega
  simp only [h,ite_false,Nat.add_sub_cancel]
  grind

theorem quotient_zero_top (g : Nat → K) (u : K) (d : Nat)
    (hd : quotientEven g u (d+2)=0) : g (d+2) = -u*quotientEven g u d := by
  have h := quotient_recurrence g u d
  grind

end Ring
end ArchMoment15
#print axioms ArchMoment15.weighted_cons_coeff
#print axioms ArchMoment15.momentEval_eq
#print axioms ArchMoment15.annihilating_recurrence
#print axioms ArchMoment15.weightedPair_cons
#print axioms ArchMoment15.hankelForm_eq
#print axioms ArchMoment15.quotient_first
#print axioms ArchMoment15.quotient_recurrence
#print axioms ArchMoment15.quotient_zero_top
