
import Std
set_option autoImplicit false

namespace ExcessMoments96

-- Exact compensation of all negative small-block contributions.
-- The rational coefficients at a fixed S can be scaled to naturals.
structure Cost where
  size : Nat
  copies : Nat
  price : Nat

def mass : List Cost → Nat
  | [] => 0
  | t :: ts => t.size * t.copies + mass ts

def spent : List Cost → Nat
  | [] => 0
  | t :: ts => t.price * t.copies + spent ts

def credit (K : Nat) : List Cost → Nat
  | [] => 0
  | t :: ts => (K * t.size - t.price) * t.copies + credit K ts

theorem single_credit (K : Nat) (t : Cost)
    (h : t.price ≤ K * t.size) :
    t.price * t.copies + (K * t.size - t.price) * t.copies =
      K * (t.size * t.copies) := by
  rw [← Nat.add_mul, Nat.add_sub_of_le h, Nat.mul_assoc]

theorem spend_credit (K : Nat) (ts : List Cost)
    (h : ∀ t ∈ ts, t.price ≤ K * t.size) :
    spent ts + credit K ts = K * mass ts := by
  induction ts with
  | nil => simp [spent, credit, mass]
  | cons t rest ih =>
    have ht := h t (by simp)
    have hr : ∀ u ∈ rest, u.price ≤ K * u.size := by
      intro u hu
      exact h u (by simp [hu])
    have e1 := single_credit K t ht
    have e2 := ih hr
    simp only [spent, credit, mass, Nat.mul_add]
    omega

theorem compensated_nonnegative (K R surplus : Nat) (ts : List Cost)
    (h : ∀ t ∈ ts, t.price ≤ K * t.size) :
    surplus + K * (R + mass ts) - spent ts =
      surplus + K * R + credit K ts := by
  have hc := spend_credit K ts h
  rw [Nat.mul_add]
  omega

-- Selecting a strictly maximal pair prevents any distinct support
-- term from contributing to that shifted moment monomial.
structure ExponentPair where
  k : Nat
  j : Nat
  deriving DecidableEq

def dominates (a b : ExponentPair) : Prop :=
  b.k ≤ a.k ∧ b.j ≤ a.j

def maximalIn (p : ExponentPair) (support : List ExponentPair) : Prop :=
  p ∈ support ∧
  ∀ q ∈ support, dominates q p → q = p

theorem only_self_contributes
    (p q : ExponentPair) (support : List ExponentPair)
    (hm : maximalIn p support) (hq : q ∈ support)
    (hk : p.k ≤ q.k) (hj : p.j ≤ q.j) : q = p :=
  hm.2 q hq ⟨hk, hj⟩

theorem top_weight_is_maximal
    (p : ExponentPair) (support : List ExponentPair)
    (hp : p ∈ support)
    (h : ∀ q ∈ support, dominates q p → q.k + q.j ≤ p.k + p.j) :
    maximalIn p support := by
  refine ⟨hp, ?_⟩
  intro q hq hdom
  have hw := h q hq hdom
  rcases hdom with ⟨hk,hj⟩
  have ek : q.k = p.k := by omega
  have ej : q.j = p.j := by omega
  cases p
  cases q
  simp_all

end ExcessMoments96

#print axioms ExcessMoments96.single_credit
#print axioms ExcessMoments96.spend_credit
#print axioms ExcessMoments96.compensated_nonnegative
#print axioms ExcessMoments96.only_self_contributes
#print axioms ExcessMoments96.top_weight_is_maximal
