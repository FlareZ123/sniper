import Std

/-! Independent finite certificate for nonterminal excess two at root two.
The analytic convolution/reflection reduction is supplied in the companion manuscript.
The evaluator uses the exact formal coefficient recurrence
  (1-z^L+(1-z)V) B = V,
where L=0 omits the wrap term. Exponents are repeated according to multiplicity.
No native_decide, sorry, or additional axioms. -/
namespace PLRSExcessTwoCritic

def count (V : List Nat) (i : Nat) : Nat := (V.filter (· == i)).length

def admissible (V : List Nat) : Bool :=
  V.all fun i => count V i <= 1 + 2 * count V (i-1)

def coeff (V : List Nat) (L n : Nat) (prev : List Int) : Int :=
  (count V n : Int) + (if L == 0 then 0 else prev[L-1]?.getD 0) +
  V.foldl (fun x a => x + prev[a]?.getD 0 - prev[a-1]?.getD 0) 0

-- The returned index is zero-based. The fuel bounds the number of terms tested.
def negAux (V : List Nat) (L : Nat) : Nat → Nat → List Int → Option Nat
  | 0, _, _ => none
  | fuel+1, n, prev =>
    let x := coeff V L n prev
    if x < 0 then some n else negAux V L fuel (n+1) (x::prev)

def badThrough (V : List Nat) (L stop : Nat) : Option Nat := negAux V L (stop+1) 0 []
def degree (V : List Nat) : Nat := V.getLastD 0

def badUnwrapped (V : List Nat) : Option Nat :=
  badThrough V 0 ((V.length+2)*(degree V+1)-1)

def checkFull (V : List Nat) (m : Nat) : Bool :=
  !admissible V || (badThrough V 0 (m+V.headD 0)).isSome ||
    (badThrough V (m+1) (2*m)).isSome

def checkEnds (t pred : Nat) (W : List Nat) (f : Nat) : Bool :=
  let a := degree W
  if t == 1 then
    (List.range (f+1)).all fun m =>
      m <= a || checkFull (W ++ [m]) m
  else if pred == 2 then
    a+1 > f || checkFull (W ++ [a+1,a+1] ++ List.replicate t (a+2)) (a+2)
  else
    (List.range (f+1)).all fun a' =>
      a' <= a || checkFull (W ++ [a'] ++ List.replicate t (a'+1)) (a'+1)

def search (t pred : Nat) : Nat → List Nat → Bool
  | rem, W =>
    match badUnwrapped W with
    | none => false -- never silently treat an uncertified branch as excluded
    | some f =>
      if f < degree W then true else
      match rem with
      | 0 => checkEnds t pred W f
      | rem'+1 => (List.range (f+1)).all fun a =>
          a < degree W || !admissible (W ++ [a]) || search t pred rem' (W ++ [a])

def gate (t pred kmax : Nat) : Bool :=
  (List.range (kmax+1)).all fun k => k < 2 || search t pred (t+1-pred) [k]

-- Independently replay the full search using dense exact integer coefficients.
-- These seven #guard commands use Lean's evaluator, not kernel theorems.
#guard gate 1 0 11
#guard gate 2 1 11
#guard gate 2 2 11
#guard gate 3 1 12
#guard gate 3 2 12
#guard gate 4 2 14
#guard gate 5 2 15

-- Scalar cores of the nonterminal-excess-two argument.
theorem reflection_cap (v d bm bprev eta : Nat)
    (h₁ : v + d <= 2 + bm + eta) (h₂ : v <= bprev+d)
    (h₃ : bm+bprev+eta <= 3) : v <= 2 := by omega

theorem terminal_cap (v r : Nat) (h₁ : v <= 2) (h₂ : r <= 1+2*v) : r <= 5 := by omega

theorem mass_identity (v E U : Nat) (h₁ : U=v+2) (h₂ : E=U+v) : E=2*v+2 := by omega

theorem first_index_caps (t k : Nat) (ht : 1 <= t ∧ t <= 5)
    (hk : t*(k+1) <= (2*t+2)*(t+2)) :
    (t=1 → k<=11) ∧ (t=2 → k<=11) ∧ (t=3 → k<=12) ∧
    (t=4 → k<=14) ∧ (t=5 → k<=15) := by
  constructor
  · intro h; subst t; omega
  constructor
  · intro h; subst t; omega
  constructor
  · intro h; subst t; omega
  constructor
  · intro h; subst t; omega
  · intro h; subst t; omega

theorem no_mass_two (k : Nat) (hk : 2 <= k) (h : k+1 <= 2) : False := by omega

theorem predecessor_cases (t p : Nat) (ht : 2 <= t ∧ t <= 5)
    (hp : p <= 2) (hd : t <= 1+2*p) :
    (p=1 ∧ (t=2 ∨ t=3)) ∨ (p=2 ∧ (t=2 ∨ t=3 ∨ t=4 ∨ t=5)) := by omega

-- Three unwrapped survivors, evaluated through the literal wrap window.
theorem survivor1 : badThrough [2,3,4,5] 6 10 = some 10 := by decide
theorem survivor2 : badThrough [2,4,6,11] 12 22 = some 16 := by decide
theorem survivor3 : badThrough [3,6,9,12] 13 24 = some 19 := by decide

-- Direct literal PLRS startup (+1 until the homogeneous regime).
-- The reversed history at step n contains h_(n-1),...,h_0.
def hNext (c : List Nat) (n : Nat) (prev : List Int) : Int :=
  if n == 0 then 1 else
  (if n < c.length then 1 else 0) +
    (List.zip c prev).foldl (fun x (a,b) => x + (a : Int)*b) 0

def literalAux (c : List Nat) : Nat → Nat → List Int → List Int → List Int
  | 0, _, _, gaps => gaps.reverse
  | fuel+1, n, prev, gaps =>
    let h := hNext c n prev
    let b := 1 + prev.sum - h
    literalAux c fuel (n+1) (h::prev) (b::gaps)

def literalGaps (c : List Nat) (stop : Nat) : List Int := literalAux c (stop+1) 0 [] []

def rootTwoCoeffs (V : List Nat) (m : Nat) : List Nat :=
  (List.range m).map (fun i => 2*(1+count V i)-(1+count V (i+1))) ++ [2*(1+count V m)]

def literalFirstNegative (c : List Nat) (stop : Nat) : Option Nat :=
  (literalGaps c stop).findIdx? (fun x => x < 0)

-- All three remaining profiles have c_1=1, c_L=4, and nonterminal sum L+1.
-- Source-native direct recurrence checks, not just the gap generating formula.
theorem literal1 : literalFirstNegative (rootTwoCoeffs [2,3,4,5] 5) 10 = some 10 := by decide
theorem literal2 : literalFirstNegative (rootTwoCoeffs [2,4,6,11] 11) 22 = some 16 := by decide
theorem literal3 : literalFirstNegative (rootTwoCoeffs [3,6,9,12] 12) 24 = some 19 := by decide

#print axioms reflection_cap
#print axioms terminal_cap
#print axioms mass_identity
#print axioms first_index_caps
#print axioms no_mass_two
#print axioms predecessor_cases
#print axioms survivor1
#print axioms survivor2
#print axioms survivor3
#print axioms literal1
#print axioms literal2
#print axioms literal3
end PLRSExcessTwoCritic
