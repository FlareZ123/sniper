import Std

namespace Head27

-- All mass counts H are scaled by 16 per quarter-unit.
theorem thresholdTwo (m n h2 h3 j3 : Int)
    (hm : 1 <= m) (hn : 1 <= n) (grow : 2*n <= 3*m)
    (base : 16 <= h2) (old : min (16*m) 32 <= h3)
    (rec : 2*j3 = min (32*n) (2*h3+h2)) :
    min (16*n) 32 <= j3 := by
  by_cases a : m >= 2
  · have h : 32 <= h3 := by omega
    omega
  · have h : m = 1 := by omega
    have h' : n = 1 := by omega
    omega

theorem thresholdFour (m n h3 h4 j4 : Int)
    (hm : 1 <= m) (hn : 1 <= n) (grow : 2*n <= 3*m)
    (old3 : min (16*m) 32 <= h3)
    (old4 : min (16*m) 64 <= h4)
    (rec : 2*j4 = min (32*n) (2*h4+h3)) :
    min (16*n) 64 <= j4 := by
  by_cases a : m >= 4
  · omega
  · have h : m = 1 ∨ m = 2 ∨ m = 3 := by omega
    rcases h with h | h | h <;> omega

theorem signedLow (m n f g h4 h5 j5 : Int)
    (hm : 1 <= m) (hn : 1 <= n) (grow : 2*n <= 3*m)
    (_hf : 0 <= f) (_hg : 0 <= g) (fnew : g <= n)
    (fg : g <= f+2)
    (old4 : min (16*m) 64 <= h4) (old5 : 16*f <= h5)
    (mass4 : h4 <= h5)
    (rec : 2*j5 = min (32*n) (2*h5+h4)) :
    16*g <= j5 := by
  by_cases a : m >= 4
  · omega
  · omega

theorem totalSix (m n f h5 h6 j6 : Int)
    (old5 : 16*f <= h5) (old6 : h6 = 16*m)
    (grow : 2*n <= 2*m+f)
    (rec : 2*j6 = min (32*n) (2*h6+h5)) :
    j6 = 16*n := by omega

theorem signedGrowth (a A t T g G v0 v1 v2 : Int)
    (ha : 0 <= a ∧ a <= 1) (h0 : 0 <= v0)
    (h1 : 0 <= v1) (h2 : 0 <= v2)
    (r0 : A = a-v0) (r1 : T = t+a-v1) (r2 : G = g+t-v2) :
    max 0 (4*A+2*T) <= max 0 (4*a+2*t)+2 ∧
    2*(4*A+2*T+G) <= 2*(4*a+2*t+g)+max 0 (4*a+2*t) := by omega

theorem initialRepair (d g : Int) (hd : 1 <= d) (hg : 1 <= g)
    (mass : 1 <= 4-2*d+g) :
    1 <= g-2*max 0 (d-2) ∧
    0 <= max 0 (2-d) ∧ max 0 (2-d) <= 1 ∧
    2*max 0 (2-d)+(g-2*max 0 (d-2)) = 4-2*d+g := by
  omega

#print axioms thresholdTwo
#print axioms thresholdFour
#print axioms signedLow
#print axioms totalSix
#print axioms signedGrowth
#print axioms initialRepair
end Head27
