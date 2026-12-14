import Std

/-!
Arithmetic certificates for the degree-37 and degree-43 connectivity
companions. AtomArithmetic contains only explicit numerical consequences
of the graph/atom reduction. The finite alternatives do not assume any
graph-theoretic exclusions. The complement common-neighbor identities
and their arithmetic consequences are recorded separately.

This file does not assert the graph atom reduction, edge transitivity,
dense-pair regularity, or the clique-atom obstruction. Those are proved
in the accompanying manuscript, not hidden in a numerical checker.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 8000000

namespace PrimeDegree115

def AtomArithmetic (d k a m r : Nat) : Prop :=
  2 ≤ a ∧
  2 ≤ m ∧
  k = m * a ∧
  1 ≤ r ∧
  r ≤ a - 1 ∧
  d - k ≤ r ∧
  m ∣ a * (d - r) ∧
  2 ∣ a * r

def Alternatives37 (a m r : Nat) : Prop :=
  (a = 14 ∧ m = 2 ∧ 9 ≤ r ∧ r ≤ 13) ∨
  (a = 10 ∧ m = 3 ∧ r = 7)

def Alternatives43 (a m r : Nat) : Prop :=
  a = 16 ∧ m = 2 ∧ 11 ≤ r ∧ r ≤ 15

/-- Exhaustive finite arithmetic, with ordinary kernel reduction. -/
private theorem finite37 :
    ∀ a m r : Fin 16,
      AtomArithmetic 37 (m.val * a.val) a.val m.val r.val →
      27 ≤ m.val * a.val →
      m.val * a.val ≤ 31 →
      Alternatives37 a.val m.val r.val := by
  unfold AtomArithmetic Alternatives37
  decide

private theorem finite43 :
    ∀ a m r : Fin 17,
      AtomArithmetic 43 (m.val * a.val) a.val m.val r.val →
      31 ≤ m.val * a.val →
      m.val * a.val ≤ 32 →
      Alternatives43 a.val m.val r.val := by
  unfold AtomArithmetic Alternatives43
  decide

/-- All possible atom parameter triples below the proposed degree-37 minimum. -/
theorem atom_alternatives37 (k a m r : Nat)
    (h : AtomArithmetic 37 k a m r)
    (hklo : 27 ≤ k) (hkhi : k ≤ 31) :
    Alternatives37 a m r := by
  rcases h with ⟨ha, hm, hk, hr, hra, hdr, hdiv, heven⟩
  subst k
  have haBound : a < 16 := by
    have hh : 2 * a ≤ m * a := Nat.mul_le_mul_right a hm
    omega
  have hmBound : m < 16 := by
    have hh : m * 2 ≤ m * a := Nat.mul_le_mul_left m ha
    omega
  have hrBound : r < 16 := by omega
  exact finite37 ⟨a, haBound⟩ ⟨m, hmBound⟩ ⟨r, hrBound⟩
    ⟨ha, hm, rfl, hr, hra, hdr, hdiv, heven⟩ hklo hkhi

/-- All possible atom parameter triples below the proposed degree-43 minimum. -/
theorem atom_alternatives43 (k a m r : Nat)
    (h : AtomArithmetic 43 k a m r)
    (hklo : 31 ≤ k) (hkhi : k ≤ 32) :
    Alternatives43 a m r := by
  rcases h with ⟨ha, hm, hk, hr, hra, hdr, hdiv, heven⟩
  subst k
  have haBound : a < 17 := by
    have hh : 2 * a ≤ m * a := Nat.mul_le_mul_right a hm
    omega
  have hmBound : m < 17 := by
    have hh : m * 2 ≤ m * a := Nat.mul_le_mul_left m ha
    omega
  have hrBound : r < 17 := by omega
  exact finite43 ⟨a, haBound⟩ ⟨m, hmBound⟩ ⟨r, hrBound⟩
    ⟨ha, hm, rfl, hr, hra, hdr, hdiv, heven⟩ hklo hkhi

/-- The degree-37 list includes exactly six possibilities, not just
a numerical search sample. -/
theorem named_alternatives37 (k a m r : Nat)
    (h : AtomArithmetic 37 k a m r)
    (hklo : 27 ≤ k) (hkhi : k ≤ 31) :
    (a = 14 ∧ m = 2 ∧ (r = 9 ∨ r = 10 ∨ r = 11 ∨ r = 12 ∨ r = 13)) ∨
    (a = 10 ∧ m = 3 ∧ r = 7) := by
  have hh := atom_alternatives37 k a m r h hklo hkhi
  unfold Alternatives37 at hh
  omega

