import Std

namespace Transport128

/-- The ten forward arcs on a five-vertex tournament, using the order
    x, v, b, p, q. Each vertex has exactly two outgoing arcs. -/
def num (a : Bool) : Nat := if a then 1 else 0

def regular (a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 : Bool) : Prop :=
  num a01 + num a02 + num a03 + num a04 = 2 ∧
  num (!a01) + num a12 + num a13 + num a14 = 2 ∧
  num (!a02) + num (!a12) + num a23 + num a24 = 2 ∧
  num (!a03) + num (!a13) + num (!a23) + num a34 = 2 ∧
  num (!a04) + num (!a14) + num (!a24) + num (!a34) = 2

/-- Red normal form: x→v,b and v→b,q. Then p→x,v and b→p,q.
    Checked by exhaustive Boolean reduction in the kernel. -/
theorem red_normal_form : ∀ a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 : Bool,
    regular a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 →
    a01 = true → a02 = true → a12 = true → a13 = false →
    a03 = false ∧ a04 = false ∧ a14 = true ∧ a23 = true ∧
    a24 = true ∧ a34 = false := by
  intro a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 h h01 h02 h12 h13
  subst a01; subst a02; subst a12; subst a13
  cases a03 <;> cases a04 <;> cases a14 <;> cases a23 <;> cases a24 <;> cases a34 <;> simp_all [regular, num]

/-- In a directed ordinary step x at a, the middle p hits x,v.
    The second image endpoint b therefore is hit by v and hits p,q. -/
theorem transport_normal_form : ∀ a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 : Bool,
    regular a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 →
    a01 = true → a02 = true → a03 = false → a13 = false →
    a12 = true ∧ a14 = true ∧ a23 = true ∧ a24 = true ∧
    a04 = false ∧ a34 = false := by
  intro a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 h h01 h02 h03 h13
  subst a01; subst a02; subst a03; subst a13
  cases a04 <;> cases a12 <;> cases a14 <;> cases a23 <;> cases a24 <;> cases a34 <;> simp_all [regular, num]

/-- Blue normal form: x and b hit v, so both p and q are its
    out-neighbors and x,b are precisely its extras. -/
theorem blue_normal_form : ∀ a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 : Bool,
    regular a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 →
    a01 = true → a02 = true → a12 = false →
    a13 = true ∧ a14 = true := by
  intro a01 a02 a03 a04 a12 a13 a14 a23 a24 a34 h h01 h02 h12
  subst a01; subst a02; subst a12
  cases a13 <;> cases a14 <;> simp_all [regular, num]

/-- The direction sequence cannot have a backward flag followed by a
    forward flag. In particular a path cannot point inward at both ends. -/
theorem no_two_inward (dir : Nat → Bool) (n : Nat)
    (step : ∀ j, j < n → dir j = false → dir (j+1) = false)
    (first : dir 0 = false) (last : dir n = true) : False := by
  have all : ∀ j, j ≤ n → dir j = false := by
    intro j
    induction j with
    | zero => intro _; exact first
    | succ j ih =>
      intro hj
      exact step j (by omega) (ih (by omega))
  have := all n (Nat.le_refl n)
  simp_all

/-- The ordinary/anomalous step directions of a path of order n have
    a forward prefix of length k and a backward suffix. -/
def outgoing (n k j : Nat) : Prop :=
  (j + 2 < n ∧ j < k) ∨ (2 ≤ j ∧ k ≤ j - 2 ∧ j < n)

/-- A nontrivial path has exactly the two consecutive step-two sinks. -/
theorem sinks (n k j : Nat) (hn : 2 ≤ n) (hk : k ≤ n-2) (hj : j < n) :
    ¬ outgoing n k j ↔ j = k ∨ j = k + 1 := by
  unfold outgoing
  omega

/-- Therefore at most one sink can lie in a clique residual row, whose
    distinct vertices cannot be adjacent in the paired graph. -/
theorem clique_sink_pair (n k : Nat) (R : Nat → Prop)
    (noAdj : ∀ j, j+1 < n → R j → R (j+1) → False)
    (hn : 2 ≤ n) (hk : k ≤ n-2) :
    ¬ (R k ∧ R (k+1)) := by
  intro h
  exact noAdj k (by omega) h.1 h.2

/-- Arithmetic: every good residual source is exactly one of ordinary
    transport, anomaly, or sink; transport recipients occupy distinct
    paths and disjoint singleton paths. -/
theorem ledger_lower (good transports anomalies sinks paths weight : Nat)
    (h : good = transports + anomalies + sinks)
    (hs : sinks ≤ weight * paths) :
    good ≤ transports + anomalies + weight * paths := by omega

theorem recipient_injection (tr singleton paths tags : Nat)
    (h : tr + singleton ≤ paths) (ht : tags = 2*paths) :
    2*tr + 2*singleton ≤ tags := by omega

#print axioms red_normal_form
#print axioms transport_normal_form
#print axioms blue_normal_form
#print axioms no_two_inward
#print axioms sinks
#print axioms clique_sink_pair
#print axioms ledger_lower
#print axioms recipient_injection
end Transport128
