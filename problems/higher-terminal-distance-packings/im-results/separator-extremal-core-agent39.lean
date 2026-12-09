import Std

/-! Arithmetic and coherent-interval core of the five-singleton separator
exclusion in separator-equality-agent39.md, Section 3.3.  This formalizes
its exceptional odd-parity contradiction, conditional on the exact peel
identities and the coherent-interval consequence of the lifting bound. -/
namespace SeparatorExtremalCore

universe u
variable {α : Type u}

structure IntMetric (α : Type u) where
  d : α → α → Int
  nonneg : ∀ a b, 0 ≤ d a b
  sym : ∀ a b, d a b = d b a
  tri : ∀ a b c, d a c ≤ d a b + d b c

variable (m : IntMetric α)

def Between (a b c : α) : Prop := m.d a b = m.d a c + m.d c b

def Strict (a b c : α) : Prop :=
  m.d a b < m.d a c + m.d c b ∧
  m.d a c < m.d a b + m.d b c ∧
  m.d b c < m.d b a + m.d a c

def Coherent : Prop := ∀ a b c e : α,
  Between m a b c → Between m a b e →
  m.d a c = m.d a e + m.d e c ∨ m.d a e = m.d a c + m.d c e

theorem strict_propagation (a b c e : α) (hc : Coherent m)
    (hs : Strict m a b c) (hbe : Between m b e c) : Strict m a b e := by
  unfold Strict at hs ⊢
  unfold Between at hbe
  have t1 := m.tri a e b
  have t2 := m.tri a b e
  have t3 := m.tri b a e
  have t4 := m.tri a e c
  have t5 := m.tri a c e
  have s1 := m.sym e b
  have s2 := m.sym e c
  have s3 := m.sym c b
  have s4 := m.sym a b
  have s5 := m.sym a e
  have s6 := m.sym a c
  constructor
  · omega
  constructor
  · omega
  · by_cases h : m.d b e < m.d b a + m.d a e
    · exact h
    have hb : Between m b e a := by
      unfold Between
      omega
    have hh := hc b e a c hb (by unfold Between; omega)
    rcases hh with hh | hh <;> omega

theorem strict_swap (a b c : α) (h : Strict m a b c) : Strict m a c b := by
  unfold Strict at h ⊢
  have h1 := m.sym a b
  have h2 := m.sym a c
  have h3 := m.sym b c
  omega

theorem parity_pattern_one (D E : Nat) (hd : D ≤ 1) (he : E ≤ 1)
    (h : D + 2 + (1-E) = (D+1+E)*(3-D-E)) : E ≤ D := by
  have hD : D = 0 ∨ D = 1 := by omega
  have hE : E = 0 ∨ E = 1 := by omega
  rcases hD with hD | hD <;> rcases hE with hE | hE <;>
    subst D <;> subst E <;> simp_all

theorem parity_pattern_zero (D E : Nat) (hd : D ≤ 1) (he : E ≤ 1)
    (h : D + E = (D+E)*(4-D-E)) : D = 0 ∧ E = 0 := by
  have hD : D = 0 ∨ D = 1 := by omega
  have hE : E = 0 ∨ E = 1 := by omega
  rcases hD with hD | hD <;> rcases hE with hE | hE <;>
    subst D <;> subst E <;> simp_all

-- The hypotheses are exactly the two-centroid peel consequences used in
-- the odd-perimeter case, with X=m.d a b, Y=m.d a c, and h_i=m.d a i.
theorem five_singleton_odd_impossible
    (a b c d e : α) (hc : Coherent m) (hs : Strict m a b c)
    (D0 E0 D1 E1 ub uc : Int)
    (hD : 0 ≤ D0 ∧ D0 ≤ 1 ∧ 0 ≤ D1 ∧ D1 ≤ 1)
    (hE : 0 ≤ E0 ∧ E0 ≤ 1 ∧ 0 ≤ E1 ∧ E1 ≤ 1)
    (hpat : E0 ≤ D0)
    (hDsum : D0+D1 ≤ 1) (hEsum : E0+E1 ≤ 1)
    (hbd : m.d b d = m.d a b - m.d a d + D0)
    (hce : m.d c e = m.d a c - m.d a e + E1)
    (hbe : m.d b e = m.d a b - m.d a e + 2*uc+2-E0)
    (hcd : m.d c d = m.d a c - m.d a d + 2*ub+2-D1)
    (hbc1 : m.d b c = m.d a b - m.d a c + 2*uc+1)
    (hbc2 : m.d b c = m.d a c - m.d a b + 2*ub+1)
    (hodd1 : Strict m a b e → E0=1)
    (hodd2 : Strict m a c d → D1=1) : False := by
  have tbe := m.tri b c e
  have tcd := m.tri c b d
  have hcb := m.sym c b
  have be : Between m b e c := by unfold Between; omega
  have cd : Between m c d b := by unfold Between; omega
  have e1 := hodd1 (strict_propagation m a b c e hc hs be)
  have d1 := hodd2 (strict_propagation m a c b d hc (strict_swap m a b c hs) cd)
  omega

#print axioms strict_propagation
#print axioms parity_pattern_one
#print axioms parity_pattern_zero
#print axioms five_singleton_odd_impossible
end SeparatorExtremalCore
