import Std

/-! Independent finite field and norm core for the AU(3,7), width-eight
reducible-bottom-pencil exclusion. The dimension/duality reductions,
first-stage exhaustive C++ census, and subspace incidence proof are analytic
or external, not claims about the scope of these Lean declarations. -/
namespace QuotientNorm89
set_option maxRecDepth 10000
set_option maxHeartbeats 0
abbrev K := Fin 16

def add (a b : K) : K := Fin.ofNat 16 (Nat.xor a.val b.val)
def xt (a : K) : K := Fin.ofNat 16 (Nat.xor (a.val * 2) (if a.val.testBit 3 then 19 else 0))
def mul (a b : K) : K :=
  let a1 := xt a
  let a2 := xt a1
  let a3 := xt a2
  add (add (if b.val.testBit 0 then a else 0) (if b.val.testBit 1 then a1 else 0))
    (add (if b.val.testBit 2 then a2 else 0) (if b.val.testBit 3 then a3 else 0))
def pow (a : K) : Nat → K
  | 0 => 1
  | n+1 => mul a (pow a n)
def norm (a : K) : K := pow a 5

def elems : List K := (List.range 16).map (Fin.ofNat 16)
def circle (n : K) : List K := elems.filter (fun a => norm a == n)
def subsetXor (xs : List K) (m : Nat) : K :=
  ((List.range xs.length).foldl (fun s i => if m.testBit i then add s (xs[i]?.getD 0) else s) 0)

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem field_laws :
  (∀ a b c : K, mul (mul a b) c = mul a (mul b c)) ∧
  (∀ a b c : K, mul a (add b c) = add (mul a b) (mul a c)) ∧
  (∀ a b : K, mul a b = mul b a) ∧
  (∀ a : K, mul a 1 = a ∧ mul a 0 = 0 ∧ (a ≠ 0 → pow a 15 = 1)) := by decide

theorem norm_classes : circle 1 = [1,8,10,12,15] ∧
    (circle 6).length = 5 ∧ (circle 7).length = 5 ∧ circle 0 = [0] := by decide

theorem circle_circuit : ∀ n : K, n = 1 ∨ n = 6 ∨ n = 7 →
  (circle n).length = 5 ∧ subsetXor (circle n) 31 = 0 ∧
  (∀ m : Fin 32, m ≠ 0 → m ≠ 31 → subsetXor (circle n) m.val ≠ 0) := by decide

def ratioFactor (t : K) : K := mul (add 1 (pow t 7)) (pow (add 1 t) 14)
def factors : List K := (elems.filter (fun t => t != 0 && t != 1)).map (fun t => norm (ratioFactor t))
theorem ratio_factor_counts : factors.count 1 = 2 ∧ factors.count 6 = 6 ∧ factors.count 7 = 6 := by decide

theorem sixth_power_fibres : ∀ h : K,
  ((elems.filter (fun x => x != 0 && pow x 6 == h)).length = if norm h = 1 then 3 else 0) := by decide

-- Coordinate bridge: basis (1,g,g²,g³) in the author's output coordinates,
-- where g is represented by 4 and satisfies g⁴=g+1.
def coord (x : K) : K := (List.range 4).foldl
  (fun s i => if x.val.testBit i then add s (([1,4,7,15] : List K)[i]?.getD 0) else s) 0
def ev (m : Nat) (x : K) : K := (List.range 4).foldl
  (fun s i => if x.val.testBit i then add s (Fin.ofNat 16 (m / 2^(4*i))) else s) 0

theorem multiplication_bridge : ∀ x : K,
    ev 4699 (coord x) = coord (mul 10 x) ∧
    ev 9189 (coord x) = coord (mul 3 x) ∧
    ev 19506 (coord x) = coord (mul 7 x) ∧
    ev 55880 (coord x) = coord (mul 12 x) ∧
    ev 42948 (coord x) = coord (mul 2 x) := by decide

def moment (j : Nat) : K :=
  add (add 1 (mul 12 (pow 10 (2^j)))) (add (mul 2 (pow 3 (2^j))) (mul 7 (pow 7 (2^j))))
theorem linearized_moments : moment 0 = 0 ∧ moment 1 = 0 ∧ moment 2 = 12 ∧ moment 3 = 0 := by decide

-- Algebraic endgame: if s=r1+r2, the sum of the five norm-one elements
-- and the two Fano identities imply (1+s)^2=s and norm(1+s)=1.
-- These two conditions are incompatible, without enumerating top pencils.
theorem fano_scalar_obstruction : ∀ s : K, mul (add 1 s) (add 1 s) = s → norm (add 1 s) ≠ 1 := by decide

-- Direct independent formulation of the five-graph obstruction.  The list
-- contains exactly the four norm-one elements other than 1.
def Hstar : List K := (circle 1).filter (fun x => x != 1)
def fanoCondition (r1 r2 r3 r4 : K) : Bool :=
  let s := add r1 r2
  (mul (add 1 s) r3 == r1) && (mul (add 1 s) r4 == add r1 s)
def allFanoTests : Bool := Hstar.all (fun r1 => (Hstar.erase r1).all (fun r2 =>
  ((Hstar.erase r1).erase r2).all (fun r3 =>
  (((Hstar.erase r1).erase r2).erase r3).all (fun r4 => ! fanoCondition r1 r2 r3 r4))))
theorem fano_exact : allFanoTests = true := by decide

-- Numeric cases in the analytic good-four-space proof.
theorem moment_budget_cases :
  (∀ s t : Fin 16, s.val+t.val=15-7 → s.val ≤ 4 → ¬ s.val+3*t.val ≤ 15) ∧
  (∀ s t : Fin 16, s.val+t.val=15-3 → s.val ≤ 9 → ¬ s.val+3*t.val ≤ 15) ∧
  (∀ s t : Fin 16, s.val+t.val=15-4 → s.val ≤ 8 → ¬ s.val+3*t.val ≤ 15) ∧
  (∀ s t : Fin 16, s.val+t.val=15-6 → s.val ≤ 5 → ¬ s.val+3*t.val ≤ 15) ∧
  (∀ s t : Fin 16, s.val+t.val=15-8 → s.val ≤ 3 → s.val+3*t.val ≤ 15 → s.val=3 ∧ t.val=4) := by decide

#print axioms field_laws
#print axioms norm_classes
#print axioms circle_circuit
#print axioms ratio_factor_counts
#print axioms sixth_power_fibres
#print axioms multiplication_bridge
#print axioms linearized_moments
#print axioms fano_scalar_obstruction
#print axioms fano_exact
#print axioms moment_budget_cases
end QuotientNorm89
