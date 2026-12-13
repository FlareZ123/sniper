import Std

/- Integer combinatorics and exact finite certificates for the mixed-parity
   trailing-block extension.  The analytic limit, moment and root arguments
   are in the accompanying manuscript, not asserted as Lean theorems. -/
namespace DPVMixedParityTail2

def lowSum : Nat → Nat
  | 0 => 0
  | n+1 => lowSum n + n

theorem lowSumTwice (h : Nat) : 2*lowSum h + h = h*h := by
  induction h with
  | zero => decide
  | succ h ih =>
    rw [lowSum]
    grind

-- The vanishing orders are 0,...,h-1,h+1,h+3,h+5.
theorem vanishingOrderSix (h : Nat) :
    2*(lowSum h + (h+1) + (h+3) + (h+5)) = (h+3)*(h+2)+12 := by
  have := lowSumTwice h
  grind

-- r_i is the i-th of the a largest same-parity rows; i is 1-based.
-- At an earlier column c, before its assigned pivot a-i, its row index
-- is bounded by the staircase index u-c-2.
theorem earlierRatioRow (u a i c : Nat) (hu : a < u) (_hi : 1 ≤ i)
    (hi' : i ≤ a) (hc : c < a-i) :
    u-a+i-1 ≤ u-c-2 := by omega

theorem cancelledRatioStrict (u a i c : Nat) (hu : a < u) (hi : 1 ≤ i)
    (hi' : i ≤ a) (hc : a-i ≤ c) (hc' : c+1 < a) :
    u-a+(a-c-1)-1 < u-a+i-1 := by omega

-- There are u=3+l same-parity rows, v opposite rows, l=v+delta.
-- For opposite column c', compare the denominator row o_(max(v-1-c',0))
-- with the numerator row p_(u-(c'+delta)-2).
theorem oppositeStaircase (v delta j cp : Nat) (hv : 1 ≤ v)
    (hd : delta ≤ 1) (_hj : j ≤ 2) (_hc : cp < v+j) :
    let u := 3+v+delta
    let c := cp+delta
    let k := v-1-cp
    u-c-2 ≤ k+2 ∧ k+3 < u ∧ k < v := by
  dsimp
  omega

-- Twice the mountain heights are computed with opposite parities.
-- p is the same-parity exponent (0 or 1), delta=1-p, c=cp+delta.
-- Row interlacing pg < og therefore gives strict coupling dominance.
theorem oppositeHeight (K p delta cp c pg og HP HO : Int)
    (hp : p+delta=1) (hc : c=cp+delta) (hg : pg<og)
    (hP : 2*HP=K-p+pg-2*c)
    (hO : 2*HO=K-(1-p)+og-2*cp) :
    HP < HO ∧ 2*(HO-HP)=1+og-pg := by omega

-- In the triangular chart, the three high rows use missing degrees
-- h+2j before pivot h+1+2i.  Scaling has a strictly positive exponent.
theorem positiveScaling (h i j : Nat) (hji : j ≤ i) :
    h+1+2*i-(h+2*j)=1+2*(i-j) ∧ h+2*j < h+1+2*i := by omega

-- Exact dual-integer arithmetic: pair = (value, first derivative).
abbrev Dual := Int × Int

def add (a b : Dual) : Dual := (a.1+b.1,a.2+b.2)
def mul (a b : Dual) : Dual := (a.1*b.1,a.1*b.2+a.2*b.1)
def scale (a : Dual) (k : Int) : Dual := (k*a.1,k*a.2)

def walks (K site : Nat) : Array (Array Dual) := Id.run do
  let mut T : Array (Array Dual) := #[(Array.ofFn fun i : Fin (K+1) => if i.val=0 then (1,0) else (0,0))]
  for n in List.range K do
    let old := T[n]!
    let next := Array.ofFn fun i : Fin (K+1) =>
      let g := i.val
      let up : Dual := if g=0 then (0,0) else old[g-1]!
      let down : Dual := if g<K then scale old[g+1]! ((g+1 : Nat) : Int) else (0,0)
      let oneStay : Dual := if g=site then (0,old[g]!.1) else (0,0)
      add (add up down) oneStay
    T := T.push next
  return T

-- Literal Laplace expansion over dual integers.  No native_decide.
def detD : Nat → List (List Dual) → Dual
  | 0, _ => (1,0)
  | _n+1, [] => (0,0)
  | n+1, r::rs =>
    ((List.range (n+1)).map fun j =>
      scale (mul (r[j]?.getD (0,0)) (detD n (rs.map fun s => s.take j ++ s.drop (j+1))))
        (if j%2=0 then 1 else -1)).foldl add (0,0)

-- Fraction-free elimination for exact integer determinants.  After
-- pivoting, the smaller matrix entries are p*Aij-Ai0*A0j;
-- its determinant is p^(n-2) times the original determinant.
def detI : Nat → List (List Int) → Int
  | 0, _ => 1
  | 1, rs => (rs[0]?.getD [])[0]?.getD 0
  | n+2, rs =>
    match (List.range (n+2)).find? (fun i => (rs[i]?.getD [])[0]?.getD 0 != 0) with
    | none => 0
    | some i =>
      let r := rs[i]?.getD []
      let p := r[0]?.getD 0
      -- Moving row i to the front uses i transpositions.
      let others := rs.take i ++ rs.drop (i+1)
      let smaller := others.map fun row => (List.range (n+1)).map fun j =>
        p*(row[j+1]?.getD 0)-(row[0]?.getD 0)*(r[j+1]?.getD 0)
      (if i%2=0 then 1 else -1) * (detI (n+1) smaller / p^n)

def detFast (n : Nat) (rs : List (List Dual)) : Dual :=
  let value := rs.map fun r => r.map Prod.fst
  let deriv := ((List.range n).map fun c =>
    detI n (rs.map fun r => (List.range n).map fun j =>
      let x := r[j]?.getD (0,0)
      if j=c then x.2 else x.1)).foldl (· + ·) 0
  (detI n value,deriv)

def pivots (h : Nat) : List Nat := List.range h ++ [h+1,h+3,h+5]

def numerator (K : Nat) (G : List Nat) (T : Array (Array Dual)) (r j : Nat) : Dual :=
  let h := G.length-3
  let cols := (pivots h).set r j
  detFast G.length (G.map fun g => cols.map fun c => T[K-c]![g]!)

def numeratorColumn (K : Nat) (G : List Nat) (site : Nat) : List Dual :=
  let h := G.length-3
  let T := walks K site
  (List.range 3).flatMap fun a => ((List.range (3-a)).map fun b =>
    numerator K G T (h+a+b) (h+2*a))

def rankMinor (K : Nat) (G : List Nat) : Int :=
  let cols := (List.range 6).map fun site => numeratorColumn K G site
  let rows := (List.range 6).map fun r => cols.map fun col => (col[r]?.getD (0,0)).2
  detI 6 rows

def allNumeratorsVanish (K : Nat) (G : List Nat) : Bool :=
  (numeratorColumn K G 0).all fun p => p.1=0

set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem mixedColumn0 : numeratorColumn 9 [0,2,4,6,7] 0 = [(0,15855), (0,-87885), (0,192465), (0,-18900), (0,49140), (0,18900)] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem mixedColumn1 : numeratorColumn 9 [0,2,4,6,7] 1 = [(0,3465), (0,9765), (0,45675), (0,3780), (0,11340), (0,3780)] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem mixedColumn2 : numeratorColumn 9 [0,2,4,6,7] 2 = [(0,-30345), (0,266805), (0,-395955), (0,49140), (0,-71820), (0,-11340)] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem mixedColumn3 : numeratorColumn 9 [0,2,4,6,7] 3 = [(0,3045), (0,18585), (0,-80325), (0,3780), (0,-11340), (0,0)] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem mixedColumn4 : numeratorColumn 9 [0,2,4,6,7] 4 = [(0,30555), (0,-186795), (0,214515), (0,-18900), (0,22680), (0,0)] := by decide
set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem mixedColumn5 : numeratorColumn 9 [0,2,4,6,7] 5 = [(0,2625), (0,-17325), (0,23625), (0,0), (0,0), (0,0)] := by decide

def explicitMixed : List (List Int) := [[15855,3465,-30345,3045,30555,2625],[-87885,9765,266805,18585,-186795,-17325],[192465,45675,-395955,-80325,214515,23625],[-18900,3780,49140,3780,-18900,0],[49140,11340,-71820,-11340,22680,0],[18900,3780,-11340,0,0,0]]
set_option maxHeartbeats 0 in
set_option maxRecDepth 20000 in
theorem mixedMinor : detI 6 explicitMixed = -6416329359673500120000000 := by decide
theorem linkedMixedRank : rankMinor 9 [0,2,4,6,7] = -6416329359673500120000000 := by
  have hcols : (List.range 6).map (fun site => numeratorColumn 9 [0,2,4,6,7] site) = [[(0,15855), (0,-87885), (0,192465), (0,-18900), (0,49140), (0,18900)], [(0,3465), (0,9765), (0,45675), (0,3780), (0,11340), (0,3780)], [(0,-30345), (0,266805), (0,-395955), (0,49140), (0,-71820), (0,-11340)], [(0,3045), (0,18585), (0,-80325), (0,3780), (0,-11340), (0,0)], [(0,30555), (0,-186795), (0,214515), (0,-18900), (0,22680), (0,0)], [(0,2625), (0,-17325), (0,23625), (0,0), (0,0), (0,0)]] := by
    change [numeratorColumn 9 [0,2,4,6,7] 0, numeratorColumn 9 [0,2,4,6,7] 1, numeratorColumn 9 [0,2,4,6,7] 2, numeratorColumn 9 [0,2,4,6,7] 3, numeratorColumn 9 [0,2,4,6,7] 4, numeratorColumn 9 [0,2,4,6,7] 5] = _
    rw [mixedColumn0,mixedColumn1,mixedColumn2,mixedColumn3,mixedColumn4,mixedColumn5]
  unfold rankMinor
  rw [hcols]
  exact mixedMinor

#print axioms lowSumTwice
#print axioms vanishingOrderSix
#print axioms earlierRatioRow
#print axioms cancelledRatioStrict
#print axioms oppositeStaircase
#print axioms oppositeHeight
#print axioms positiveScaling
#print axioms mixedColumn0
#print axioms mixedColumn1
#print axioms mixedColumn2
#print axioms mixedColumn3
#print axioms mixedColumn4
#print axioms mixedColumn5
#print axioms mixedMinor
#print axioms linkedMixedRank
end DPVMixedParityTail2
