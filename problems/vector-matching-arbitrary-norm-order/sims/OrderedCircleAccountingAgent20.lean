import Lean

/-- Integer potential of a whole circle split by t effective internal switches. -/
def wholePotential (t : Nat) : Nat := 2 * ((t + 1) / 2) - 1

theorem wholePotential_le (t : Nat) : wholePotential t ≤ t := by
  unfold wholePotential
  omega

/-- For a partial circle which contributes arcs to both halves, one unit is lost
    from the naive doubled-potential upper bound. -/
theorem splitPartial_strict (r t a b : Nat)
    (hr : 1 ≤ r) (ha : 1 ≤ a) (hb : 1 ≤ b) (hs : a + b = r + t) :
    (2*a - 1) + (2*b - 1) + 1 = (2*r - 1) + 2*t := by omega

/-- Two bad halves force simultaneous equality in the global potential and cut
    inequalities. This is arithmetic only; the ordering argument is analytic. -/
theorem bothBad_forcesEquality (d q cuts a b : Nat)
    (hd : 2 ≤ d) (hq : q ≤ 2*d - 2) (hc : cuts ≤ d)
    (ha : 2*d - 1 ≤ a) (hb : 2*d - 1 ≤ b)
    (hs : a+b ≤ q + 2*cuts) :
    q = 2*d - 2 ∧ cuts = d ∧ a+b = q + 2*cuts := by omega

theorem fullOnly_notBad (d cuts q : Nat)
    (hd : 2 ≤ d) (hc : cuts ≤ d) (hq : q ≤ cuts) : q < 2*d - 1 := by omega

theorem arcBound (d r p : Nat) (hd : 2 ≤ d)
    (hq : 2*r ≤ 2*d - 2 + p) : r ≤ d - 1 + p / 2 := by omega

theorem atMostThree (d r p : Nat) (hd : 2 ≤ d) (hp : p ≤ 3)
    (hq : 2*r ≤ 2*d - 2 + p) : r ≤ d := by omega

#print axioms wholePotential_le
#print axioms splitPartial_strict
#print axioms bothBad_forcesEquality
#print axioms fullOnly_notBad
#print axioms arcBound
#print axioms atMostThree
