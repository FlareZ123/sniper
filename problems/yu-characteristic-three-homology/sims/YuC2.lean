import Std
open Lean.Grind
namespace YuC2
set_option warningAsError true
set_option maxHeartbeats 0

/-- Each pair of variables has four squarefree monomials: 1,r,s,rs. -/
inductive PairMon where
  | one | left | right | both
  deriving DecidableEq

inductive Mask : Nat → Type where
  | nil : Mask 0
  | cons {n : Nat} : PairMon → Mask n → Mask (n+1)

abbrev Coeff (R : Type u) (n : Nat) := Mask n → R

def mulL {R : Type u} [CommRing R] : {n : Nat} → Coeff R n → Coeff R n
  | 0, _, .nil => 0
  | _+1, f, .cons p m =>
      mulL (fun q => f (.cons p q)) m +
      (match p with
      | .one => 0
      | .left | .right => f (.cons .one m)
      | .both => f (.cons .left m)+f (.cons .right m))

def projection {R : Type u} [CommRing R] : {n : Nat} → Coeff R n → R
  | 0, f => f .nil
  | _+1, f => projection (fun m => f (.cons .left m)-f (.cons .right m))

def witness {R : Type u} [CommRing R] : {n : Nat} → Coeff R n
  | 0, .nil => 1
  | _+1, .cons p m => match p with
    | .one | .both => 0
    | .left => witness m
    | .right => -witness m

theorem mulL_zero {R : Type u} [CommRing R] (n : Nat) : mulL (fun _ : Mask n => (0:R)) = fun _ => 0 := by
  induction n with
  | zero => funext m; cases m; rfl
  | succ n ih =>
    funext m; cases m with
    | cons p m => cases p <;> simp only [mulL, ih] <;> grind

theorem mulL_neg {R : Type u} [CommRing R] {n : Nat} (f : Coeff R n) :
    mulL (fun m => -f m) = fun m => -mulL f m := by
  induction n with
  | zero => funext m; cases m; simp only [mulL]; grind
  | succ n ih =>
    funext m; cases m with
    | cons p m => cases p <;> simp only [mulL, ih] <;> grind

theorem mulL_add {R : Type u} [CommRing R] {n : Nat} (f g : Coeff R n) :
    mulL (fun m => f m+g m) = fun m => mulL f m+mulL g m := by
  induction n with
  | zero => funext m; cases m; simp only [mulL]; grind
  | succ n ih =>
    funext m; cases m with
    | cons p m => cases p <;> simp only [mulL, ih] <;> grind

theorem mulL_sub {R : Type u} [CommRing R] {n : Nat} (f g : Coeff R n) :
    mulL (fun m => f m-g m) = fun m => mulL f m-mulL g m := by
  have h : (fun m => f m-g m) = fun m => f m + (-g m) := by funext m; grind
  rw [h, mulL_add, mulL_neg]
  funext m; grind

theorem projection_add {R : Type u} [CommRing R] {n : Nat} (f g : Coeff R n) :
    projection (fun m => f m+g m) = projection f+projection g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [projection]
    have h : (fun m => f (.cons .left m)+g (.cons .left m)-(f (.cons .right m)+g (.cons .right m))) =
        fun m => (f (.cons .left m)-f (.cons .right m))+(g (.cons .left m)-g (.cons .right m)) := by
      funext m; grind
    rw [h,ih]

