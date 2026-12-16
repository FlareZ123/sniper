import Std

namespace Sperner53

-- All arithmetic here is denominator cleared; the graph and fractional
-- matching argument are stated in the accompanying manuscript.

theorem z_num_expansion (x : Int) :
    ((x+6)-4)*((x+6)^2-4)-8*(x+6) = x^3+14*x^2+48*x+16 := by
  grind

theorem z_num_positive (x : Int) (hx : 0 ≤ x) :
    0 < ((x+6)-4)*((x+6)^2-4)-8*(x+6) := by
  rw [z_num_expansion]
  have h2 : 0 ≤ x^2 := by
    rw [show x^2 = x*x from by grind]
    exact Int.mul_nonneg hx hx
  have h3 : 0 ≤ x^3 := by
    have := Int.mul_nonneg h2 hx
    grind
  grind

theorem all_m_strict (m : Int) (hm : 6 ≤ m) :
    8*m < (m-4)*(m^2-4) := by
  have h := z_num_positive (m-6) (by omega)
  grind

theorem residual_capacity (m : Int) (hm : 6 ≤ m) : 8 ≤ m*(m-2) := by
  have h : 0 ≤ (m-6)*(m-2) := Int.mul_nonneg (by omega) (by omega)
  grind

theorem delta_denominator (m : Int) (hm : 6 ≤ m) :
    0 < m*(m^2-4) := by
  have h : 0 ≤ (m-6)*(m+6) := Int.mul_nonneg (by omega) (by omega)
  have h2 : 0 < m^2-4 := by grind
  exact Int.mul_pos (by omega) h2

-- 1/(m-2)+(m-2)/m+1/(m+2) = 1+8/[m(m^2-4)].
theorem reciprocal_sum_identity (m : Int) :
    m*(m+2) + (m-2)*(m^2-4) + m*(m-2) = m*(m^2-4)+8 := by
  grind

-- T=m²/4, U=m/4. Z-1 = ((m-4)(m²-4)-8m)/[4(m²-4)].
theorem surplus_identity (m : Int) :
    (m-4)*(m^2-4)-8*m = m*(m^2-4)-4*(m^2-4)-8*m := by
  grind

-- Scalar kernel checks of the local top-rank flow for the A37 example.
-- Common denominator for S is 60: S=61/60. T=61/10; U=61/50.
-- T(1-S)+U=671/600=3355/3000; exact width 21350.
example : (61 : Nat) > 60 := by decide
example : (3355 : Nat) > 3000 := by decide
example : (3000 : Nat)*61/60 = 3050 := by decide
example : (18300 : Nat)+3050 = 21350 := by decide

-- In the first bipartite subcubic example m=6, each pair has equal lengths.
-- s=(4,6,6,6,6,8), c=6. Coefficients computed directly from the
-- literal choice factors, not supplied as assumptions.
def mulPoly (a b : List Nat) : List Nat :=
  (List.range (a.length+b.length-1)).map fun k =>
    (List.range (k+1)).foldl (fun acc i => acc + (a[i]?.getD 0) * (b[k-i]?.getD 0)) 0

def addPoly (a b : List Nat) : List Nat :=
  (List.range (max a.length b.length)).map fun k => (a[k]?.getD 0) + (b[k]?.getD 0)

def prodPoly (ss : List Nat) : List Nat :=
  ss.foldl (fun p s => mulPoly p [1,s]) [1]

def pairPoly (ss : List Nat) : List Nat :=
  (List.range ss.length).foldl (fun p i =>
    addPoly p ([0,0] ++ (prodPoly (ss.take i ++ ss.drop (i+1))).map
      (fun z => z*(ss[i]?.getD 0 / 2)^2))) (prodPoly ss)

def firstA := pairPoly [4,6,6,6,6,8]
def firstB := 0 :: (prodPoly [4,6,6,6,6,8]).map (fun z => 6*z)
def firstRanks := addPoly firstA firstB

#eval firstA
#eval firstB
#eval firstRanks

theorem first_width : firstA[7]! + firstB[6]! = 632448 := by decide

theorem first_gap : firstRanks.foldl max 0 = 627264 := by decide

theorem first_strict : firstRanks.foldl max 0 < firstA[7]! + firstB[6]! := by decide

#print axioms z_num_expansion
#print axioms z_num_positive
#print axioms all_m_strict
#print axioms residual_capacity
#print axioms delta_denominator
#print axioms reciprocal_sum_identity
#print axioms surplus_identity
#print axioms first_width
#print axioms first_gap
#print axioms first_strict

end Sperner53
