import Std

set_option linter.unusedVariables false

namespace BridgeResponse84

/-- The only rigid positive group with at least two stubs has two stubs
and odd prescribed parity. -/
theorem rigid_group (n p : Nat) (hn : 2 ≤ n) (hp : p ≤ 1)
    (hr : ¬ ∃ x : Nat, x + 2 ≤ n ∧ x % 2 = p) : n = 2 ∧ p = 1 := by
  by_cases h : p = 0
  · exfalso
    apply hr
    exact ⟨0, by omega, by omega⟩
  · have hp' : p = 1 := by omega
    by_cases hn2 : n = 2
    · exact ⟨hn2, hp'⟩
    · exfalso
      apply hr
      exact ⟨1, by omega, by omega⟩

/-- Equal selected parity at a pair of unit stubs forces equal bits. -/
theorem positive_pair (x y : Nat) (hx : x ≤ 1) (hy : y ≤ 1)
    (h : (x+y)%2 = 0) : x = y := by omega

/-- Odd parity at a pair of unit stubs forces complementary bits. -/
theorem negative_pair (x y : Nat) (hx : x ≤ 1) (hy : y ≤ 1)
    (h : (x+y)%2 = 1) : x + y = 1 := by omega

/-- Full half-residue difference of the rigid two-terminal configuration. -/
theorem bridge_difference (lu lv m t xu xv : Int) :
    ((1+2*lu+2*m)/2 + t + lu + xu) -
      ((1+2*lv+2*m)/2 + t + lv + xv) =
    2*(lu-lv) + xu-xv := by omega

/-- Equality in the all-positive cross-pair case is exactly equality of
private-group count parities. -/
theorem loop_parity (lu lv : Int) :
    (2*(lu-lv))%4 = 0 ↔ lu%2 = lv%2 := by omega

/-- A high toggle with the other terminal held fixed can remove equality. -/
theorem fixed_other_toggle (a b : Int) (h : a%4 = b%4) :
    (a+2)%4 ≠ b%4 := by omega

/-- Toggling one positive and one negative pair changes the difference by two. -/
theorem mixed_pair_toggle (x y : Int) (hx : 0 ≤ x ∧ x ≤ 1)
    (hy : 0 ≤ y ∧ y ≤ 1) :
    (((1-x)-(1-x)) + ((1-y)-y) -
      ((x-x)+(y-(1-y))))%4 = 2 := by omega

/-- When all cross pairs are negative, changing the parity of their first
incidence sum changes the difference modulo four. -/
theorem negative_total_toggle (k lu lv x x' : Int)
    (h : x%2 ≠ x'%2) :
    (2*(lu-lv)+2*x-k)%4 ≠ (2*(lu-lv)+2*x'-k)%4 := by omega

/-- Both external references of a reduced odd-comparison bond at sign one
are distinct, even for mixed genuine/cap types. -/
theorem repeated_terminal_impossible (D t g h : Int)
    (hD : 0 ≤ D ∧ D ≤ 1) (ht : 0 ≤ t ∧ t ≤ 1)
    (hg : 0 ≤ g ∧ g ≤ 1) (hh : 0 ≤ h ∧ h ≤ 1) :
    (if g = 1 then 2*D+t else 2*(1-D)+1-t) % 4 ≠
    (if h = 1 then 2*D+(1-t) else 2*(1-D)+1-(1-t)) % 4 := by
  split <;> split <;> omega

/-- Along a four-vertex degree-two wire, successive distance-two bits are
opposite, hence the two external bits coincide. -/
theorem wire_four (a c e : Nat)
    (ha : a ≤ 1) (hc : c ≤ 1) (he : e ≤ 1)
    (h1 : a ≠ c) (h3 : c ≠ e) : a = e := by omega

/-- The adjacent odd terminals of the six-cycle sign-one gadget, joined
by a direct edge and a four-vertex even wire, can differ only if the
external bits differ. -/
theorem passive_six_sign (t u z a e : Int) (h : a=e)
    (ht : 0 ≤ t ∧ t ≤ 1) (hu : 0 ≤ u ∧ u ≤ 1)
    (hp : (1+t+z+a)%4 ≠ (1+u+z+e)%4) : t+u=1 := by omega

end BridgeResponse84
#print axioms BridgeResponse84.rigid_group
#print axioms BridgeResponse84.positive_pair
#print axioms BridgeResponse84.negative_pair
#print axioms BridgeResponse84.bridge_difference
#print axioms BridgeResponse84.loop_parity
#print axioms BridgeResponse84.fixed_other_toggle
#print axioms BridgeResponse84.mixed_pair_toggle
#print axioms BridgeResponse84.negative_total_toggle
#print axioms BridgeResponse84.repeated_terminal_impossible
#print axioms BridgeResponse84.wire_four
#print axioms BridgeResponse84.passive_six_sign
