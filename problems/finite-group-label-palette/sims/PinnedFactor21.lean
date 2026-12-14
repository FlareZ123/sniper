import Std

namespace PinnedFactor21

-- A free-vertex removal can increase the obstruction only in the
-- equality case of the component-loss bound. The parity calculation
-- excludes that equality case whenever epsilon = 1 and a = 0.
theorem free_remove (epsilon a c loss : Int)
    (he : 0 ≤ epsilon ∧ epsilon ≤ 1) (ha : 0 ≤ a)
    (hl : loss ≤ c) (hstrict : epsilon = 1 → a = 0 → loss < c) :
    epsilon - a - c + loss ≤ 0 := by omega

theorem move_S_parity (a b c d f p : Int)
    (hd : d = a+b+c) (hf : f % 2 = p % 2)
    (ha : a = 0) (he : d-f = 1) : (p+b+c)%2 = 1 := by omega

theorem move_T_parity (a c p : Int)
    (ha : a = 0) (hp : p = 1) : (c-c+p+a)%2 = 1 := by omega

-- q is the parity count on the complement, dT the sum of degrees in T.
theorem lovasz_even (fS fT fO gT dT eST eTO q : Int)
    (hglobal : (fS+fT+fO)%2 = 0)
    (hinterval : fT%2 = gT%2)
    (hdegree : dT%2 = (eST+eTO)%2)
    (hcomp : q%2 = (fO+eTO)%2) :
    (fS-gT+dT-eST-q)%2 = 0 := by omega

theorem deficit_rounding (eta2 : Int) (h : eta2%4 = 0)
    (hbound : -4 < eta2) : 0 ≤ eta2 := by omega

theorem component_budget (delta k q components penalty spin : Int)
    (hq : q ≤ components) (hp : 0 ≤ penalty) (hs : -k ≤ spin)
    (hc : 2*components-2 ≤ delta-k) :
    -4 < 2*penalty+delta-2*q+spin := by omega

-- Extra cost forced by equally signed leaves: if the center is on its
-- favorable side, it pays twice its magnitude; otherwise each such leaf
-- either pays at least two or creates a positive same-side edge.
theorem same_sign_penalty (a b k : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hk : k = 3)
    (h : a ≤ 3) : 2*a ≤ 2*(k+b) := by omega

-- Exact arithmetic used for odd-star leaves-only tests.
theorem odd_leaves_small (d t high : Int)
    (hd : d = 3 ∨ d = 5 ∨ d = 7)
    (ht : 0 ≤ high ∧ high ≤ t)
    (h3 : d = 3 → high ≤ 1)
    (h5 : d = 5 → high ≤ 2)
    (h7 : d = 7 → high ≤ 4) :
    -12 < d*t - 3*(t+2*high) := by
  rcases hd with h|h|h <;> subst d <;> omega

theorem odd_leaves_large (d t high : Int)
    (hd : 9 ≤ d) (ht : 0 ≤ high ∧ high ≤ t) :
    -12 < d*t-3*(t+2*high) := by
  have hh : 0 ≤ (d-9)*t := Int.mul_nonneg (by omega) (by omega)
  rw [Int.sub_mul] at hh
  omega

-- Center-present tests are expressed after scaling the 2eta bound by 3.
-- H is the total number of magnitude-three included pins, t leaves.
-- H maximal in the small cases forces a high center and at least H-1
-- equally signed high leaves; their penalty is at least 2(H-1).
theorem odd_center_3 (t H extra penalty : Int)
    (ht : 0 ≤ t ∧ t ≤ 3) (hH : 0 ≤ H ∧ H ≤ 2)
    (he : 0 ≤ extra) (hp : 0 ≤ penalty)
    (hfull : t=3 → 2 ≤ extra) (hh : H=2 → 2 ≤ penalty) :
    -12 < -2*t-6*H+extra+3*penalty := by omega

theorem odd_center_5 (t H penalty : Int)
    (_ht : 0 ≤ t ∧ t ≤ 5) (hH : 0 ≤ H ∧ H ≤ 3)
    (hp : 0 ≤ penalty) (hh : H=3 → 4 ≤ penalty) :
    -12 < 2-6*H+3*penalty := by omega

theorem odd_center_7 (t H penalty : Int)
    (_ht : 0 ≤ t ∧ t ≤ 7) (hH : 0 ≤ H ∧ H ≤ 4 ∧ H ≤ t+1)
    (hp : 0 ≤ penalty) (hh : H=4 → 6 ≤ penalty) :
    -12 < 4+2*t-6*H+3*penalty := by omega

theorem odd_center_9 (t H penalty : Int)
    (_ht : 0 ≤ t) (hH : 0 ≤ H ∧ H ≤ 5 ∧ H ≤ t+1)
    (hp : 0 ≤ penalty) : -12 < 6+4*t-6*H+3*penalty := by omega

theorem odd_center_large (d t H penalty : Int)
    (hd : 11 ≤ d) (ht : 0 ≤ t) (hH : H ≤ t+1)
    (hp : 0 ≤ penalty) :
    -12 < d-3+(d-5)*t-6*H+3*penalty := by
  have hh : 0 ≤ (d-11)*t := Int.mul_nonneg (by omega) ht
  rw [Int.sub_mul] at hh
  rw [Int.sub_mul]
  omega

theorem even_center_4 (t extra : Int) (ht : 0 ≤ t ∧ t ≤ 4)
    (he : 0 ≤ extra) (hfull : t=4 → 2 ≤ extra) :
    -8 < 4+2*t+extra-4*(t+1) := by omega

theorem even_center_large (d t : Int) (hd : 6 ≤ d) (ht : 0 ≤ t) :
    -8 < d+(d-2)*t-4*(t+1) := by
  have hh : 0 ≤ (d-6)*t := Int.mul_nonneg (by omega) ht
  rw [Int.sub_mul] at hh
  rw [Int.sub_mul]
  omega

#print axioms free_remove
#print axioms move_S_parity
#print axioms move_T_parity
#print axioms lovasz_even
#print axioms deficit_rounding
#print axioms component_budget
#print axioms same_sign_penalty
#print axioms odd_leaves_small
#print axioms odd_leaves_large
#print axioms odd_center_3
#print axioms odd_center_5
#print axioms odd_center_7
#print axioms odd_center_9
#print axioms odd_center_large
#print axioms even_center_4
#print axioms even_center_large
end PinnedFactor21
