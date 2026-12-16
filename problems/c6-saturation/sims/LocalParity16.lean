import Std
import Std.Tactic

namespace LocalParity16

-- false = even (the same bipartition class), true = odd.
def compatible (E : Nat → Nat → Prop) (a : Nat) (p : Bool)
    (b : Nat) (q : Bool) : Prop :=
  (a = b ∧ p ≠ q) ∨ (p = false ∧ q = false ∧ E a b)

def singlePair (E : Nat → Nat → Prop) (a : Nat) (p : Bool)
    (b c : Nat) (q r : Bool) : Prop :=
  compatible E a p b q ∨ compatible E a p c r

def pairPair (E : Nat → Nat → Prop) (a b : Nat) (p q : Bool)
    (c d : Nat) (r s : Bool) : Prop :=
  singlePair E a p c d r s ∨ singlePair E b q c d r s

def doubleDouble (E : Nat → Nat → Prop) (a b : Nat) (p q : Bool)
    (c d : Nat) (r s : Bool) : Prop :=
  pairPair E a b p q c d r s ∧
  pairPair E a b p q c d (!r) (!s) ∧
  pairPair E a b (!p) (!q) c d r s ∧
  pairPair E a b (!p) (!q) c d (!r) (!s)

theorem odd_odd (E : Nat → Nat → Prop) (a b : Nat) :
    ¬ compatible E a true b true := by simp [compatible]

theorem even_even (E : Nat → Nat → Prop) (a b : Nat) :
    compatible E a false b false ↔ E a b := by simp [compatible]

theorem odd_even (E : Nat → Nat → Prop) (a b : Nat) :
    compatible E a true b false ↔ a = b := by simp [compatible]

theorem even_odd (E : Nat → Nat → Prop) (a b : Nat) :
    compatible E a false b true ↔ a = b := by simp [compatible]

-- A double with two opposite old parities can use either orientation.
theorem oppositeDouble_overlap (E : Nat → Nat → Prop)
    (hirr : ∀ a, ¬ E a a) (a b c d : Nat)
    (hab : a ≠ b) (hcd : c ≠ d)
    (h : doubleDouble E a b false true c d false true) :
    a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d := by
  simp [doubleDouble, pairPair, singlePair, compatible] at h
  obtain ⟨h1,h2,h3,h4⟩ := h
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h'; subst c; simp_all
  · intro h'; subst d; simp_all [Ne.symm]
  · intro h'; subst c; simp_all
  · intro h'; subst d; simp_all

theorem oppositeDouble_crossEdges (E : Nat → Nat → Prop)
    (hirr : ∀ a, ¬ E a a) (a b c d : Nat)
    (hab : a ≠ b) (hcd : c ≠ d)
    (h : doubleDouble E a b false true c d false true) :
    E a c ∧ E a d ∧ E b c ∧ E b d := by
  have ⟨h1,h2,h3,h4⟩ := oppositeDouble_overlap E hirr a b c d hab hcd h
  simp [doubleDouble, pairPair, singlePair, compatible, h1,h2,h3,h4] at h
  simpa using h

theorem single_oppositeDouble (E : Nat → Nat → Prop)
    (hirr : ∀ a, ¬ E a a) (a b c : Nat) (hbc : b ≠ c)
    (h₁ : singlePair E a false b c false true)
    (h₂ : singlePair E a false b c true false) :
    a ≠ b ∧ a ≠ c ∧ E a b ∧ E a c := by
  simp [singlePair, compatible] at h₁ h₂
  have hab : a ≠ b := by intro h; subst b; simp_all
  have hac : a ≠ c := by intro h; subst c; simp_all
  exact ⟨hab,hac,by simpa [hac] using h₁,by simpa [hab] using h₂⟩

theorem sameDouble_noSameDouble (E : Nat → Nat → Prop) (a b c d : Nat) :
    ¬ doubleDouble E a b false false c d false false := by
  simp [doubleDouble, pairPair, singlePair, compatible]

theorem single_sameDouble (E : Nat → Nat → Prop)
    (hirr : ∀ a, ¬ E a a) (a b c : Nat)
    (hbcE : ¬ E b c) (hcbE : ¬ E c b)
    (h₁ : singlePair E a false b c false false)
    (h₂ : singlePair E a false b c true true) : False := by
  simp [singlePair, compatible] at h₁ h₂
  rcases h₂ with h | h <;> subst a <;> simp_all

theorem sameDouble_oppositeDouble (E : Nat → Nat → Prop)
    (a b c d : Nat) (hab : a ≠ b) (hcd : c ≠ d)
    (h : doubleDouble E a b false false c d false true) :
    (c = a ∧ d = b) ∨ (c = b ∧ d = a) := by
  simp [doubleDouble, pairPair, singlePair, compatible] at h
  obtain ⟨_,_,h₃,h₄⟩ := h
  rcases h₃ with h₃ | h₃ <;> rcases h₄ with h₄ | h₄ <;> simp_all

-- Arithmetic after the incidence count. R0 is the rank of the root base,
-- k is the number of minimum-increment pieces, and W is the far count.
theorem singleRoot_bound (W R M R0 k : Nat)
    (hRank : W + R0 ≤ R + k + 1)
    (hBad : k ≤ M + 2) : W ≤ R + M + 3 := by omega

theorem doubleRoot_bound (W R M R0 k : Nat)
    (hRank : W + R0 ≤ R + k + 2)
    (hBad : k ≤ M + R0 + 1) : W ≤ R + M + 3 := by omega

theorem clique_charge (t v m p : Nat)
    (ht : 3 ≤ t) (hvt : t ≤ v) (hp : p ≤ v)
    (hedges : t*(t-1) + 2*(v-t) ≤ 2*m) :
    t + p ≤ 2*m := by
  have h : t*t ≥ 3*t := by
    have := Nat.mul_le_mul_right t ht
    simpa [Nat.mul_comm] using this
  have h2 : t*(t-1) + t = t*t := by
    have hpred : (t-1).succ = t := by omega
    rw [← Nat.mul_succ, hpred]
  omega

theorem zeroGroup (v m p : Nat)
    (hv : 2 ≤ v) (hm : v ≤ m+1) (hp : p ≤ v)
    (hzero : 2*m = p) : v=2 ∧ m=1 ∧ p=2 := by omega

theorem negative_needs_bad (fGood fBad rho rBad EJ EM : Nat)
    (hGood : fGood + rBad ≤ rho + EM + 3)
    (hNeg : rho + EJ + EM ≤ fGood + fBad) :
    EJ + rBad ≤ fBad + 3 := by omega

theorem all_local_bipartite_nonnegative (f rho EJ EM : Nat)
    (hFar : f ≤ rho + EM + 3) (hExcess : 4 ≤ EJ) :
    f + 1 ≤ rho + EJ + EM := by omega

#print axioms odd_odd
#print axioms even_even
#print axioms odd_even
#print axioms even_odd
#print axioms oppositeDouble_overlap
#print axioms oppositeDouble_crossEdges
#print axioms single_oppositeDouble
#print axioms sameDouble_noSameDouble
#print axioms single_sameDouble
#print axioms sameDouble_oppositeDouble
#print axioms singleRoot_bound
#print axioms doubleRoot_bound
#print axioms clique_charge
#print axioms zeroGroup
#print axioms negative_needs_bad
#print axioms all_local_bipartite_nonnegative

end LocalParity16
