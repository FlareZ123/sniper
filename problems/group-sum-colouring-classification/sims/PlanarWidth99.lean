import Std

-- A pending buffer consists of zero, one or two marks of one sign.
inductive Buffer where
  | empty | pos1 | pos2 | neg1 | neg2
  deriving DecidableEq, Repr

def pending : Buffer → Nat
  | .empty => 0 | .pos1 | .neg1 => 1 | .pos2 | .neg2 => 2

def surplus : Buffer → Int
  | .empty => 0 | .pos1 => 1 | .pos2 => 2 | .neg1 => -1 | .neg2 => -2

def step : Buffer → Bool → Buffer
  | .empty, true => .pos1
  | .empty, false => .neg1
  | .pos1, true => .pos2
  | .pos1, false => .empty
  | .pos2, true => .empty
  | .pos2, false => .pos1
  | .neg1, true => .empty
  | .neg1, false => .neg2
  | .neg2, true => .neg1
  | .neg2, false => .empty

def sign (s : Bool) : Int := if s then 1 else -1

def wordSum : List Bool → Int
  | [] => 0
  | s::w => sign s + wordSum w

def scan : Buffer → List Bool → Buffer
  | b, [] => b
  | b, s::w => scan (step b s) w

theorem pending_bound (b : Buffer) : pending b ≤ 2 := by cases b <;> decide

theorem step_residue (b : Buffer) (s : Bool) :
  surplus (step b s) % 3 = (surplus b + sign s) % 3 := by
  cases b <;> cases s <;> decide

theorem scan_residue (b : Buffer) (w : List Bool) :
  surplus (scan b w) % 3 = (surplus b + wordSum w) % 3 := by
  induction w generalizing b with
  | nil => simp [scan, wordSum]
  | cons s w ih =>
    rw [scan, ih, wordSum]
    have he := step_residue b s
    omega

theorem empty_iff_residue (b : Buffer) : b = .empty ↔ surplus b % 3 = 0 := by
  cases b <;> decide

theorem balanced_scan (w : List Bool) : scan .empty w = .empty ↔ wordSum w % 3 = 0 := by
  rw [empty_iff_residue, scan_residue]
  simp [surplus]

theorem margin_shift (h s : Int) (hh : h=s+34) :
  100*(h^3-40*h^2+222*h-330) - (h-6)*(h-4)*(h-3) =
  99*s^3+6111*s^2+94362*s+2160 := by
  subst h
  grind

theorem margin_nonnegative (s : Nat) : 0 < 99*s^3+6111*s^2+94362*s+2160 := by omega

theorem mixing_ratio (h : Nat) (hh : 34 ≤ h) :
  12*h ≤ 15*(h-5) ∧ 2*15 ≤ h := by omega

theorem inverse_bound (h : Nat) (hh : 34 ≤ h) : 2*(3+900*(h-1)) ≤ 2000*h := by omega

theorem perturbation_constant : (64:Nat)*36*2000^4*15^128 < 34^116 := by decide

theorem width_constants :
  2*9+3*84 ≤ (300:Nat) ∧
  2*300+3*127 ≤ (1000:Nat) ∧
  2*13*1000+3*2610 ≤ (34000:Nat) ∧
  6*34000+21+6+4*90010+30 < (600000:Nat) := by decide

#print axioms pending_bound
#print axioms step_residue
#print axioms scan_residue
#print axioms empty_iff_residue
#print axioms balanced_scan
#print axioms margin_shift
#print axioms margin_nonnegative
#print axioms mixing_ratio
#print axioms inverse_bound
#print axioms perturbation_constant
#print axioms width_constants
