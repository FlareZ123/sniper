import Std

namespace OddRuns73

/-- The two-scale identity follows by linear elimination from the two lift
    identities and the balanced-turn count.  B is the smaller square boundary. -/
theorem eliminate_even_runs (s0 s1 s2 e0 e1 o b : Nat)
    (h0 : s1 = 2*s0 + 2*e0 + b)
    (h1 : s2 = 2*s1 + 2*e1 + 2*b)
    (ht : e1+o = 2*(e1+e0)+b) :
    s2 = 4*s0 + 2*o + 2*b := by omega

/-- The positive residue representative u in [1,m-1] belongs to a run
    in the upper annulus precisely when its negative mate u-m is also
    in the interval. Use x=floor(sqrt(N-1)) for strict boundaries. -/
theorem annular_pair (x m u : Int) (hu : 0 < u ∧ u < m) (hm : x < m) :
    (-x ≤ u ∧ u ≤ x ∧ -x ≤ u-m ∧ u-m ≤ x) ↔
    (1 ≤ u ∧ u ≤ x ∧ 1 ≤ m-u ∧ m-u ≤ x) := by omega
theorem annular_no_third (x m a : Int) (hx : x < m) :
    ¬(-x ≤ a ∧ a+2*m ≤ x) := by omega
theorem lower_two (x m r : Int) (hm : 0 < m ∧ m ≤ x)
    (hr : 0 ≤ r ∧ r < m) :
    -x ≤ r-m ∧ r-m ≤ x ∧ -x ≤ r ∧ r ≤ x := by omega
theorem annular_nondiagonal (u v : Int) (h : (u+v)%2=1) : u≠v := by omega
theorem mod8_transfer (s a b s' : Nat) (hs : s%4=2) (hb : b%8=0)
    (h : s'=4*s+2+4*a+b) : s'%8=(2+4*a)%8 := by omega
theorem mod16_transfer (s a b s' : Nat) (hs : s%4=2) (hb : b%16=0)
    (h : s'=4*s+2+4*a+b) : s'%16=(10+4*a)%16 := by omega
theorem eight_window (a0 a1 a2 a3 a4 a5 a6 a7 : Nat) :
    (16 + 4*(a0+a1+a2+a3+a4+a5+a6+a7))%8=0 ↔
    (a0+a1+a2+a3+a4+a5+a6+a7)%2=0 := by omega
theorem alternating_window (a b : Int) : (4*(a-b))%16=0 ↔ (a-b)%4=0 := by omega

#print axioms eliminate_even_runs
#print axioms annular_pair
#print axioms annular_no_third
#print axioms lower_two
#print axioms annular_nondiagonal
#print axioms mod8_transfer
#print axioms mod16_transfer
#print axioms eight_window
#print axioms alternating_window

end OddRuns73
