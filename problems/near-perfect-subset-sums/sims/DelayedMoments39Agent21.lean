import Std
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-! Finite first-order rank certificate for the delayed characteristic-11 lift.
The mathematical model of the group-ring moments is in the accompanying proof.
No native_decide or extra axiom is used. -/
namespace DelayedMoments39Agent21

-- Encode a + b*i as a+11*b, i^2=-1, 0<=a,b<11.
def fadd (a b : Nat) : Nat := ((a%11+b%11)%11) + 11*((a/11+b/11)%11)
def fneg (a : Nat) : Nat := ((11-a%11)%11) + 11*((11-a/11)%11)
def fsub (a b : Nat) : Nat := fadd a (fneg b)
def fmul (a b : Nat) : Nat :=
  ((a%11*(b%11)+121-a/11*(b/11))%11) +
  11*((a%11*(b/11)+a/11*(b%11))%11)
def fpow (a : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => fmul a (fpow a k)

def root : Nat := 81 -- 4 - 4*i = 4+7*i

def phase (s : Nat) : Nat := fpow root s

def total (s : Nat) : Nat := [24,16,23,15][s%4]!
def low (s : Nat) : Nat := [11,7,11,7][s%4]!
def high (pat s : Nat) : Nat := low s + (pat / 2^s)%2

def count (pat s : Nat) : Nat :=
  if s<4 then total s-high pat s else high pat (s-4)
def excess (pat s : Nat) : Nat := count pat s - (if s%2=0 then 11 else 0)

-- F0(z)=(1-z^44) Q(z), deg Q=34. At degree 39,
-- F0 U_s = Q - Q/(1+a_s*z). Thus coefficient equals
-- -(-a_s)^39 Q(-a_s^(-1)). The inverse phase is a_(8-s).
def rankColumn (pat s : Nat) : Nat :=
  fmul (fneg (fpow (fneg (phase s)) 39))
    ((List.range 8).foldl (fun c t =>
       fmul c (fpow (fsub 1 (phase ((t+8-s)%8))) (excess pat t))) 1)

def det (a b : Nat) : Nat := (a%11*(b/11)+121-b%11*(a/11))%11

-- These are closed arithmetic properties, independent of any C44 profile.
theorem rootValues : (List.range 8).map phase = [1,81,11,48,10,51,110,84] := by decide
-- The exact field encoding is part of the certificate.
theorem rootOrder : fpow root 4 = 10 ∧ fpow root 8 = 1 := by decide

theorem irreducible : ∀ a : Fin 11, (a.val*a.val+1)%11 ≠ 0 := by decide

def zeroEven (pat : Nat) : List Nat :=
  (List.range 8).filter (fun s => s%2=0 && count pat s == 11)

def scalarCheck (pat : Nat) : Bool :=
  ((List.range 8).map (count pat)).sum == 78 &&
  ((List.range 8).map (excess pat)).sum == 34 &&
  ((List.range 8).filter (fun s => s%2=0)).all (fun s => 11≤count pat s) &&
  ((List.range 8).filter (fun s => s%2=0)).foldl (fun a s => a+count pat s) 0 == 47 &&
  (List.range 8).all (fun s => (rankColumn pat s == 0) == !(zeroEven pat).contains s) &&
  (match zeroEven pat with
   | [s] => rankColumn pat s != 0
   | [s,t] => det (rankColumn pat s) (rankColumn pat t) != 0
   | _ => false)

theorem scalarRankAll : (List.range 16).all scalarCheck = true := by decide

-- Pure kernel direct linear cancellation, with 11^2 cases per pattern.
-- Separate table per pattern keeps kernel reduction small.
def rankTest (pat : Nat) : Bool :=
  match zeroEven pat with
  | [s] => (List.range 11).all (fun x => (fmul x (rankColumn pat s) == 0) == (x == 0))
  | [s,t] => (List.range 11).all (fun x => (List.range 11).all (fun y =>
       (fadd (fmul x (rankColumn pat s)) (fmul y (rankColumn pat t)) == 0) == (x == 0 && y == 0)))
  | _ => false

theorem scalarRankTest : (List.range 16).all rankTest = true := by decide

-- The two-order delay needs only the indicated support bounds. This theorem
-- applies over any coefficient type, independent of the particular field.
theorem delayTerm {R : Type} (zero : R) (mul : R → R → R)
    (E O : Nat → Nat → R)
    (he : ∀ j d, j ≤ 1 → 3 < d → E j d = zero)
    (ho : ∀ j d, 31 < d → O j d = zero)
    (hzl : ∀ x, mul zero x = zero) (hzr : ∀ x, mul x zero = zero)
    (j k d : Nat) (hj : j ≤ 1) (hd : d ≤ 39) :
    mul (E j d) (O k (39-d)) = zero := by
  by_cases h : d ≤ 3
  · rw [ho k (39-d) (by omega), hzr]
  · rw [he j d hj (by omega), hzl]

-- The partial-fraction numerator identity over integers, hence also modulo 11.
-- In a field one may divide by the nonzero a_t-a_s and the two linear factors.
theorem partialFractionNumerator (a b z : Int) :
    b*(1+a*z)-a*(1+b*z) = b-a := by grind

#print axioms rootOrder
#print axioms irreducible
#print axioms scalarRankAll
#print axioms scalarRankTest
#print axioms delayTerm
#print axioms partialFractionNumerator
end DelayedMoments39Agent21
