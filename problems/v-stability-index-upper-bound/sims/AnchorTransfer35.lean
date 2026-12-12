import Std

namespace AnchorTransfer35

/-- The ceiling carry excess of K(z) = ceil((z-1)/d), after the
    integer quotients of its arguments cancel. -/
def excess (d r s : Int) : Int :=
  (if r+s > 1 then 1 else 0) + (if r+s > d+1 then 1 else 0)
    - (if r > 1 then 1 else 0) - (if s > 1 then 1 else 0)

theorem excess_nonpos (d r s : Int)
    (hd : d >= 3) (hr : 0 <= r ∧ r < d) (hs : 0 <= s ∧ s < d)
    (hn : ¬ (r=1 ∧ s=1)) : excess d r s <= 0 := by
  unfold excess
  split <;> split <;> split <;> split <;> omega

theorem excess_bad (d : Int) (hd : d >= 3) : excess d 1 1 = 1 := by
  have h : ¬ (d+1 < 2) := by omega
  simp [excess, h]

theorem excess_strict (d r s : Int) (hr : r >= 2) (hs : s >= 2)
    (h : r+s < d) : excess d r s = -1 := by
  unfold excess
  split <;> split <;> split <;> split <;> omega

/-- At the two shared rows an exceptional +1 is paid for by a -1
    at the opposite row. R and S are the reduced high-arm residues. -/
theorem opposite_cross (m a b X Y R S : Int)
    (hm : m >= 7) (ha : a >= 3 ∧ 2*a < m)
    (hb : b >= 3 ∧ 2*b < m)
    (hx : 0 <= X ∧ X < m) (hy : 0 <= Y ∧ Y < m)
    (hr : 0 <= R ∧ R < 2*m) (hs : 0 <= S ∧ S < 2*m)
    (hR0 : X=0 → R=0) (hR1 : X=1 → R=a)
    (hS0 : Y=0 → S=0) (hS1 : Y=1 → S=b) :
    excess (2*m) X S + excess (2*m) R Y <= 0 := by
  by_cases h1 : X=1 ∧ S=1
  · have hX : X=1 := h1.1
    have hS : S=1 := h1.2
    have hR : R=a := hR1 hX
    have hY : Y>=2 := by
      by_cases hh : Y>=2
      · exact hh
      · have hy01 : Y=0 ∨ Y=1 := by omega
        rcases hy01 with h | h
        · have := hS0 h; omega
        · have := hS1 h; omega
    have e1 : excess (2*m) X S = 1 := by
      rw [hX,hS]; apply excess_bad; omega
    have e2 : excess (2*m) R Y = -1 := by
      apply excess_strict <;> omega
    omega
  · by_cases h2 : R=1 ∧ Y=1
    · have hY : Y=1 := h2.2
      have hR : R=1 := h2.1
      have hS : S=b := hS1 hY
      have hX : X>=2 := by
        by_cases hh : X>=2
        · exact hh
        · have hx01 : X=0 ∨ X=1 := by omega
          rcases hx01 with h | h
          · have := hR0 h; omega
          · have := hR1 h; omega
      have e1 : excess (2*m) X S = -1 := by
        apply excess_strict <;> omega
      have e2 : excess (2*m) R Y = 1 := by
        rw [hR,hY]; apply excess_bad; omega
      omega
    · have e1 := excess_nonpos (2*m) X S (by omega) (by omega) hs h1
      have e2 := excess_nonpos (2*m) R Y (by omega) hr (by omega) h2
      omega

/-- Lower bound L can grow by at most one when the quotient jumps
    only from a remainder already in the indicator set. -/
theorem lower_step (q q' i i' : Int)
    (hq : q <= q' ∧ q' <= q+1)
    (hi : 0 <= i ∧ i <= 1) (hi' : 0 <= i' ∧ i' <= 1)
    (hj : q'=q+1 → i=1) : q'+i' <= q+i+1 := by
  by_cases h : q'=q+1
  · have := hj h; omega
  · omega

/-- Endpoint residue and slack budgets in the tail comparison. -/
theorem tail_comparison (a b X Y C D : Int)
    (ha : a>=3) (hb : b>=3) (hx : X>=b+1) (hy : Y>=2*a)
    (hc : C>=X-1) (hd : D>=Y-a) :
    2*(C+D-2) > X+Y-a-3 := by omega

/-- Scalar margin needed for the non-tail comparison.  The integer
    floor-count errors are at most a+b+2 and the two end jumps cost four. -/
theorem vertical_comparison (a b X Y C D c d : Int)
    (hc : 2*C >= Y-a-1+c-(a+1))
    (hd : 2*D >= X-2+d-(b+1))
    (h : c+d > a+b+6) :
    2*(C+D-2) > X+Y-a-3 := by omega

/-- Total number of private thresholds and the earlier power. -/
theorem power_budget (m a b nU nV c1 c2 : Int)
    (hu : 2*nU=2*m-a-1) (hv : 2*nV=2*m-b-1)
    (h1 : 2*c1=b+1) (h2 : 2*c2=a+1) :
    nU+nV-4+c1+c2+3=2*m-1 := by omega

end AnchorTransfer35

#print axioms AnchorTransfer35.excess_nonpos
#print axioms AnchorTransfer35.excess_bad
#print axioms AnchorTransfer35.excess_strict
#print axioms AnchorTransfer35.opposite_cross
#print axioms AnchorTransfer35.lower_step
#print axioms AnchorTransfer35.tail_comparison
#print axioms AnchorTransfer35.vertical_comparison
#print axioms AnchorTransfer35.power_budget
