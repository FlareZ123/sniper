import Std

/-! Integer certificate soundness. The graph-to-profile reduction is analytic;
this file formalizes the final bounded-linear-combination inference. -/
namespace GoldenBireg72

def lowerTerm (a u : Int) : Int := if a < 0 then a*u else 0

theorem lowerTerm_le (a x u : Int) (h0 : 0 ≤ x) (h1 : x ≤ u) :
    lowerTerm a u ≤ a*x := by
  unfold lowerTerm
  split
  · rename_i h
    exact Int.mul_le_mul_of_nonpos_left (by omega) h1
  · rename_i h
    exact Int.mul_nonneg (by omega) h0

structure Term where
  a : Int
  x : Int
  u : Int

def lower (ts : List Term) : Int := (ts.map (fun t => lowerTerm t.a t.u)).sum

def value (ts : List Term) : Int := (ts.map (fun t => t.a*t.x)).sum

theorem lower_le_value (ts : List Term)
    (h : ∀ t ∈ ts, 0 ≤ t.x ∧ t.x ≤ t.u) : lower ts ≤ value ts := by
  induction ts with
  | nil => simp [lower,value]
  | cons t ts ih =>
    have ht := h t (by simp)
    have hts : ∀ q ∈ ts, 0 ≤ q.x ∧ q.x ≤ q.u := by
      intro q hq
      exact h q (by simp [hq])
    have hhead := lowerTerm_le t.a t.x t.u ht.1 ht.2
    have htail := ih hts
    simp only [lower,value,List.map_cons,List.sum_cons] at *
    omega

structure Row where
  y : Int
  lhs : Int
  rhs : Int

def weightedLhs (rs : List Row) : Int := (rs.map (fun r => r.y*r.lhs)).sum

def weightedRhs (rs : List Row) : Int := (rs.map (fun r => r.y*r.rhs)).sum

theorem weighted_le (rs : List Row)
    (h : ∀ r ∈ rs, 0 ≤ r.y ∧ r.lhs ≤ r.rhs) : weightedLhs rs ≤ weightedRhs rs := by
  induction rs with
  | nil => simp [weightedLhs,weightedRhs]
  | cons r rs ih =>
    have hr := h r (by simp)
    have hrs : ∀ q ∈ rs, 0 ≤ q.y ∧ q.lhs ≤ q.rhs := by
      intro q hq
      exact h q (by simp [hq])
    have hhead := Int.mul_le_mul_of_nonneg_left hr.2 hr.1
    have htail := ih hrs
    simp only [weightedLhs,weightedRhs,List.map_cons,List.sum_cons] at *
    omega

/-- A positive integer separation margin contradicts any feasible profile.
The exact coefficient combination identity is an arithmetic premise checked
by the executable verifier. -/
theorem certificate_excludes (ts : List Term) (rs : List Row)
    (hvar : ∀ t ∈ ts, 0 ≤ t.x ∧ t.x ≤ t.u)
    (hrow : ∀ r ∈ rs, 0 ≤ r.y ∧ r.lhs ≤ r.rhs)
    (hcomb : value ts = weightedLhs rs)
    (hmargin : weightedRhs rs < lower ts) : False := by
  have a := lower_le_value ts hvar
  have b := weighted_le rs hrow
  omega

#print axioms certificate_excludes
end GoldenBireg72
