import Std

namespace RelativeSidon15
set_option maxRecDepth 20000
set_option maxHeartbeats 0

-- Exact polynomial multiplication in the binary quotient x^15+x+1.
def step (a : Nat) : Nat :=
  let t := a <<< 1
  if t &&& 32768 != 0 then t ^^^ 32771 else t

def mulLoop : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | n+1, a, b, acc => mulLoop n (step a) (b >>> 1)
      (if b &&& 1 != 0 then acc ^^^ a else acc)

def mul (a b : Nat) : Nat := mulLoop 15 a b 0

def powLoop : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, acc => acc
  | n+1, a, b, acc => powLoop n (mul a a) (b >>> 1)
      (if b &&& 1 != 0 then mul acc a else acc)

def pow (a n : Nat) : Nat := powLoop 15 a n 1

-- If the quotient multiplication is used, these identities imply that x
-- has exact multiplicative order 32767 = 7*31*151. Its powers exhaust the
-- 32767 nonzero residue vectors, hence the quotient is a field.
theorem primitiveCertificate :
    32767 = 7*31*151 ∧ pow 2 32767 = 1 ∧
    pow 2 (32767/7) ≠ 1 ∧ pow 2 (32767/31) ≠ 1 ∧
    pow 2 (32767/151) ≠ 1 := by decide

def gauss (q n : Nat) : Nat → Nat
  | k => ((List.range k).foldl (fun a i => a * (q^(n-i)-1)) 1) /
      ((List.range k).foldl (fun a i => a * (q^(k-i)-1)) 1)

theorem censusCounts :
    gauss 2 10 5 = 109221651 ∧ gauss 2 5 2 = 155 ∧
    (109221651-33)/31+33 = 3523311 ∧
    31 * 3523278 + 33 = 109221651 := by decide

-- A binary quotient line is represented by its sole nonzero point.
-- The three possible nonzero combinations of two independent points are
-- precisely a, b, a+b. This is the finite coverage underlying the pair filter.
def combination (add : α → α → α) (zero a b : α) (u v : Bool) : α :=
  match u,v with
  | false,false => zero
  | true,false => a
  | false,true => b
  | true,true => add a b

theorem pairFilter {α : Type} (add : α → α → α) (zero a b : α)
    (good : α → Prop) :
    (∀ u v : Bool, (u = true ∨ v = true) →
       good (combination add zero a b u v)) ↔
    (good a ∧ good b ∧ good (add a b)) := by
  constructor
  · intro h
    exact ⟨h true false (Or.inl rfl), h false true (Or.inr rfl),
      h true true (Or.inl rfl)⟩
  · intro h u v hv
    cases u <;> cases v <;> simp [combination] at *
    · exact h.2.1
    · exact h.1
    · exact h.2.2

-- In the equality case the quadratic evaluation space and field dimension
-- agree, so a surjective linear map has zero kernel.
theorem quadraticEquality (r k : Nat) (h : r = 15) (hd : r+k = 5*6/2) : k = 0 := by omega

-- If there were two independent annihilators of AB, their two 5-spaces
-- would intersect in dimension at least two inside an 8-space, contradicting
-- Sidon intersection <=1. This is the numerical dimension step.
theorem codimOne (i s : Nat) (hi : i ≤ 1) (hs : s ≤ 8)
    (h : s+i = 5+5) : False := by omega

-- A binary 5-space has 31 nonzero vectors; the ordered-pair triples within
-- every plane yield exactly six distinct pairs, and the 155 count follows.
theorem binaryPlanes : (31*30)/6 = 155 ∧ (2^10:Nat)-1=1023 := by decide

#print axioms primitiveCertificate
#print axioms censusCounts
#print axioms pairFilter
#print axioms quadraticEquality
#print axioms codimOne
#print axioms binaryPlanes
end RelativeSidon15
