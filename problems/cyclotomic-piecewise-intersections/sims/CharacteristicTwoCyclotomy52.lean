import Std

/-! Finite/combinatorial certificates for the characteristic-two quadratic law.
The Artin-Schreier, Kummer and Lang-Weil argument is in the accompanying proof;
this file does not claim to formalize those external algebraic theorems. -/
namespace CharacteristicTwoCyclotomy52

def hit {A : Type} (P : A → Prop) [DecidablePred P] (x : A) : Nat :=
  if P x then 1 else 0

theorem pair_upper {A : Type} (P : A → Prop) [DecidablePred P] (τ : A → A)
    (h : ¬ ∃ x, P x ∧ P (τ x)) (x : A) :
    hit P x + hit P (τ x) ≤ 1 := by
  by_cases hx : P x
  · have hy : ¬ P (τ x) := fun hy => h ⟨x, hx, hy⟩
    simp [hit, hx, hy]
  · by_cases hy : P (τ x) <;> simp [hit, hx, hy]

theorem pair_attains_one {A : Type} (P : A → Prop) [DecidablePred P] (τ : A → A)
    (hne : ∃ x, P x) (h : ¬ ∃ x, P x ∧ P (τ x)) :
    ∃ x, hit P x + hit P (τ x) = 1 := by
  obtain ⟨x, hx⟩ := hne
  have hy : ¬ P (τ x) := fun hy => h ⟨x, hx, hy⟩
  exact ⟨x, by simp [hit, hx, hy]⟩

theorem pair_attains_two {A : Type} (P : A → Prop) [DecidablePred P] (τ : A → A)
    (h : ∃ x, P x ∧ P (τ x)) : ∃ x, hit P x + hit P (τ x) = 2 := by
  obtain ⟨x, hx, hy⟩ := h
  exact ⟨x, by simp [hit, hx, hy]⟩

-- Root-count abstraction: n is at most two and two forces compatibility.
theorem contribution_bound (n : Nat) (c : Bool)
    (h : n ≤ 2) (hc : n = 2 → c = true) : n ≤ 1 + c.toNat := by
  cases c <;> simp_all <;> omega

theorem total_bound (l : List (Nat × Bool))
    (h : ∀ p ∈ l, p.1 ≤ 2 ∧ (p.1 = 2 → p.2 = true)) :
    (l.map Prod.fst).sum ≤ l.length + (l.map (fun p => p.2.toNat)).sum := by
  induction l with
  | nil => simp
  | cons p t ih =>
    have hp := h p (by simp)
    have ht := ih (fun q hq => h q (by simp [hq]))
    have hpb := contribution_bound p.1 p.2 hp.1 hp.2
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

-- Literal GF(2^n) arithmetic using a primitive binary polynomial.
def mulAux (q poly : Nat) : Nat → Nat → Nat → Nat
  | 0, _, _ => 0
  | fuel+1, a, b =>
    let a2 := if 2*a ≥ q then (2*a) ^^^ poly else 2*a
    (if b % 2 = 1 then a else 0) ^^^ mulAux q poly fuel a2 (b/2)

def mul (n poly a b : Nat) : Nat := mulAux (2^n) poly n a b

def pow (n poly a : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => mul n poly a (pow n poly a k)

def trAux (n poly : Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | k+1, x => x ^^^ trAux n poly k (mul n poly x x)

def trace (n poly x : Nat) : Nat := trAux n poly n x

-- Exact trace dependency for the three equal-slope/equal-constant pieces
-- with A=(1,2,3) over GF(16), primitive polynomial x^4+x+1.
set_option maxRecDepth 10000
set_option maxHeartbeats 0

theorem trace_parity16 :
    (List.range 16).all (fun x =>
      (trace 4 19 x ^^^ trace 4 19 (mul 4 19 2 x) ^^^
        trace 4 19 (mul 4 19 3 x)) == 0) = true := by decide

def tracePattern (x : Nat) : Nat :=
  4 * trace 4 19 x + 2 * trace 4 19 (mul 4 19 2 x) +
  trace 4 19 (mul 4 19 3 x)

theorem trace_even_uniform16 :
    ((List.range 8).map (fun g =>
      ((List.range 16).filter (fun x => tracePattern x == g)).length)) =
      [4,0,0,4,0,4,4,0] := by decide

-- Direct off-axis root enumeration for f(x)=x^(e+2), m=3, GF(16).
-- This is the literal source intersection count, not the limiting model.
theorem primitive_orbit16 : ((List.range 15).map (pow 4 19 2)).Nodup ∧ pow 4 19 2 15 = 1 := by decide

def rootCount16 (a b : Nat) : Nat :=
  ((List.range 16).filter (fun x => pow 4 19 x 7 == (mul 4 19 a x ^^^ b))).length

def counts16 : List Nat :=
  ((List.range 15).map (·+1)).flatMap (fun a =>
    ((List.range 15).map (·+1)).map (rootCount16 a))

theorem direct_max16 : counts16.all (· ≤ 3) = true := by decide

theorem direct_attains16 : counts16.contains 3 = true := by decide

-- GF(4), m=3, e=1: the exact maximum is one, not the eventual six.
def counts4 : List Nat :=
  [1,2,3].flatMap (fun a => [1,2,3].map (fun b =>
    ((List.range 4).filter (fun x => pow 2 7 x 3 == (mul 2 7 a x ^^^ b))).length))

theorem small_field_exception : counts4.all (· ≤ 1) = true ∧ counts4.contains 1 = true := by decide

#print axioms pair_upper
#print axioms pair_attains_one
#print axioms pair_attains_two
#print axioms contribution_bound
#print axioms total_bound
#print axioms trace_parity16
#print axioms trace_even_uniform16
#print axioms primitive_orbit16
#print axioms direct_max16
#print axioms direct_attains16
#print axioms small_field_exception
end CharacteristicTwoCyclotomy52
