import Std

namespace RichHilbert25

-- The exact cubic model census and the plane Hilbert-function theorem
-- are established in the accompanying Python replay and mathematical note.
-- These are only scalar consequences, not a formalization of that geometry.

theorem rank_ceiling (r : Nat) (h : 2*r <= 252) : r <= 126 := by omega

theorem two_bad_rows (r b x7 x6 x5 x4 y3 y2 y1 y0 : Nat)
    (hb : 30 <= b) (hx7 : 25 <= x7) (hx6 : 22 <= x6)
    (hx5 : 18 <= x5) (hx4 : 14 <= x4)
    (hy3 : 8 <= y3) (hy2 : 6 <= y2) (hy1 : 3 <= y1) (hy0 : 1 <= y0)
    (htri : b+x7+x6+x5+x4+y3+y2+y1+y0 <= r)
    (hiso : 2*r <= 252) : False := by omega

theorem conic_seventeen : 307 - 18*17 + (17*16)/2 > (31-17)*(18-9) := by decide
-- Use Int here: 307-18*18 is negative before adding pairs.
theorem conic_eighteen : (307 : Int) - 18*18 + (18*17)/2 > (31-18)*(18-9) := by decide

theorem all_bad_score (j k : Nat) (hk : 1 <= k)
    (hp : 6*j+10*k <= 91) : 2*(39*j+140*k) <= 780+554*k := by omega
theorem good_score_one (j g : Nat) (hj : j <= 2) (hg : g <= 1) :
    2*(39*j+140) <= 780-71*g := by omega
theorem good_score_two (j g : Nat) (hj : j <= 1) (hg : g <= 2) :
    2*(39*j+280) <= 780-71*g := by omega

theorem density_contradiction (score n5 g b : Int)
    (hn : 0 <= n5) (hg : 12*n5 <= g) (hb : b <= n5)
    (hlo : 91*22302 <= score)
    (hhi : 2*score <= 780*4968-71*g+554*b) : False := by omega

end RichHilbert25
#print axioms RichHilbert25.rank_ceiling
#print axioms RichHilbert25.two_bad_rows
#print axioms RichHilbert25.conic_seventeen
#print axioms RichHilbert25.conic_eighteen
#print axioms RichHilbert25.all_bad_score
#print axioms RichHilbert25.good_score_one
#print axioms RichHilbert25.good_score_two
#print axioms RichHilbert25.density_contradiction
