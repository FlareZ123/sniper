import Std
open Lean.Grind
set_option warningAsError true
namespace SunMomentCert111

def padd : List Int → List Int → List Int
  | [], b => b
  | a, [] => a
  | x :: xs, y :: ys => (x+y) :: padd xs ys

def pscale (c : Int) (a : List Int) : List Int := a.map (c * ·)

def pmul : List Int → List Int → List Int
  | [], _ => []
  | x :: xs, b => padd (pscale x b) (0 :: pmul xs b)

def sumPoly : List (List Int × List Int) → List Int
  | [] => []
  | (a,b) :: ps => padd (pmul a b) (sumPoly ps)

def zeros : List Int → Bool
  | [] => true
  | a :: as => (a == 0) && zeros as

def certOK (ps : List (List Int × List Int)) (c : Int) : Bool :=
  match sumPoly ps with
  | [] => c == 0
  | a :: as => (a == c) && zeros as

variable {F : Type} [CommRing F]

def eval (z : F) : List Int → F
  | [] => 0
  | a :: as => (@Int.cast F Ring.intCast a) + z * eval z as

def evalCert (z : F) : List (List Int × List Int) → F
  | [] => 0
  | (a,b) :: ps => eval z a * eval z b + evalCert z ps

theorem eval_add (z : F) (a b : List Int) :
    eval z (padd a b) = eval z a + eval z b := by
  induction a generalizing b with
  | nil => simp [padd, eval]; grind
  | cons x xs ih =>
    cases b with
    | nil => simp [padd, eval]; grind
    | cons y ys =>
      simp [padd, eval, ih, Ring.intCast_add]
      grind

theorem eval_scale (z : F) (c : Int) (a : List Int) :
    eval z (pscale c a) = (@Int.cast F Ring.intCast c) * eval z a := by
  induction a with
  | nil => simp [pscale, eval]; grind
  | cons x xs ih =>
    simp [pscale, eval, Ring.intCast_mul] at ih ⊢
    rw [ih]
    grind

theorem eval_mul (z : F) (a b : List Int) :
    eval z (pmul a b) = eval z a * eval z b := by
  induction a with
  | nil => simp [pmul, eval]; grind
  | cons x xs ih =>
    simp [pmul, eval_add, eval_scale, eval, ih]
    grind

theorem eval_sum (z : F) (ps : List (List Int × List Int)) :
    eval z (sumPoly ps) = evalCert z ps := by
  induction ps with
  | nil => rfl
  | cons x xs ih =>
    rcases x with ⟨a,b⟩
    simp [sumPoly, evalCert, eval_add, eval_mul, ih]

theorem eval_zeros (z : F) (a : List Int) (h : zeros a = true) :
    eval z a = 0 := by
  induction a with
  | nil => rfl
  | cons x xs ih =>
    simp [zeros] at h
    rcases h with ⟨hx, hxs⟩
    simp [eval, hx, ih hxs, Ring.intCast_zero]; grind

theorem cert_sound (z : F) (ps : List (List Int × List Int)) (c : Int)
    (h : certOK ps c = true) : evalCert z ps = (@Int.cast F Ring.intCast c) := by
  rw [← eval_sum]
  unfold certOK at h
  cases e : sumPoly ps with
  | nil =>
    rw [e] at h
    simp at h
    simp [eval, h, Ring.intCast_zero]
  | cons a as =>
    rw [e] at h
    simp at h
    rcases h with ⟨ha, hz⟩
    simp [eval, ha, eval_zeros z as hz]; grind

#print axioms eval_add
#print axioms eval_scale
#print axioms eval_mul
#print axioms eval_sum
#print axioms eval_zeros
#print axioms cert_sound
end SunMomentCert111
