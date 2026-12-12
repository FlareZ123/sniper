import Std.Tactic

namespace OddStarFrontier7

theorem a1_le (l f x ap uq dq q uh t t3 v ie we se a1 : Int)
    (hf : 0 <= f) (hx : 0 <= x) (hap : 0 <= ap) (huq : 0 <= uq)
    (hdq : 0 <= dq) (hq : 0 <= q) (huh : 0 <= uh) (ht : 0 <= t)
    (ht3 : 0 <= t3) (hv : 0 <= v) (hie : 0 <= ie) (hwe : 0 <= we)
    (hse : 0 <= se)
    (hF : f = 8*a1+6*ap+3*uq+4*uh-18*t-30*t3)
    (hL : 8*l = 3*f+24*x+6*ap+3*uq+12*dq+192*q+12*uh+30*t+66*t3+192*v+24*ie+24*we+8*se) : a1 <= 2*l := by omega

theorem charge_bad_budget (l a1 ap t dq q uh odd d : Int)
    (hl : 0 <= l) (h1 : a1 <= 2*l) (hp : 3*ap <= 4*l)
    (ht : 15*t <= 4*l) (hdq : 3*dq <= 2*l) (hq : 24*q <= l)
    (huh : 3*uh <= 2*l) (ho : odd <= 47*l)
    (hd : d <= 6*a1+6*ap+2*t+dq+2*q+4*uh+3*odd) : d <= 170*l := by omega

theorem charge_bad_count (l d t3 v se b : Int)
    (hl : 0 <= l) (hd : d <= 170*l) (ht : 33*t3 <= 4*l)
    (hv : 24*v <= l) (hs : se <= l) (hb : b <= d+t3+v+se) : b <= 172*l := by omega

theorem ambiguous_count (l d potential a : Int)
    (hl : 0 <= l) (hd : d <= 170*l) (hp : 15*potential <= 16*l)
    (ha : 2*a <= d+2*potential) : a <= 87*l := by omega

theorem total_exception_count (l b i d x y a r : Int)
    (hl : 0 <= l) (hi : i <= l) (hd : d <= 172*l)
    (hx : 3*x <= l) (hy : 3*y <= 61*l) (ha : a <= 87*l) (hr : r <= 10*l)
    (hb : b <= i+d+x+y+a+2*r) : b <= 320*l := by omega

theorem neighborhood_cover (l D b n4 : Nat)
    (hb : b <= 320*l) (hn : n4 <= (D+1)*b) : n4 <= (D+1)*320*l := by
  exact Nat.le_trans hn (by simpa [Nat.mul_assoc] using Nat.mul_le_mul_left (D+1) hb)

theorem mixed_k4 (m r : Nat) (hm : m % 2 = 1) (hr : 5*m+r = 16)
    (hcy : r = 0 ∨ 5 <= r) : m = 1 ∧ r = 11 := by omega

theorem forbidden_five (d m : Nat) (hd : 3 <= d) (he : d = 2+m)
    (hm : m=0 ∨ m=2) (hn : 2*m+1 <= d) : False := by omega

theorem seven_short_cycle (chords : Nat) (hl : 4 <= chords) (hu : 2*chords <= 7) : False := by omega

theorem eight_short_cycle (chords targets : Nat) (hl : 7 <= chords)
    (ht : chords <= 2*targets) (hu : chords+targets <= 8) : False := by omega

end OddStarFrontier7

#print axioms OddStarFrontier7.a1_le
#print axioms OddStarFrontier7.charge_bad_budget
#print axioms OddStarFrontier7.charge_bad_count
#print axioms OddStarFrontier7.ambiguous_count
#print axioms OddStarFrontier7.total_exception_count
#print axioms OddStarFrontier7.neighborhood_cover
#print axioms OddStarFrontier7.mixed_k4
#print axioms OddStarFrontier7.forbidden_five
#print axioms OddStarFrontier7.seven_short_cycle
#print axioms OddStarFrontier7.eight_short_cycle
