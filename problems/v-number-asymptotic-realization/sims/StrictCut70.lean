import Std

set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 2000000

namespace StrictCut70

-- Specialization of the Euler/cross-triangle inequality at five cut colors.
theorem rank_five (a v e M W : Int)
    (hr : 2*e + (a-4)*v + M-W <= a-4)
    (hd : 2*e >= 2*v+M) :
    2*(a-2)*v + 4*M - 2*W <= 2*(a-4) := by
  have h1 : (a-4)*v = a*v-4*v := by simp [Int.sub_mul]
  have h2 : (a-2)*v = a*v-2*v := by simp [Int.sub_mul]
  rw [h1] at hr
  rw [Int.mul_assoc 2 (a-2) v, h2, Int.mul_sub]
  omega

-- Single-edge cut: the rank inequality and the three common forests have
-- opposite signs on the no-miss class.
theorem single_edge_impossible (z w y ex : Int)
    (h_rank : z >= w+y+3) (h_forest : z+3*w+ex <= y-3)
    (hw : 0 <= w) (he : 0 <= ex) : False := by omega

theorem three_forests (x z w y ex ez ey : Int)
    (hf : 3*ex+3*ez+ey <= 3*x+3*z+3*w+y-3)
    (hx : 2*ex+ez+ey >= 3*x)
    (hz : ez >= 2*z+3*w) : z+3*w+ex <= y-3 := by omega

-- For an independent 5-cut the disconnected-miss set must exhaust the
-- degree excess, incompatible with its witnesses of degree at least four.
theorem independent_five (R ell g high : Int)
    (hR : R >= 4) (h_ell : ell >= 0)
    (h0 : ell = 0 -> g <= 5)
    (h_rank : g >= 2*R+4)
    (h_budget : g <= 5-ell+2*R-high)
    (h_high : ell >= 1 -> high >= 1) : False := by
  by_cases h : ell = 0
  · have := h0 h; omega
  · have hh : ell >= 1 := by omega
    have := h_high hh
    omega

-- At n=20 a cut with at least four internal edges has insufficient
-- cross-edge capacity, even allowing the Turan maximum in each component.
theorem turan_cross (p q : Nat) (hp : 5 <= p) (hq : 5 <= q)
    (hs : p+q=15) :
    38 <= (8*p-2*(p*p/3)) + (8*q-2*(q*q/3)) := by
  have hd : p=5 ∨ p=6 ∨ p=7 ∨ p=8 ∨ p=9 ∨ p=10 := by omega
  rcases hd with h|h|h|h|h|h <;> subst p
  · have : q=10 := by omega
    subst q; decide
  · have : q=9 := by omega
    subst q; decide
  · have : q=8 := by omega
    subst q; decide
  · have : q=7 := by omega
    subst q; decide
  · have : q=6 := by omega
    subst q; decide
  · have : q=5 := by omega
    subst q; decide

-- Literal 2-subsets of the five cut labels, represented by bit masks.
def pairs5 : List Nat := [3,5,9,17,6,10,18,12,20,24]
def joins (xs : List Nat) : Nat := xs.foldl Nat.lor 0
def hits (a b : Nat) : Bool := Nat.land a b != 0

def coveringTripleChecks : Bool := pairs5.all fun a => pairs5.all fun b =>
  pairs5.all fun c =>
    if a < b && b < c && joins [a,b,c] == 31 then
      joins (pairs5.filter fun p => hits p a && hits p b && hits p c) != 31
    else true

theorem covering_triple_blocks_cross : coveringTripleChecks = true := by decide

#print axioms rank_five
#print axioms single_edge_impossible
#print axioms three_forests
#print axioms independent_five
#print axioms turan_cross
#print axioms covering_triple_blocks_cross

end StrictCut70
