import Std

namespace SquareFive92

/-- The four allowed quadratic monomials, in zero-based coordinates. -/
def PairOK (a b : Nat) : Prop :=
  (a = 0 ∧ b = 0) ∨ (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) ∨
  (a = 1 ∧ b = 1) ∨ (a = 0 ∧ b = 2) ∨ (a = 2 ∧ b = 0)

instance (a b : Nat) : Decidable (PairOK a b) := by unfold PairOK; infer_instance

def TripleOK (a b c : Nat) : Prop := PairOK a b ∧ PairOK a c ∧ PairOK b c
instance (a b c : Nat) : Decidable (TripleOK a b c) := by unfold TripleOK; infer_instance

theorem pair_swap (a b : Nat) : PairOK a b ↔ PairOK b a := by
  unfold PairOK; omega

theorem triple_swap12 (a b c : Nat) : TripleOK a b c ↔ TripleOK b a c := by
  unfold TripleOK; rw [pair_swap a b]; exact ⟨fun h => ⟨h.1,h.2.2,h.2.1⟩, fun h => ⟨h.1,h.2.2,h.2.1⟩⟩

theorem triple_swap23 (a b c : Nat) : TripleOK a b c ↔ TripleOK a c b := by
  unfold TripleOK; rw [pair_swap b c]; exact ⟨fun h => ⟨h.2.1,h.1,h.2.2⟩, fun h => ⟨h.2.1,h.1,h.2.2⟩⟩

theorem sorted_support (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c)
    (h : TripleOK a b c) :
    (a = 0 ∧ b = 0 ∧ c = 0) ∨ (a = 0 ∧ b = 0 ∧ c = 1) ∨
    (a = 0 ∧ b = 1 ∧ c = 1) ∨ (a = 1 ∧ b = 1 ∧ c = 1) ∨
    (a = 0 ∧ b = 0 ∧ c = 2) := by
  unfold TripleOK PairOK at h
  omega

abbrev Tensor := Nat → Nat → Nat → Fin 3

def Symmetric (t : Tensor) : Prop :=
  (∀ a b c, t a b c = t b a c) ∧ (∀ a b c, t a b c = t a c b)

def Supported (t : Tensor) : Prop := ∀ a b c, ¬ TripleOK a b c → t a b c = 0

/-- All symmetric supported tensors are determined by the five sorted entries. -/
theorem tensor_determined (t u : Tensor) (ht : Symmetric t) (hu : Symmetric u)
    (st : Supported t) (su : Supported u)
    (e0 : t 0 0 0 = u 0 0 0) (e1 : t 0 0 1 = u 0 0 1)
    (e2 : t 0 1 1 = u 0 1 1) (e3 : t 1 1 1 = u 1 1 1)
    (e4 : t 0 0 2 = u 0 0 2) : t = u := by
  have sorted (a b c : Nat) (hab : a ≤ b) (hbc : b ≤ c) : t a b c = u a b c := by
    by_cases h : TripleOK a b c
    · rcases sorted_support a b c hab hbc h with h | h | h | h | h
      all_goals rcases h with ⟨rfl,rfl,rfl⟩
      all_goals assumption
    · rw [st a b c h, su a b c h]
  funext a b c
  by_cases hab : a ≤ b
  · by_cases hbc : b ≤ c
    · exact sorted a b c hab hbc
    · by_cases hac : a ≤ c
      · rw [ht.2 a b c, hu.2 a b c]
        exact sorted a c b hac (by omega)
      · rw [ht.2 a b c, hu.2 a b c, ht.1 a c b, hu.1 a c b]
        exact sorted c a b (by omega) hab
  · by_cases hac : a ≤ c
    · rw [ht.1 a b c, hu.1 a b c]
      exact sorted b a c (by omega) hac
    · by_cases hbc : b ≤ c
      · rw [ht.1 a b c, hu.1 a b c, ht.2 b a c, hu.2 b a c]
        exact sorted b c a hbc (by omega)
      · rw [ht.1 a b c, hu.1 a b c, ht.2 b a c, hu.2 b a c, ht.1 b c a, hu.1 b c a]
        exact sorted c b a (by omega) (by omega)

