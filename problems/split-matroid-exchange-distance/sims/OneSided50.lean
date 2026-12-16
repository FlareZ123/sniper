import Std
import Std.Tactic

namespace OneSided50

-- In the four-singleton branch, o=j=3, N<=10, N is even.
-- Equality at ten would force all seven H vertices double-paired.
theorem nonduplicate_eight (N : Nat) (hbound : N <= 10)
    (heven : N % 2 = 0) (heq : N = 10 -> (N - 3) % 2 = 0) : N <= 8 := by
  omega

-- With six exceptional rows and two additional common nonduplicates,
-- the connector-free core consists of precisely eight rows.
theorem eight_core (nx ny inter n : Nat)
    (hx : nx <= 8) (hy : ny <= 8) (hi : 8 <= inter)
    (hix : inter <= nx) (hiy : inter <= ny)
    (hu : n + inter = nx + ny) :
    nx = 8 ∧ ny = 8 ∧ inter = 8 ∧ n = 8 := by
  omega

-- The three residual edges in the X (or Y) repeat graph:
-- a,d have residual degree one, p,q have residual degree two.
-- The H-H support on {d,p,q} is a matching.
theorem residual_matching (ad ap aq dp dq pq : Nat)
    (ha : ad + ap + aq = 1) (hd : ad + dp + dq = 1)
    (hp : ap + dp + pq = 2) (hq : aq + dq + pq = 2)
    (_hm1 : dp = 0 ∨ dq = 0) (hm2 : dp = 0 ∨ pq = 0)
    (hm3 : dq = 0 ∨ pq = 0) :
    ad = 1 ∧ pq = 2 ∧ ap = 0 ∧ aq = 0 ∧ dp = 0 ∧ dq = 0 := by
  omega

-- Literal repeat edges all cross, and precisely four singleton transfers
-- cross. The exact cancellation identity therefore gives defect two.
theorem defect_two (delta B C : Nat) (hb : B = 4) (hc : C = 0)
    (h : 2*delta + 2*C = B) : delta = 2 := by
  omega

#print axioms nonduplicate_eight
#print axioms eight_core
#print axioms residual_matching
#print axioms defect_two

end OneSided50
