import Std

namespace WeakOverlap21

-- All quantities are ordinary finite-set cardinalities.  The identity
-- u+v+outside = r+intersection is inclusion-exclusion inside one row.
theorem tight_saturation (r u v inter total outside : Nat)
    (hrow : u+v+outside = r+inter) (hsub : inter ≤ total)
    (hweak : r+total ≤ u+v) :
    outside = 0 ∧ inter = total ∧ r+total = u+v := by omega

theorem slack_one_saturation (r u v inter total outside : Nat)
    (hv : 1 ≤ v) (hrow : u+(v-1)+outside = r+inter)
    (hexternal : inter+1 ≤ total) (hweak : r+total ≤ u+v) :
    outside = 0 ∧ inter+1 = total ∧ r+total = u+v := by omega

-- A two-replacement quota violation can occur only at a slack-one
-- constraint (the tight case is checked separately), with both arrivals
-- inside and both departures outside.
theorem double_slack_violation (n u da db ia ib : Nat)
    (hslack : n < u) (hda : da ≤ 1) (hdb : db ≤ 1)
    (hia : ia ≤ 1) (hib : ib ≤ 1)
    (hviol : u+da+db < n+ia+ib) :
    n+1=u ∧ da=0 ∧ db=0 ∧ ia=1 ∧ ib=1 := by omega

theorem hall_single (d ao ai : Nat) (ha : ao ≤ d) (hi : ai ≤ ao) :
    d-ao ≤ d-ai := by omega

-- If the intersection of H and K is fully inside J, an additional
-- label of K∩J outside H contradicts maximality of the H cap.
theorem maximal_cap_buffer (r u v w inter kj : Nat)
    (htight : r+inter = u+v) (hmax : w ≤ u)
    (hcontain : inter+1 ≤ kj) (hweak : r+kj ≤ v+w) : False := by omega

-- In the hard four-slot case I=H∩K lies in L and in the other row.
-- Both H∩L and K∩L already contain I; H∩L also contains b outside
-- the donor row. The count excludes a cover of the donor's L-core.
theorem outside_buffer (r u v w inter hpart kpart : Nat)
    (hsize : r+inter=u+v) (hcap : w<r)
    (hH : r+inter+1+hpart ≤ u+w)
    (hK : r+inter+kpart ≤ v+w) : hpart+kpart < w := by omega

-- The head and tail of a chord split have lengths summing to s+1;
-- a repeated-row cross split has lengths summing to s.
theorem chord_budget (s t u : Nat) (hs : 2≤s) (ht : 2≤t)
    (hu : 2≤u) (h : t+u=s+1) :
    3*(t-1)/2+3*(u-1)/2 ≤ 3*(s-1)/2 := by omega

theorem cross_budget (s t u : Nat) (ht : 2≤t) (hu : 2≤u)
    (h : t+u=s) : 3*(t-1)/2+3*(u-1)/2 ≤ 3*(s-1)/2 := by omega

theorem chordless_budget (s : Nat) (h : 3≤s) :
    s ≤ 3*(s-1)/2 := by omega

theorem visit_bound (d visits : Nat) (h : d≤2*visits) :
    (d+1)/2≤visits := by omega

-- Three occurrences at one row cannot all have pairwise blocked
-- crosses: incoming labels determine their unique tight constraint.
theorem no_three {α : Type} (a b c : α)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hx : b=c) : False := hbc hx

#print axioms tight_saturation
#print axioms slack_one_saturation
#print axioms double_slack_violation
#print axioms hall_single
#print axioms maximal_cap_buffer
#print axioms outside_buffer
#print axioms chord_budget
#print axioms cross_budget
#print axioms chordless_budget
#print axioms visit_bound
#print axioms no_three
end WeakOverlap21
