import Std

namespace ConductorBoundary136

/-- The four possible local factors, with q and delta reduced modulo eight. -/
def localVal (q delta : Nat) : Nat → Nat
  | 0 => 1
  | e + 1 => (q * localVal q delta e + 9 - delta) % 8

def predicted (q delta e : Nat) : Nat :=
  if q == 1 && delta == 7 then (1 + 2 * (e % 4)) % 8
  else if q == 7 && delta == 1 then (if e % 2 == 0 then 1 else 7)
  else 1

/-- A direct induction on the exponent, with a four-state residue table. -/
theorem predicted_step (q delta e : Nat)
    (hq : q = 1 ∨ q = 7) (hd : delta = 1 ∨ delta = 7) :
    predicted q delta (e+1) = (q * predicted q delta e + 9 - delta) % 8 := by
  have hr : e % 4 = 0 ∨ e % 4 = 1 ∨ e % 4 = 2 ∨ e % 4 = 3 := by omega
  have he : (e+1)%4 = (e%4+1)%4 := by omega
  have he2 : e%2 = (e%4)%2 := by omega
  have he3 : (e+1)%2 = (e%4+1)%2 := by omega
  rcases hq with hq | hq <;> rcases hd with hd | hd <;>
    subst q <;> subst delta <;> rcases hr with hr | hr | hr | hr <;>
    simp only [predicted, he, he2, he3, hr] <;> decide

theorem local_correct (q delta e : Nat)
    (hq : q = 1 ∨ q = 7) (hd : delta = 1 ∨ delta = 7) :
    localVal q delta e = predicted q delta e := by
  induction e with
  | zero => rcases hq with hq | hq <;> rcases hd with hd | hd <;> subst q <;> subst delta <;> decide
  | succ e ih => simp only [localVal, ih]; exact (predicted_step q delta e hq hd).symm

def sign (b : Bool) : Int := if b then 1 else -1

def jacobiFactor (q delta e : Nat) : Nat :=
  if (q == 1 && delta == 7) || (q == 7 && delta == 1) then
    if e % 2 == 0 then 1 else 7
  else 1

def correction (q delta e : Nat) : Nat :=
  if q == 1 && delta == 7 && (e % 4 == 1 || e % 4 == 2) then 5 else 1

theorem factor_formula (q delta e : Nat)
    (hq : q = 1 ∨ q = 7) (hd : delta = 1 ∨ delta = 7) :
    localVal q delta e = (jacobiFactor q delta e * correction q delta e) % 8 := by
  rw [local_correct q delta e hq hd]
  have hr : e % 4 = 0 ∨ e % 4 = 1 ∨ e % 4 = 2 ∨ e % 4 = 3 := by omega
  have he : e % 2 = (e % 4) % 2 := by omega
  rcases hq with hq | hq <;> rcases hd with hd | hd <;>
    subst q <;> subst delta <;> rcases hr with hr | hr | hr | hr <;>
    simp only [predicted, jacobiFactor, correction, he, hr] <;> decide

/-- U-sector residue using the trace table modulo 32. -/
def U (r : Nat) (e f : Bool) : Int :=
  ((-1 - sign e - sign f + sign e * sign f * Int.ofNat (27^r % 32)) / 4) % 8

def pure (odd e f : Bool) : Int :=
  let r := if odd then 3 else 1
  let prev := if odd then 1 else 3
  (U r e f - sign e * U prev e f) % 8

def mixed (odd e f : Bool) : Int :=
  let r := if odd then 3 else 1
  let prev := if odd then 1 else 3
  (U ((5*r)%8) e f - sign e * U ((5*prev)%8) e f
    - sign f * U r e f + sign e * sign f * U prev e f) % 8

theorem pure_table (odd e f : Bool) :
    pure odd e f = (if e then (if odd == f then 2 else 6) else 0) := by
  cases odd <;> cases e <;> cases f <;> decide

theorem mixed_table (odd e f : Bool) :
    mixed odd e f = (if e && !f then 4 else 0) := by
  cases odd <;> cases e <;> cases f <;> decide

theorem pure_mod4 (odd e f : Bool) :
    pure odd e f % 4 = (if e then 2 else 0) := by
  cases odd <;> cases e <;> cases f <;> decide

theorem mixed_mod4 (odd e f : Bool) : mixed odd e f % 4 = 0 := by
  cases odd <;> cases e <;> cases f <;> decide

#print axioms predicted_step
#print axioms local_correct
#print axioms factor_formula
#print axioms pure_table
#print axioms mixed_table
#print axioms pure_mod4
#print axioms mixed_mod4
end ConductorBoundary136
