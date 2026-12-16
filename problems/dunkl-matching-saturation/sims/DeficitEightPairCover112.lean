import Std

namespace DeficitEightPairCover112

def choose2 (n : Nat) : Nat := n * (n - 1) / 2

def blockSize (c : Nat) : Nat := if c = 0 then 0 else 8 + c

def lower (q w : Nat) : Nat := (q - 1 - w + 7) / 8

def dominant (q w j : Nat) : Bool :=
  decide (8 * lower q w + w + 1 < q + lower q w + j - 1)
-- Equivalently h+j-1 > 8h+w-(q-1) when 8h+w>=q-1.
-- The displayed Bool uses the unsaturated additive comparison, valid
-- whenever q>=1 and h+j>=1.

def req (q a b i : Nat) : Nat :=
  (q+i-a-b) * lower q 0 + (a-i) * lower q (a-1) +
  (b-i) * lower q (b-1) + i * lower q (a-1+(b-1))

def dom (q a b i : Nat) : Nat :=
  (if dominant q 0 0 then q+i-a-b else 0) +
  (if dominant q (a-1) 1 then a-i else 0) +
  (if dominant q (b-1) 1 then b-i else 0) +
  (if dominant q (a-1+(b-1)) 2 then i else 0)

def check (p e u c1 c2 i : Nat) : Prop :=
  let q := p+16+e
  let a := blockSize c1
  let b := blockSize c2
  let s := p-u-c1-c2
  let t := s + (if c1=0 then 0 else 1) + (if c2=0 then 0 else 1)
  u+c1+c2 ≤ p →
  choose2 q ≤ 36*s+choose2 a+choose2 b →
  i ≤ a → i ≤ b → a+b ≤ q+i →
  9*s < req q a b i ∨ t+1+(9*s-req q a b i) < dom q a b i

instance (p e u c1 c2 i : Nat) : Decidable (check p e u c1 c2 i) := by
  unfold check
  infer_instance

theorem noSlackThree : ∀ p : Fin 56, 36*p.val < choose2 (p.val+19) := by decide

theorem slackOneRange : ∀ p : Fin 56,
    choose2 (p.val+17) ≤ 36*p.val →
    10 ≤ p.val ∧ p.val ≤ 29 ∧ 36*p.val ≤ choose2 (p.val+17)+54 := by decide

theorem slackTwoRange : ∀ p : Fin 56,
    choose2 (p.val+18) ≤ 36*p.val →
    13 ≤ p.val ∧ p.val ≤ 24 ∧ 36*p.val ≤ choose2 (p.val+18)+18 := by decide

theorem nonSingletonLoss : ∀ c : Fin 30, 2 ≤ c.val →
    (c.val=2 ∧ 36*c.val=choose2 (8+c.val)+27) ∨
    (c.val=3 ∧ 36*c.val=choose2 (8+c.val)+53) ∨
    (4 ≤ c.val ∧ choose2 (8+c.val)+54 < 36*c.val) := by decide

-- All 84 cost/membership possibilities (invalid antecedents are vacuous).
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem singletonCases : ∀ p : Fin 56, ∀ e : Fin 2, ∀ u : Fin 2,
    check p.val (e.val+1) u.val 0 0 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem oneDouble : ∀ p : Fin 56, ∀ e : Fin 2, ∀ u : Fin 2,
    check p.val (e.val+1) u.val 2 0 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem oneTriple : ∀ p : Fin 56, ∀ e : Fin 2, ∀ u : Fin 2,
    check p.val (e.val+1) u.val 3 0 0 := by decide

set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
theorem twoDoubles : ∀ p : Fin 56, ∀ e : Fin 2, ∀ u : Fin 2, ∀ i : Fin 11,
    check p.val (e.val+1) u.val 2 2 i.val := by decide

#print axioms noSlackThree
#print axioms slackOneRange
#print axioms slackTwoRange
#print axioms nonSingletonLoss
#print axioms singletonCases
#print axioms oneDouble
#print axioms oneTriple
#print axioms twoDoubles
end DeficitEightPairCover112
