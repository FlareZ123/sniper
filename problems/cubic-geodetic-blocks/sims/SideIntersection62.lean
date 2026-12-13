import Std

namespace SideIntersection62

-- A block has two possible double orientations (1,2), or is long (0).
def m (p : Fin 3) : Int := if p.val = 0 then 1 else 2
def a (p : Fin 3) : Int := if p.val = 2 then 1 else 0
def b (p : Fin 3) : Int := if p.val = 1 then 1 else 0
def allowed (p q : Fin 3) : Prop := p.val = 0 ∨ q.val = 0 ∨ p ≠ q
instance (p q : Fin 3) : Decidable (allowed p q) := inferInstanceAs (Decidable (_ ∨ _ ∨ _))
def u (p q : Fin 3) : Int := m p + a q - a p
def v (p q : Fin 3) : Int := m p + b q - b p

-- For a unit connector on the upper sheet, the antipodes cross on
-- the opposite connector: the new antipode of its first endpoint
-- has offset b(p)+m(p) = m(p)+a(q), and that of the other endpoint
-- has offset m(p)+b(q)-m(q) = a(p).
theorem unit_connector_crossing : ∀ p q : Fin 3, allowed p q → u p q = 1 →
  b p + m p = m p + a q ∧ m p + b q - m q = a p ∧
  m p ≤ v p q ∧ m q ≤ v p q := by decide

theorem lower_connector_crossing : ∀ p q : Fin 3, allowed p q → v p q = 1 →
  a p + m p = m p + b q ∧ m p + a q - m q = b p ∧
  m p ≤ u p q ∧ m q ≤ u p q := by decide

-- The number of unit connectors is 2 for long-long, 1 for any
-- mixed or opposite-orientation double-double boundary.
def units (p q : Fin 3) : Nat := (if u p q = 1 then 1 else 0) + (if v p q = 1 then 1 else 0)
theorem unit_count : ∀ p q : Fin 3, allowed p q →
  units p q = (if p.val = 0 then 1 else 0) + (if q.val = 0 then 1 else 0) +
   (if (p.val ≠ 0 ∧ q.val ≠ 0) then 1 else 0) := by decide

-- A,D are total long and double blocks; J is the double-double
-- boundary count; P counts reciprocal unit-connector pairs.
-- K,C,V sum the common path counts, common edge counts, and union
-- vertex counts over endpoint-endpoint root edges.
theorem aggregate_union_bound (A D J P K C V : Nat)
  (hj : D ≤ A+J) (hp : 2*P=2*A+J) (hk : P ≤ K)
  (hc : P+D ≤ C) (hv : V+C+K ≤ 6*A+12*D) : V ≤ 20*K := by omega

theorem long_only_union_bound (A P K C V : Nat)
  (hp : P=A) (hk : P ≤ K) (hc : P ≤ C)
  (hv : V+C+K ≤ 6*A) : V ≤ 4*K := by omega

theorem positive_overlap (A D J P K : Nat)
  (h : 0 < A+D) (hj : D ≤ A+J) (hp : 2*P=2*A+J) (hk : P ≤ K) : 0 < K := by omega

-- A union of two 2-regular subgraphs has e=v+k and exactly 2k
-- degree-three vertices when the intersection consists of k paths.
-- v <= 20k gives 3k/(v+k) >= 1/7, and v+2k <= 2delta.
theorem entropy_parameters (v k delta : Nat)
  (hv : v ≤ 20*k) (hdelta : v+2*k ≤ 2*delta) :
  v+k ≤ 21*k ∧ 11*v ≤ 20*delta := by omega

theorem long_only_entropy_parameters (v k delta : Nat)
  (hv : v ≤ 4*k) (hdelta : v+2*k ≤ 2*delta) :
  v+k ≤ 5*k ∧ 3*v ≤ 4*delta := by omega

-- Near equality: if 7delta < 10g-30, the endpoint sum inequality
-- has strictly positive per-vertex summands after routing marked
-- mass to the unused counts. The following avoid rational factors.
theorem near_equality_range (g h delta : Int)
  (hh : 0 ≤ h) (hd : delta=g+3+2*h) (hc : 7*delta < 10*g-30) :
  14*h < 3*g-51 ∧ delta < 2*g := by omega

theorem d3_positive (g h eta u : Int)
  (hh : 0 ≤ h) (hc : 14*h < 3*g-51) (hu : 0 ≤ u) (he : u ≤ eta) :
  0 < g+3+2*h-6*(3+h)+4*eta-2*u := by omega

theorem d2_positive (g h eta u m : Int)
  (hh : 0 ≤ h) (hc : 14*h < 3*g-51) (hu : u ≤ eta)
  (hm : 5*m ≤ g+3+2*h) :
  0 < g+3+2*h-4*(3+h)-2*m+2*eta-2*u := by omega

theorem d1_positive (g h u : Int)
  (hh : 0 ≤ h) (hc : 14*h < 3*g-51) (hu : u ≤ h) :
  0 < g+3+2*h-2*(3+h)-2*u := by omega

theorem d0_positive (g h eta u : Int)
  (hh : 0 ≤ h) (hc : 14*h < 3*g-51) (he : eta ≤ h) (hu : u ≤ h) :
  0 < g+3+2*h-2*eta-2*u := by omega

end SideIntersection62