/-- Base-four weights distinguish the five multisets. -/
def weight (a : Nat) : Nat := if a = 0 then 1 else if a = 1 then 4 else 16

def expand (q0 q1 q2 q3 q4 : Fin 3) : Tensor := fun a b c =>
  if TripleOK a b c then
    let n := weight a + weight b + weight c
    if n = 3 then q0 else if n = 6 then q1 else if n = 9 then q2
    else if n = 12 then q3 else q4
  else 0

theorem expand_symmetric (q0 q1 q2 q3 q4 : Fin 3) :
    Symmetric (expand q0 q1 q2 q3 q4) := by
  constructor
  · intro a b c
    have h : weight a + weight b + weight c = weight b + weight a + weight c := by omega
    simp only [expand, triple_swap12 a b c, h]
  · intro a b c
    have h : weight a + weight b + weight c = weight a + weight c + weight b := by omega
    simp only [expand, triple_swap23 a b c, h]

theorem expand_supported (q0 q1 q2 q3 q4 : Fin 3) :
    Supported (expand q0 q1 q2 q3 q4) := by
  intro a b c h; simp [expand, h]

theorem expand_entries (q0 q1 q2 q3 q4 : Fin 3) :
    expand q0 q1 q2 q3 q4 0 0 0 = q0 ∧
    expand q0 q1 q2 q3 q4 0 0 1 = q1 ∧
    expand q0 q1 q2 q3 q4 0 1 1 = q2 ∧
    expand q0 q1 q2 q3 q4 1 1 1 = q3 ∧
    expand q0 q1 q2 q3 q4 0 0 2 = q4 := by
  simp [expand, TripleOK, PairOK, weight]

theorem tensor_parametrized (t : Tensor) (ht : Symmetric t) (st : Supported t) :
    t = expand (t 0 0 0) (t 0 0 1) (t 0 1 1) (t 1 1 1) (t 0 0 2) := by
  let q0 := t 0 0 0
  let q1 := t 0 0 1
  let q2 := t 0 1 1
  let q3 := t 1 1 1
  let q4 := t 0 0 2
  have e := expand_entries q0 q1 q2 q3 q4
  exact tensor_determined t _ ht (expand_symmetric q0 q1 q2 q3 q4) st
    (expand_supported q0 q1 q2 q3 q4) e.1.symm e.2.1.symm e.2.2.1.symm
    e.2.2.2.1.symm e.2.2.2.2.symm

/-- Correct incidence: q is included in n, and high nonroots have triple capacity. -/
theorem incidence (m n q : Nat) (hq : q ≤ n)
    (h : 4*m ≤ 9*(n-q)+27*q) : 4*m ≤ 9*n+18*q := by omega

theorem margin_1_9 (N h m l n q : Nat) (hp : h+m+l+n=N)
    (hc : 4*m≤9*n+18*q) (hb : 9*(h+q)≤N) :
    39*(9*h+3*m+l)≤111*N := by omega

theorem margin_7_81 (N h m l n q : Nat) (hp : h+m+l+n=N)
    (hc : 4*m≤9*n+18*q) (hb : 81*(h+q)≤7*N) :
    351*(9*h+3*m+l)≤939*N := by omega

theorem margin_1_27 (N h m l n q : Nat) (hp : h+m+l+n=N)
    (hc : 4*m≤9*n+18*q) (hb : 27*(h+q)≤N) :
    9*(9*h+3*m+l)≤21*N := by omega

theorem margin_1_81 (N h m l n q : Nat) (hp : h+m+l+n=N)
    (hc : 4*m≤9*n+18*q) (hb : 81*(h+q)≤N) :
    351*(9*h+3*m+l)≤759*N := by omega

/-- A cleared exponent identity, in natural numbers, avoiding division. -/
theorem exponent_balance (k a b : Nat) (ha : 2*a=k*(k+1))
    (hb : 2*b+k=k*k) : a+b=k*k := by
  rw [Nat.mul_add, Nat.mul_one] at ha
  omega

#print axioms sorted_support
#print axioms tensor_determined
#print axioms tensor_parametrized
#print axioms expand_entries
#print axioms incidence
#print axioms margin_1_9
#print axioms margin_7_81
#print axioms margin_1_27
#print axioms margin_1_81
#print axioms exponent_balance
end SquareFive92