theorem named_alternatives43 (k a m r : Nat)
    (h : AtomArithmetic 43 k a m r)
    (hklo : 31 ≤ k) (hkhi : k ≤ 32) :
    a = 16 ∧ m = 2 ∧
      (r = 11 ∨ r = 12 ∨ r = 13 ∨ r = 14 ∨ r = 15) := by
  have hh := atom_alternatives43 k a m r h hklo hkhi
  unfold Alternatives43 at hh
  omega

/-- Universal parity/bound argument underlying the complement exclusions.
Q denotes q(q-1), r is the internal degree, mu the common-neighbor
number for complement nonedges, and e the complement-neighborhood edge count. -/
theorem even_walk_count_forces_zero
    (Q r mu e : Nat)
    (hQ : Q % 2 = 0)
    (hr : r % 2 = 1)
    (hsmall : Q < 2 * r)
    (hcount : Q = r * mu + 2 * e) :
    mu = 0 := by
  have hm : mu % 2 = 0 := by
    have hh := congrArg (fun z : Nat => z % 2) hcount
    simp [Nat.add_mod, Nat.mul_mod, hQ, hr] at hh
    omega
  by_cases hn : mu = 0
  · exact hn
  · have hmu : 2 ≤ mu := by omega
    have hh : r * 2 ≤ r * mu := Nat.mul_le_mul_left r hmu
    omega

theorem complement_14_9_mu_zero (mu e : Nat)
    (hcount : 4 * (4 - 1) = 9 * mu + 2 * e) :
    mu = 0 := by
  omega

theorem complement_14_11_mu_zero (mu e : Nat)
    (hcount : 2 * (2 - 1) = 11 * mu + 2 * e) :
    mu = 0 := by
  omega

theorem complement_10_7_mu_zero (mu e : Nat)
    (hcount : 2 * (2 - 1) = 7 * mu + 2 * e) :
    mu = 0 := by
  omega

theorem complement_16_11_mu_zero (mu e : Nat)
    (hcount : 4 * (4 - 1) = 11 * mu + 2 * e) :
    mu = 0 := by
  omega

theorem complement_16_13_mu_zero (mu e : Nat)
    (hcount : 2 * (2 - 1) = 13 * mu + 2 * e) :
    mu = 0 := by
  omega

/-- The clique-component divisibility conclusions are impossible
in all five complement cases used in the manuscript. -/
theorem component_divisibility_obstructions :
    ¬ (5 ∣ (14 : Nat)) ∧
    ¬ (3 ∣ (14 : Nat)) ∧
    ¬ (3 ∣ (10 : Nat)) ∧
    ¬ (5 ∣ (16 : Nat)) ∧
    ¬ (3 ∣ (16 : Nat)) := by
  decide

/-- Universal degree/count arithmetic for the attaining clique joins.
The connectivity and two-orbit claims are graph proofs in the manuscript. -/
theorem clique_join_counts (a : Nat) :
    3 * a + (a - 1) = 4 * a - 1 := by
  omega

theorem explicit_clique_join_parameters :
    (4 * 5 - 1 = (19 : Nat) ∧ 3 * 5 = (15 : Nat)) ∧
    (4 * 8 - 1 = (31 : Nat) ∧ 3 * 8 = (24 : Nat)) ∧
    (4 * 11 - 1 = (43 : Nat) ∧ 3 * 11 = (33 : Nat)) := by
  decide

end PrimeDegree115

#print axioms PrimeDegree115.atom_alternatives37
#print axioms PrimeDegree115.atom_alternatives43
#print axioms PrimeDegree115.named_alternatives37
#print axioms PrimeDegree115.named_alternatives43
#print axioms PrimeDegree115.even_walk_count_forces_zero
#print axioms PrimeDegree115.complement_14_9_mu_zero
#print axioms PrimeDegree115.complement_14_11_mu_zero
#print axioms PrimeDegree115.complement_10_7_mu_zero
#print axioms PrimeDegree115.complement_16_11_mu_zero
#print axioms PrimeDegree115.complement_16_13_mu_zero
#print axioms PrimeDegree115.component_divisibility_obstructions

