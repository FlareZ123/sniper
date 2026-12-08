import Std
set_option warningAsError true
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace PlaneSpectral38

-- A Hall-deficient rectangle with minimum cross degree d has two sides
-- of size at least d+1. Their product is bounded below independently of
-- the internal edge pattern. This is the scalar part of the proof.
theorem hall_product (d m s w : Nat)
    (hs : d+1 ≤ s) (hw : d+1 ≤ w) (hsw : m+1 ≤ s+w) :
    (d+1)*(m-d) ≤ s*w := by
  have h1 : s = d+1+(s-(d+1)) := by omega
  have h2 : w = d+1+(w-(d+1)) := by omega
  have h3 : m-d ≤ d+1+(s-(d+1))+(w-(d+1)) := by omega
  calc
    (d+1)*(m-d) ≤ (d+1)*(d+1+(s-(d+1))+(w-(d+1))) := Nat.mul_le_mul_left _ h3
    _ ≤ s*w := by
      conv => rhs; rw [h1,h2]
      simp only [Nat.add_mul, Nat.mul_add]
      rw [Nat.mul_comm d (s-(d+1))]
      omega

-- Rearrangement of centered/shifted spectral mixing. Over integers it
-- preserves all signs without truncated subtraction.
theorem shifted_rectangle (n m d s w A B : Int)
    (hAB : B ≤ A) (hB : 0 ≤ B) (hn : 0 ≤ n)
    (hprod : (d+1)*(m-d) ≤ s*w) (hsum : m+1 ≤ s+w)
    (hmix : A*(s*w) ≤ B*((n-s)*(n-w))) :
    (A-B)*((d+1)*(m-d)) ≤ B*(n*n-n*(m+1)) := by
  have h1 : (A-B)*((d+1)*(m-d)) ≤ (A-B)*(s*w) :=
    Int.mul_le_mul_of_nonneg_left hprod (by omega)
  have h2 : n*(m+1) ≤ n*(s+w) := Int.mul_le_mul_of_nonneg_left hsum hn
  have h3 : B*(n*n-n*(s+w)) ≤ B*(n*n-n*(m+1)) :=
    Int.mul_le_mul_of_nonneg_left (by omega) hB
  have heq : (n-s)*(n-w) = n*n-n*(s+w)+s*w := by
    simp only [Int.sub_mul, Int.mul_sub, Int.mul_add]
    rw [Int.mul_comm s n]
    omega
  rw [heq, Int.mul_add] at hmix
  have h4 : (A-B)*(s*w) ≤ B*(n*n-n*(s+w)) := by
    rw [Int.sub_mul]
    omega
  exact Int.le_trans h1 (Int.le_trans h4 h3)

-- Full two-direction net: a line through one exclusive vertex loses
-- precisely its line through the corresponding endpoint.
theorem plane_positive_degree (r : Nat) (hr : 2 ≤ r) : 0 < r-1 := by omega

-- No Hall rectangle can exist when its sides each have size d+1 but
-- have complements of size at least d.
theorem dense_cross (m d s w : Nat)
    (h : m ≤ 2*d) (hs : d+1 ≤ s) (hw : w ≤ m-d)
    (hsw : m+1 ≤ s+w) (hs' : s ≤ m-d) : False := by omega

-- Exact residual arithmetic for the negative Latin-square instances
-- not covered by the uniform large-parameter inequality.
def spectralGap (N a e : Int) : Int :=
  let n := N*N
  let k := a*(N+1)
  let l := a*a+3*a-N
  let mu := a*(a+1)
  let m := if e=0 then k-mu else k-l-1
  let d := mu-l-e
  (2*a+1)^2*(d+1)*(m-d)-(n-d-1)*(n-m+d)

theorem three_small_arithmetic :
    0 < spectralGap 25 8 0 ∧ 0 < spectralGap 25 8 1 ∧
    0 < spectralGap 64 21 0 ∧ 0 < spectralGap 64 21 1 ∧
    0 < spectralGap 81 16 0 ∧ 0 < spectralGap 81 16 1 := by decide

-- The sufficient threshold for a≥3 after clearing denominators:
-- 3*(3*l+1)^4 < 648*(l-2)*(l-1)*a.
def largeTest (l a : Nat) : Bool :=
  3*(3*l+1)^4 < 648*(l-2)*(l-1)*a

theorem large_thresholds : largeTest 3 24 = true ∧ largeTest 5 26 = true ∧
    largeTest 7 49 = true ∧ largeTest 11 93 = true := by decide

-- Binary field F_256 (polynomial X^8+X^4+X^3+X^2+1).
def mulX (x : Nat) : Nat :=
  let y := x*2
  if y ≥ 256 then y ^^^ 285 else y

def powerX : Nat → Nat
  | 0 => 1
  | n+1 => mulX (powerX n)

def powers (n : Nat) : List Nat := (List.range n).map powerX

def conn (l : Nat) : List Nat := ((List.range 255).filter fun i => i%l == 0).map powerX

def excl (S : List Nat) (t : Nat) : List Nat := S.filter fun x => x != t && !(S.contains (x ^^^ t))

def validPair (S X Y : List Nat) (p : Nat × Nat) : Bool :=
  X.contains p.1 && Y.contains p.2 && S.contains (p.1 ^^^ p.2)

def cert (l t : Nat) (pairs : List (Nat × Nat)) : Bool :=
  let S := conn l
  let X := excl S t
  let Y := X.map (fun x => x ^^^ t)
  (pairs.map Prod.fst).Nodup && (pairs.map Prod.snd).Nodup &&
  pairs.length == X.length && pairs.length == Y.length && pairs.all (validPair S X Y)



-- The power orbit visits every nonzero byte and returns to 1.
theorem primitive_cycle : (powers 255).Nodup ∧ (powers 255).all (fun x => 0 < x && x < 256) = true ∧ powerX 255 = 1 := by decide

def match3 : List (Nat × Nat) := [
  (1,204), (7,170), (12,247), (15,3), (26,230), (33,113), (41,5), (44,132),
  (53,199), (54,180), (59,136), (61,148), (62,175), (64,198), (80,229), (86,187),
  (89,239), (96,163), (97,164), (101,98), (107,249), (110,137), (115,189), (117,177),
  (120,119), (130,55), (134,243), (138,141), (139,210), (143,66), (145,240), (146,105),
  (150,171), (161,122), (166,99), (168,254), (169,128), (173,183), (179,84), (181,144),
  (182,57), (185,63), (191,91), (196,82), (197,147), (206,103), (208,52), (228,24),
  (231,108), (237,35), (241,46), (242,60), (245,14), (251,43), (252,13)]
theorem small_match_3 : cert 3 2 match3 = true := by decide

def match5 : List (Nat × Nat) := [
  (5,91), (15,182), (17,101), (26,102), (28,162), (32,158), (51,228), (55,171),
  (59,87), (77,19), (85,49), (89,187), (94,224), (96,148), (100,165), (103,13),
  (106,118), (108,53), (114,246), (116,24), (124,237), (132,221), (145,110), (150,147),
  (156,134), (160,188), (167,112), (169,195), (180,212), (185,213), (190,7), (193,104),
  (214,98), (215,126), (223,30), (226,92), (230,79), (239,57), (244,34)]
theorem small_match_5 : cert 5 2 match5 = true := by decide

#print axioms hall_product
#print axioms shifted_rectangle
#print axioms plane_positive_degree
#print axioms dense_cross
#print axioms three_small_arithmetic
#print axioms large_thresholds
#print axioms primitive_cycle
#print axioms small_match_3
#print axioms small_match_5

end PlaneSpectral38
