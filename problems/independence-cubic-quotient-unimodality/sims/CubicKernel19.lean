import Std.Tactic

/- Integer certificate for the interpolation bound and the weighted-pair
   construction. Graph-to-polynomial bridges are proved in the manuscript. -/

def scaled (q s a d : Int) : Int := q^3 + s*q^2 - a*q + d

theorem bound_A (s a d : Int) (hs : s <= 64)
    (hl : scaled 68 s a d >= 68^3)
    (hu : scaled 17 s a d <= 190570) : a <= 9080 := by
  have hl' : 4624*s - 68*a + d >= 0 := by
    change 314432 + s*4624 - a*68 + d >= 314432 at hl
    omega
  have hu' : 289*s - 17*a + d <= 185657 := by
    change 4913 + s*289 - a*17 + d <= 190570 at hu
    omega
  omega

theorem endpointPower : (18 : Nat)^64 < 190571 * 17^61 := by decide

theorem cutoff (s a e n m : Int) (hs0 : 0 <= s) (hs : s <= 64)
    (ha : a <= 9080) (he : e <= 2080 + a)
    (hn : n <= e+1) (hm : m = n-s-3)
    (hs' : s >= 0) : e <= 11160 := by omega

theorem cutoffSharp (s a e n m : Int) (hs0 : 0 <= s) (hs : s <= 64)
    (ha : a <= 9080) (he : e <= 2080 + a)
    (hn : n <= e+1) (hm : m = n-s-3)
    (he' : e-s <= 2016+a) : m <= 11094 := by omega

def geom (q : Int) : Nat -> Int
  | 0 => 0
  | n+1 => geom q n + q^n

theorem telescope (z : Int) (n : Nat) :
    z*(1-z)^n + z^2*geom (1-z) n = z := by
  induction n with
  | zero => simp [geom]
  | succ n ih =>
    simp only [geom, Int.pow_succ]
    grind

theorem join_B (t s : Int) :
    2*(64*t+s)+3-134*t = 2*s+3-6*t := by omega

theorem join_fixed (t : Int) :
    2*(64*t+(3*t-2))+3-134*t = -1 := by omega

#print axioms bound_A
#print axioms endpointPower
#print axioms cutoff
#print axioms cutoffSharp
#print axioms telescope
#print axioms join_B
#print axioms join_fixed