theorem projection_zero {R : Type u} [CommRing R] (n : Nat) : projection (fun _ : Mask n => (0:R)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [projection]
    have h : (fun _ : Mask n => (0:R)-0) = fun _ => 0 := by funext m; grind
    rw [h,ih]

/-- The signed projection onto the product of pair differences vanishes on the
    image of multiplication by the sum of all paired variables. -/
theorem projection_mulL {R : Type u} [CommRing R] {n : Nat} (f : Coeff R n) : projection (mulL f) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [projection,mulL]
    have h : (fun m => mulL (fun q => f (.cons .left q)) m + f (.cons .one m) -
          (mulL (fun q => f (.cons .right q)) m + f (.cons .one m))) =
        mulL (fun m => f (.cons .left m)-f (.cons .right m)) := by
      rw [mulL_sub]; funext m; grind
    rw [h,ih]

/-- The coefficient array is the product of all pair differences. -/
theorem mulL_witness {R : Type u} [CommRing R] (n : Nat) :
    mulL (witness (R:=R) (n:=n)) = fun _ => 0 := by
  induction n with
  | zero => funext m; cases m; rfl
  | succ n ih =>
    funext m; cases m with
    | cons p m =>
      cases p <;> simp only [mulL,witness,mulL_zero,mulL_neg,ih] <;> grind

theorem projection_witness_step {R : Type u} [CommRing R] (n : Nat) :
    projection (witness (R:=R) (n:=n+1)) = projection (witness (R:=R) (n:=n)) + projection (witness (R:=R) (n:=n)) := by
  simp only [projection,witness]
  have h : (fun m : Mask n => witness (R:=R) m - (-witness (R:=R) m)) = fun m => witness (R:=R) m + witness (R:=R) m := by funext m; grind
  rw [h,projection_add]

theorem projection_witness_ne_zero {K : Type u} [Field K] (h2 : (2:K) ≠ 0) (n : Nat) :
    projection (witness (R:=K) (n:=n)) ≠ 0 := by
  induction n with
  | zero => simp only [projection,witness]; grind
  | succ n ih =>
    rw [projection_witness_step]
    intro h
    have h' : (2:K)*projection (witness (R:=K) (n:=n)) = 0 := by grind
    rcases Field.of_mul_eq_zero h' with h0 | h0
    · exact h2 h0
    · exact ih h0

/-- Even variable count: the witness is in the kernel of L, outside
    both the image of L and the image of L squared. -/
theorem even_rep {K : Type u} [Field K] (h2 : (2:K) ≠ 0) (n : Nat) :
    let f := witness (R:=K) (n:=n)
    mulL f = (fun _ => 0) ∧ (∀ g, mulL g ≠ f) ∧ (∀ g, mulL (mulL g) ≠ f) := by
  dsimp
  refine ⟨mulL_witness n, ?_, ?_⟩
  · intro g h
    have h0 := projection_mulL g
    rw [h] at h0
    exact projection_witness_ne_zero h2 n h0
  · intro g h
    have h0 := projection_mulL (mulL g)
    rw [h] at h0
    exact projection_witness_ne_zero h2 n h0

/-- One additional singleton variable w. A polynomial is represented as f0+w f1. -/
abbrev OddCoeff (R : Type u) (n : Nat) := Coeff R n × Coeff R n

def oddL {R : Type u} [CommRing R] {n : Nat} (f : OddCoeff R n) : OddCoeff R n :=
  (mulL f.1, fun m => mulL f.2 m + f.1 m)

def zeroOdd {R : Type u} [CommRing R] (n : Nat) : OddCoeff R n := (fun _ => 0,fun _ => 0)
def oddRep0 {R : Type u} [CommRing R] (n : Nat) : OddCoeff R n := (witness,fun _ => 0)
def oddRep1 {R : Type u} [CommRing R] (n : Nat) : OddCoeff R n := (fun _ => 0,witness)

theorem oddL_rep0 {R : Type u} [CommRing R] (n : Nat) : oddL (oddRep0 (R:=R) n) = oddRep1 n := by
  simp only [oddL,oddRep0,oddRep1,mulL_witness,mulL_zero]
  congr 1; funext m; grind

theorem oddL_rep1 {R : Type u} [CommRing R] (n : Nat) : oddL (oddRep1 (R:=R) n) = zeroOdd n := by
  simp only [oddL,oddRep1,zeroOdd,mulL_witness,mulL_zero]
  congr 1; funext m; grind

/-- Projection of the w coefficient of L² is always zero. -/
theorem projection_oddL2_snd {R : Type u} [CommRing R] {n : Nat} (g : OddCoeff R n) :
    projection (oddL (oddL g)).2 = 0 := by
  simp only [oddL,projection_add,projection_mulL]
  grind

/-- Odd variable count: the two representatives are F and wF, with
    F in ker L² outside im L, and wF in ker L outside im L². -/
theorem odd_rep {K : Type u} [Field K] (h2 : (2:K) ≠ 0) (n : Nat) :
    oddL (oddL (oddRep0 (R:=K) n)) = zeroOdd n ∧
    (∀ g : OddCoeff K n, oddL g ≠ oddRep0 n) ∧
    oddL (oddRep1 (R:=K) n) = zeroOdd n ∧
    (∀ g : OddCoeff K n, oddL (oddL g) ≠ oddRep1 n) := by
  refine ⟨?_,?_,oddL_rep1 n,?_⟩
  · rw [oddL_rep0,oddL_rep1]
  · intro g h
    have h' := congrArg Prod.fst h
    have hp := projection_mulL g.1
    change mulL g.1 = witness at h'
    rw [h'] at hp
    exact projection_witness_ne_zero h2 n hp
  · intro g h
    have hp := projection_oddL2_snd g
    rw [h] at hp
    exact projection_witness_ne_zero h2 n hp

#print axioms projection_mulL
#print axioms mulL_witness
#print axioms projection_witness_ne_zero
#print axioms even_rep
#print axioms odd_rep
end YuC2
