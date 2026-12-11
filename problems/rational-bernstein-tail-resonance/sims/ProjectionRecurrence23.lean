import Std

/-! Projected-root recurrence core. The analytic estimates are separate. -/
namespace ProjectionRecurrence23
open Lean.Grind
variable {R : Type} [CommRing R]

def rd (r : R) (f : Nat → R) : Nat → R := fun k => f (k+1) - r * f k
def ann (rs : List R) (f : Nat → R) : Nat → R :=
  match rs with
  | [] => f
  | r :: ts => rd r (ann ts f)
def rp (r : R) (rs : List R) : R :=
  match rs with
  | [] => 1
  | a :: as => (r-a) * rp r as

theorem ann_single (rs : List R) (z c : R) (k : Nat) :
    ann rs (fun k => c*z^k) k = c*z^k*rp z rs := by
  induction rs generalizing k with
  | nil => simp [ann, rp, Semiring.mul_one]
  | cons r rs ih =>
    simp only [ann, rd, ih, rp, Semiring.pow_succ]
    grind

theorem rp_mem (z : R) (rs : List R) (h : z ∈ rs) : rp z rs = 0 := by
  induction rs with
  | nil => simp at h
  | cons a as ih =>
    simp only [List.mem_cons] at h
    rcases h with e | e
    · subst a
      simp only [rp]
      grind
    · simp [rp, ih e, Semiring.mul_zero]

def seqAdd (f g : Nat → R) : Nat → R := fun k => f k + g k

theorem ann_add (rs : List R) (f g : Nat → R) (k : Nat) :
    ann rs (seqAdd f g) k = ann rs f k + ann rs g k := by
  induction rs generalizing k with
  | nil => rfl
  | cons a as ih =>
    simp only [ann, rd, ih]
    grind

theorem ann_zero (rs : List R) (k : Nat) : ann rs (fun _ => 0) k = 0 := by
  induction rs generalizing k with
  | nil => rfl
  | cons a as ih =>
    simp only [ann, rd, ih]
    grind

def phaseSeq {A : Type} (p : A → R) (c : A → R) : List A → Nat → R
  | [] => fun _ => 0
  | a :: as => seqAdd (fun k => c a * (p a)^k) (phaseSeq p c as)

theorem projected_annihilator {A : Type} (p c : A → R) (atoms : List A)
    (rs : List R) (h : ∀ a ∈ atoms, p a ∈ rs) (k : Nat) :
    ann rs (phaseSeq p c atoms) k = 0 := by
  induction atoms with
  | nil => exact ann_zero rs k
  | cons a as ih =>
    have hp : p a ∈ rs := h a List.mem_cons_self
    have ht : ∀ x ∈ as, p x ∈ rs := fun x hx => h x (List.mem_cons_of_mem _ hx)
    rw [phaseSeq, ann_add, ann_single, rp_mem _ _ hp, ih ht]
    grind

theorem contract_square_identity (q x c : R) :
    (q + x*x) - (q + (c*x)*(c*x)) = (1-c*c)*x*x := by grind

theorem projected_weighted_annihilator {A : Type} (p c w : A → R)
    (atoms : List A) (rs : List R) (h : ∀ a ∈ atoms, p a ∈ rs) (k : Nat) :
    ann rs (phaseSeq p (fun a => c a * w a) atoms) k = 0 :=
  projected_annihilator p (fun a => c a * w a) atoms rs h k

#print axioms ann_single
#print axioms rp_mem
#print axioms ann_add
#print axioms projected_annihilator
#print axioms contract_square_identity
#print axioms projected_weighted_annihilator
end ProjectionRecurrence23
