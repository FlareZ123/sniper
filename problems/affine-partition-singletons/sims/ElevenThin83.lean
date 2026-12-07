import Std
namespace ElevenThin83

def elems := List.range 11

def pow11 (x : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => (x * pow11 x n) % 11

def mom (xs : List Nat) (j : Nat) : Nat :=
  (xs.foldl (fun u x => u + pow11 x j) 0) % 11

/-- Increasing subsets and nondecreasing multisets. -/
def choose : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | _+1, [] => []
  | k+1, a::as => (choose k as).map (a::·) ++ choose (k+1) as

def multi : Nat → List Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, xs => (List.range xs.length).flatMap fun i =>
      (multi k (xs.drop i)).map (xs[i]!::·)

/-- A nonconstant range-sum-11 profile has deficits Z and extras E of
    the same cardinality. The first moment determines the last extra. -/
def pairsFor (Z : List Nat) : List (List Nat × List Nat) :=
    let supp := elems.filter (fun x => !Z.contains x)
    let t1 := mom Z 1
    let t2 := mom Z 2
    let t3 := mom Z 3
    (multi (Z.length-1) supp).filterMap fun es =>
      let x := (t1+11-mom es 1)%11
      if supp.contains x && es.all (· ≤ x) &&
          (mom es 2 + pow11 x 2)%11 == t2 &&
          (mom es 3 + pow11 x 3)%11 == t3 then
        some (Z,es++[x])
      else none

def counts (z e : List Nat) : List Nat :=
  elems.map fun x => if z.contains x then 0 else 1 + e.count x

def cost (v : List Nat) := v.foldl (fun u x => u + x*(x-1)/2) 0

def low (z e : List Nat) := mom z 4 == mom e 4

def valAt (v : List Nat) (x : Nat) := v[x%11]!

def affineImage (v : List Nat) (a b : Nat) := elems.map fun x => valAt v (a*x+b)

def orbit (v : List Nat) := (elems.drop 1).flatMap fun a => elems.map (affineImage v a)

def chi (x : Nat) := pow11 x 5

def profA := elems.map (fun x => (1+chi x)%11)
def profB := elems.map (fun x => 6*(1+chi x)%11)

def prof5 := [3,2,1,0,1,0,0,1,0,1,2]
def prof6 := [1,1,0,3,1,0,0,1,3,0,1]
def prof8 := [1,0,3,0,2,0,0,2,0,3,0]
def prof12 := [5,0,0,0,1,2,2,1,0,0,0]

def correct (ze : List Nat × List Nat) : Bool :=
  let (z,e) := ze
  let v := counts z e
  if low z e then (orbit profA ++ orbit profB).contains v
  else (orbit prof5 ++ orbit prof6 ++ orbit prof8 ++ orbit prof12).contains v

set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem check_0_1_2_3 : (pairsFor [0, 1, 2, 3]).all correct = true := by decide
theorem check_0_1_2_4 : (pairsFor [0, 1, 2, 4]).all correct = true := by decide
theorem check_0_1_2_5 : (pairsFor [0, 1, 2, 5]).all correct = true := by decide
theorem check_0_1_2_6 : (pairsFor [0, 1, 2, 6]).all correct = true := by decide
theorem check_0_1_2_7 : (pairsFor [0, 1, 2, 7]).all correct = true := by decide
theorem check_0_1_2_8 : (pairsFor [0, 1, 2, 8]).all correct = true := by decide
theorem check_0_1_2_9 : (pairsFor [0, 1, 2, 9]).all correct = true := by decide
theorem check_0_1_2_10 : (pairsFor [0, 1, 2, 10]).all correct = true := by decide
theorem check_0_1_3_4 : (pairsFor [0, 1, 3, 4]).all correct = true := by decide
theorem check_0_1_3_5 : (pairsFor [0, 1, 3, 5]).all correct = true := by decide
theorem check_0_1_3_6 : (pairsFor [0, 1, 3, 6]).all correct = true := by decide
theorem check_0_1_3_7 : (pairsFor [0, 1, 3, 7]).all correct = true := by decide
theorem check_0_1_3_8 : (pairsFor [0, 1, 3, 8]).all correct = true := by decide
theorem check_0_1_3_9 : (pairsFor [0, 1, 3, 9]).all correct = true := by decide
theorem check_0_1_3_10 : (pairsFor [0, 1, 3, 10]).all correct = true := by decide
theorem check_0_1_4_5 : (pairsFor [0, 1, 4, 5]).all correct = true := by decide
theorem check_0_1_4_6 : (pairsFor [0, 1, 4, 6]).all correct = true := by decide
theorem check_0_1_4_7 : (pairsFor [0, 1, 4, 7]).all correct = true := by decide
theorem check_0_1_4_8 : (pairsFor [0, 1, 4, 8]).all correct = true := by decide
theorem check_0_1_4_9 : (pairsFor [0, 1, 4, 9]).all correct = true := by decide
theorem check_0_1_4_10 : (pairsFor [0, 1, 4, 10]).all correct = true := by decide
theorem check_0_1_5_6 : (pairsFor [0, 1, 5, 6]).all correct = true := by decide
theorem check_0_1_5_7 : (pairsFor [0, 1, 5, 7]).all correct = true := by decide
theorem check_0_1_5_8 : (pairsFor [0, 1, 5, 8]).all correct = true := by decide
theorem check_0_1_5_9 : (pairsFor [0, 1, 5, 9]).all correct = true := by decide
theorem check_0_1_5_10 : (pairsFor [0, 1, 5, 10]).all correct = true := by decide
theorem check_0_1_6_7 : (pairsFor [0, 1, 6, 7]).all correct = true := by decide
theorem check_0_1_6_8 : (pairsFor [0, 1, 6, 8]).all correct = true := by decide
theorem check_0_1_6_9 : (pairsFor [0, 1, 6, 9]).all correct = true := by decide
theorem check_0_1_6_10 : (pairsFor [0, 1, 6, 10]).all correct = true := by decide
theorem check_0_1_7_8 : (pairsFor [0, 1, 7, 8]).all correct = true := by decide
theorem check_0_1_7_9 : (pairsFor [0, 1, 7, 9]).all correct = true := by decide
theorem check_0_1_7_10 : (pairsFor [0, 1, 7, 10]).all correct = true := by decide
theorem check_0_1_8_9 : (pairsFor [0, 1, 8, 9]).all correct = true := by decide
theorem check_0_1_8_10 : (pairsFor [0, 1, 8, 10]).all correct = true := by decide
theorem check_0_1_9_10 : (pairsFor [0, 1, 9, 10]).all correct = true := by decide
def cases4 : List (List Nat) := [[0, 1, 2, 3], [0, 1, 2, 4], [0, 1, 2, 5], [0, 1, 2, 6], [0, 1, 2, 7], [0, 1, 2, 8], [0, 1, 2, 9], [0, 1, 2, 10], [0, 1, 3, 4], [0, 1, 3, 5], [0, 1, 3, 6], [0, 1, 3, 7], [0, 1, 3, 8], [0, 1, 3, 9], [0, 1, 3, 10], [0, 1, 4, 5], [0, 1, 4, 6], [0, 1, 4, 7], [0, 1, 4, 8], [0, 1, 4, 9], [0, 1, 4, 10], [0, 1, 5, 6], [0, 1, 5, 7], [0, 1, 5, 8], [0, 1, 5, 9], [0, 1, 5, 10], [0, 1, 6, 7], [0, 1, 6, 8], [0, 1, 6, 9], [0, 1, 6, 10], [0, 1, 7, 8], [0, 1, 7, 9], [0, 1, 7, 10], [0, 1, 8, 9], [0, 1, 8, 10], [0, 1, 9, 10]]
theorem cover4 : cases4 = (choose 2 (elems.drop 2)).map (fun zs => 0::1::zs) := by decide
theorem classify4 : cases4.all (fun Z => (pairsFor Z).all correct) = true := by
  simp only [cases4, List.all_cons, List.all_nil, check_0_1_2_3, check_0_1_2_4, check_0_1_2_5, check_0_1_2_6, check_0_1_2_7, check_0_1_2_8, check_0_1_2_9, check_0_1_2_10, check_0_1_3_4, check_0_1_3_5, check_0_1_3_6, check_0_1_3_7, check_0_1_3_8, check_0_1_3_9, check_0_1_3_10, check_0_1_4_5, check_0_1_4_6, check_0_1_4_7, check_0_1_4_8, check_0_1_4_9, check_0_1_4_10, check_0_1_5_6, check_0_1_5_7, check_0_1_5_8, check_0_1_5_9, check_0_1_5_10, check_0_1_6_7, check_0_1_6_8, check_0_1_6_9, check_0_1_6_10, check_0_1_7_8, check_0_1_7_9, check_0_1_7_10, check_0_1_8_9, check_0_1_8_10, check_0_1_9_10, Bool.true_and]

theorem check_0_1_2_3_4 : (pairsFor [0, 1, 2, 3, 4]).all correct = true := by decide
theorem check_0_1_2_3_5 : (pairsFor [0, 1, 2, 3, 5]).all correct = true := by decide
theorem check_0_1_2_3_6 : (pairsFor [0, 1, 2, 3, 6]).all correct = true := by decide
theorem check_0_1_2_3_7 : (pairsFor [0, 1, 2, 3, 7]).all correct = true := by decide
theorem check_0_1_2_3_8 : (pairsFor [0, 1, 2, 3, 8]).all correct = true := by decide
theorem check_0_1_2_3_9 : (pairsFor [0, 1, 2, 3, 9]).all correct = true := by decide
theorem check_0_1_2_3_10 : (pairsFor [0, 1, 2, 3, 10]).all correct = true := by decide
theorem check_0_1_2_4_5 : (pairsFor [0, 1, 2, 4, 5]).all correct = true := by decide
theorem check_0_1_2_4_6 : (pairsFor [0, 1, 2, 4, 6]).all correct = true := by decide
theorem check_0_1_2_4_7 : (pairsFor [0, 1, 2, 4, 7]).all correct = true := by decide
theorem check_0_1_2_4_8 : (pairsFor [0, 1, 2, 4, 8]).all correct = true := by decide
theorem check_0_1_2_4_9 : (pairsFor [0, 1, 2, 4, 9]).all correct = true := by decide
theorem check_0_1_2_4_10 : (pairsFor [0, 1, 2, 4, 10]).all correct = true := by decide
theorem check_0_1_2_5_6 : (pairsFor [0, 1, 2, 5, 6]).all correct = true := by decide
theorem check_0_1_2_5_7 : (pairsFor [0, 1, 2, 5, 7]).all correct = true := by decide
theorem check_0_1_2_5_8 : (pairsFor [0, 1, 2, 5, 8]).all correct = true := by decide
theorem check_0_1_2_5_9 : (pairsFor [0, 1, 2, 5, 9]).all correct = true := by decide
theorem check_0_1_2_5_10 : (pairsFor [0, 1, 2, 5, 10]).all correct = true := by decide
theorem check_0_1_2_6_7 : (pairsFor [0, 1, 2, 6, 7]).all correct = true := by decide
theorem check_0_1_2_6_8 : (pairsFor [0, 1, 2, 6, 8]).all correct = true := by decide
theorem check_0_1_2_6_9 : (pairsFor [0, 1, 2, 6, 9]).all correct = true := by decide
theorem check_0_1_2_6_10 : (pairsFor [0, 1, 2, 6, 10]).all correct = true := by decide
theorem check_0_1_2_7_8 : (pairsFor [0, 1, 2, 7, 8]).all correct = true := by decide
theorem check_0_1_2_7_9 : (pairsFor [0, 1, 2, 7, 9]).all correct = true := by decide
theorem check_0_1_2_7_10 : (pairsFor [0, 1, 2, 7, 10]).all correct = true := by decide
theorem check_0_1_2_8_9 : (pairsFor [0, 1, 2, 8, 9]).all correct = true := by decide
theorem check_0_1_2_8_10 : (pairsFor [0, 1, 2, 8, 10]).all correct = true := by decide
theorem check_0_1_2_9_10 : (pairsFor [0, 1, 2, 9, 10]).all correct = true := by decide
theorem check_0_1_3_4_5 : (pairsFor [0, 1, 3, 4, 5]).all correct = true := by decide
theorem check_0_1_3_4_6 : (pairsFor [0, 1, 3, 4, 6]).all correct = true := by decide
theorem check_0_1_3_4_7 : (pairsFor [0, 1, 3, 4, 7]).all correct = true := by decide
theorem check_0_1_3_4_8 : (pairsFor [0, 1, 3, 4, 8]).all correct = true := by decide
theorem check_0_1_3_4_9 : (pairsFor [0, 1, 3, 4, 9]).all correct = true := by decide
theorem check_0_1_3_4_10 : (pairsFor [0, 1, 3, 4, 10]).all correct = true := by decide
theorem check_0_1_3_5_6 : (pairsFor [0, 1, 3, 5, 6]).all correct = true := by decide
theorem check_0_1_3_5_7 : (pairsFor [0, 1, 3, 5, 7]).all correct = true := by decide
theorem check_0_1_3_5_8 : (pairsFor [0, 1, 3, 5, 8]).all correct = true := by decide
theorem check_0_1_3_5_9 : (pairsFor [0, 1, 3, 5, 9]).all correct = true := by decide
theorem check_0_1_3_5_10 : (pairsFor [0, 1, 3, 5, 10]).all correct = true := by decide
theorem check_0_1_3_6_7 : (pairsFor [0, 1, 3, 6, 7]).all correct = true := by decide
theorem check_0_1_3_6_8 : (pairsFor [0, 1, 3, 6, 8]).all correct = true := by decide
theorem check_0_1_3_6_9 : (pairsFor [0, 1, 3, 6, 9]).all correct = true := by decide
theorem check_0_1_3_6_10 : (pairsFor [0, 1, 3, 6, 10]).all correct = true := by decide
theorem check_0_1_3_7_8 : (pairsFor [0, 1, 3, 7, 8]).all correct = true := by decide
theorem check_0_1_3_7_9 : (pairsFor [0, 1, 3, 7, 9]).all correct = true := by decide
theorem check_0_1_3_7_10 : (pairsFor [0, 1, 3, 7, 10]).all correct = true := by decide
theorem check_0_1_3_8_9 : (pairsFor [0, 1, 3, 8, 9]).all correct = true := by decide
theorem check_0_1_3_8_10 : (pairsFor [0, 1, 3, 8, 10]).all correct = true := by decide
theorem check_0_1_3_9_10 : (pairsFor [0, 1, 3, 9, 10]).all correct = true := by decide
theorem check_0_1_4_5_6 : (pairsFor [0, 1, 4, 5, 6]).all correct = true := by decide
theorem check_0_1_4_5_7 : (pairsFor [0, 1, 4, 5, 7]).all correct = true := by decide
theorem check_0_1_4_5_8 : (pairsFor [0, 1, 4, 5, 8]).all correct = true := by decide
theorem check_0_1_4_5_9 : (pairsFor [0, 1, 4, 5, 9]).all correct = true := by decide
theorem check_0_1_4_5_10 : (pairsFor [0, 1, 4, 5, 10]).all correct = true := by decide
theorem check_0_1_4_6_7 : (pairsFor [0, 1, 4, 6, 7]).all correct = true := by decide
theorem check_0_1_4_6_8 : (pairsFor [0, 1, 4, 6, 8]).all correct = true := by decide
theorem check_0_1_4_6_9 : (pairsFor [0, 1, 4, 6, 9]).all correct = true := by decide
theorem check_0_1_4_6_10 : (pairsFor [0, 1, 4, 6, 10]).all correct = true := by decide
theorem check_0_1_4_7_8 : (pairsFor [0, 1, 4, 7, 8]).all correct = true := by decide
theorem check_0_1_4_7_9 : (pairsFor [0, 1, 4, 7, 9]).all correct = true := by decide
theorem check_0_1_4_7_10 : (pairsFor [0, 1, 4, 7, 10]).all correct = true := by decide
theorem check_0_1_4_8_9 : (pairsFor [0, 1, 4, 8, 9]).all correct = true := by decide
theorem check_0_1_4_8_10 : (pairsFor [0, 1, 4, 8, 10]).all correct = true := by decide
theorem check_0_1_4_9_10 : (pairsFor [0, 1, 4, 9, 10]).all correct = true := by decide
theorem check_0_1_5_6_7 : (pairsFor [0, 1, 5, 6, 7]).all correct = true := by decide
theorem check_0_1_5_6_8 : (pairsFor [0, 1, 5, 6, 8]).all correct = true := by decide
theorem check_0_1_5_6_9 : (pairsFor [0, 1, 5, 6, 9]).all correct = true := by decide
theorem check_0_1_5_6_10 : (pairsFor [0, 1, 5, 6, 10]).all correct = true := by decide
theorem check_0_1_5_7_8 : (pairsFor [0, 1, 5, 7, 8]).all correct = true := by decide
theorem check_0_1_5_7_9 : (pairsFor [0, 1, 5, 7, 9]).all correct = true := by decide
theorem check_0_1_5_7_10 : (pairsFor [0, 1, 5, 7, 10]).all correct = true := by decide
theorem check_0_1_5_8_9 : (pairsFor [0, 1, 5, 8, 9]).all correct = true := by decide
theorem check_0_1_5_8_10 : (pairsFor [0, 1, 5, 8, 10]).all correct = true := by decide
theorem check_0_1_5_9_10 : (pairsFor [0, 1, 5, 9, 10]).all correct = true := by decide
theorem check_0_1_6_7_8 : (pairsFor [0, 1, 6, 7, 8]).all correct = true := by decide
theorem check_0_1_6_7_9 : (pairsFor [0, 1, 6, 7, 9]).all correct = true := by decide
theorem check_0_1_6_7_10 : (pairsFor [0, 1, 6, 7, 10]).all correct = true := by decide
theorem check_0_1_6_8_9 : (pairsFor [0, 1, 6, 8, 9]).all correct = true := by decide
theorem check_0_1_6_8_10 : (pairsFor [0, 1, 6, 8, 10]).all correct = true := by decide
theorem check_0_1_6_9_10 : (pairsFor [0, 1, 6, 9, 10]).all correct = true := by decide
theorem check_0_1_7_8_9 : (pairsFor [0, 1, 7, 8, 9]).all correct = true := by decide
theorem check_0_1_7_8_10 : (pairsFor [0, 1, 7, 8, 10]).all correct = true := by decide
theorem check_0_1_7_9_10 : (pairsFor [0, 1, 7, 9, 10]).all correct = true := by decide
theorem check_0_1_8_9_10 : (pairsFor [0, 1, 8, 9, 10]).all correct = true := by decide
def cases5 : List (List Nat) := [[0, 1, 2, 3, 4], [0, 1, 2, 3, 5], [0, 1, 2, 3, 6], [0, 1, 2, 3, 7], [0, 1, 2, 3, 8], [0, 1, 2, 3, 9], [0, 1, 2, 3, 10], [0, 1, 2, 4, 5], [0, 1, 2, 4, 6], [0, 1, 2, 4, 7], [0, 1, 2, 4, 8], [0, 1, 2, 4, 9], [0, 1, 2, 4, 10], [0, 1, 2, 5, 6], [0, 1, 2, 5, 7], [0, 1, 2, 5, 8], [0, 1, 2, 5, 9], [0, 1, 2, 5, 10], [0, 1, 2, 6, 7], [0, 1, 2, 6, 8], [0, 1, 2, 6, 9], [0, 1, 2, 6, 10], [0, 1, 2, 7, 8], [0, 1, 2, 7, 9], [0, 1, 2, 7, 10], [0, 1, 2, 8, 9], [0, 1, 2, 8, 10], [0, 1, 2, 9, 10], [0, 1, 3, 4, 5], [0, 1, 3, 4, 6], [0, 1, 3, 4, 7], [0, 1, 3, 4, 8], [0, 1, 3, 4, 9], [0, 1, 3, 4, 10], [0, 1, 3, 5, 6], [0, 1, 3, 5, 7], [0, 1, 3, 5, 8], [0, 1, 3, 5, 9], [0, 1, 3, 5, 10], [0, 1, 3, 6, 7], [0, 1, 3, 6, 8], [0, 1, 3, 6, 9], [0, 1, 3, 6, 10], [0, 1, 3, 7, 8], [0, 1, 3, 7, 9], [0, 1, 3, 7, 10], [0, 1, 3, 8, 9], [0, 1, 3, 8, 10], [0, 1, 3, 9, 10], [0, 1, 4, 5, 6], [0, 1, 4, 5, 7], [0, 1, 4, 5, 8], [0, 1, 4, 5, 9], [0, 1, 4, 5, 10], [0, 1, 4, 6, 7], [0, 1, 4, 6, 8], [0, 1, 4, 6, 9], [0, 1, 4, 6, 10], [0, 1, 4, 7, 8], [0, 1, 4, 7, 9], [0, 1, 4, 7, 10], [0, 1, 4, 8, 9], [0, 1, 4, 8, 10], [0, 1, 4, 9, 10], [0, 1, 5, 6, 7], [0, 1, 5, 6, 8], [0, 1, 5, 6, 9], [0, 1, 5, 6, 10], [0, 1, 5, 7, 8], [0, 1, 5, 7, 9], [0, 1, 5, 7, 10], [0, 1, 5, 8, 9], [0, 1, 5, 8, 10], [0, 1, 5, 9, 10], [0, 1, 6, 7, 8], [0, 1, 6, 7, 9], [0, 1, 6, 7, 10], [0, 1, 6, 8, 9], [0, 1, 6, 8, 10], [0, 1, 6, 9, 10], [0, 1, 7, 8, 9], [0, 1, 7, 8, 10], [0, 1, 7, 9, 10], [0, 1, 8, 9, 10]]
theorem cover5 : cases5 = (choose 3 (elems.drop 2)).map (fun zs => 0::1::zs) := by decide
theorem classify5 : cases5.all (fun Z => (pairsFor Z).all correct) = true := by
  simp only [cases5, List.all_cons, List.all_nil, check_0_1_2_3_4, check_0_1_2_3_5, check_0_1_2_3_6, check_0_1_2_3_7, check_0_1_2_3_8, check_0_1_2_3_9, check_0_1_2_3_10, check_0_1_2_4_5, check_0_1_2_4_6, check_0_1_2_4_7, check_0_1_2_4_8, check_0_1_2_4_9, check_0_1_2_4_10, check_0_1_2_5_6, check_0_1_2_5_7, check_0_1_2_5_8, check_0_1_2_5_9, check_0_1_2_5_10, check_0_1_2_6_7, check_0_1_2_6_8, check_0_1_2_6_9, check_0_1_2_6_10, check_0_1_2_7_8, check_0_1_2_7_9, check_0_1_2_7_10, check_0_1_2_8_9, check_0_1_2_8_10, check_0_1_2_9_10, check_0_1_3_4_5, check_0_1_3_4_6, check_0_1_3_4_7, check_0_1_3_4_8, check_0_1_3_4_9, check_0_1_3_4_10, check_0_1_3_5_6, check_0_1_3_5_7, check_0_1_3_5_8, check_0_1_3_5_9, check_0_1_3_5_10, check_0_1_3_6_7, check_0_1_3_6_8, check_0_1_3_6_9, check_0_1_3_6_10, check_0_1_3_7_8, check_0_1_3_7_9, check_0_1_3_7_10, check_0_1_3_8_9, check_0_1_3_8_10, check_0_1_3_9_10, check_0_1_4_5_6, check_0_1_4_5_7, check_0_1_4_5_8, check_0_1_4_5_9, check_0_1_4_5_10, check_0_1_4_6_7, check_0_1_4_6_8, check_0_1_4_6_9, check_0_1_4_6_10, check_0_1_4_7_8, check_0_1_4_7_9, check_0_1_4_7_10, check_0_1_4_8_9, check_0_1_4_8_10, check_0_1_4_9_10, check_0_1_5_6_7, check_0_1_5_6_8, check_0_1_5_6_9, check_0_1_5_6_10, check_0_1_5_7_8, check_0_1_5_7_9, check_0_1_5_7_10, check_0_1_5_8_9, check_0_1_5_8_10, check_0_1_5_9_10, check_0_1_6_7_8, check_0_1_6_7_9, check_0_1_6_7_10, check_0_1_6_8_9, check_0_1_6_8_10, check_0_1_6_9_10, check_0_1_7_8_9, check_0_1_7_8_10, check_0_1_7_9_10, check_0_1_8_9_10, Bool.true_and]

theorem check_0_1_2_3_4_5 : (pairsFor [0, 1, 2, 3, 4, 5]).all correct = true := by decide
theorem check_0_1_2_3_4_6 : (pairsFor [0, 1, 2, 3, 4, 6]).all correct = true := by decide
theorem check_0_1_2_3_4_7 : (pairsFor [0, 1, 2, 3, 4, 7]).all correct = true := by decide
theorem check_0_1_2_3_4_8 : (pairsFor [0, 1, 2, 3, 4, 8]).all correct = true := by decide
theorem check_0_1_2_3_4_9 : (pairsFor [0, 1, 2, 3, 4, 9]).all correct = true := by decide
theorem check_0_1_2_3_4_10 : (pairsFor [0, 1, 2, 3, 4, 10]).all correct = true := by decide
theorem check_0_1_2_3_5_6 : (pairsFor [0, 1, 2, 3, 5, 6]).all correct = true := by decide
theorem check_0_1_2_3_5_7 : (pairsFor [0, 1, 2, 3, 5, 7]).all correct = true := by decide
theorem check_0_1_2_3_5_8 : (pairsFor [0, 1, 2, 3, 5, 8]).all correct = true := by decide
theorem check_0_1_2_3_5_9 : (pairsFor [0, 1, 2, 3, 5, 9]).all correct = true := by decide
theorem check_0_1_2_3_5_10 : (pairsFor [0, 1, 2, 3, 5, 10]).all correct = true := by decide
theorem check_0_1_2_3_6_7 : (pairsFor [0, 1, 2, 3, 6, 7]).all correct = true := by decide
theorem check_0_1_2_3_6_8 : (pairsFor [0, 1, 2, 3, 6, 8]).all correct = true := by decide
theorem check_0_1_2_3_6_9 : (pairsFor [0, 1, 2, 3, 6, 9]).all correct = true := by decide
theorem check_0_1_2_3_6_10 : (pairsFor [0, 1, 2, 3, 6, 10]).all correct = true := by decide
theorem check_0_1_2_3_7_8 : (pairsFor [0, 1, 2, 3, 7, 8]).all correct = true := by decide
theorem check_0_1_2_3_7_9 : (pairsFor [0, 1, 2, 3, 7, 9]).all correct = true := by decide
theorem check_0_1_2_3_7_10 : (pairsFor [0, 1, 2, 3, 7, 10]).all correct = true := by decide
theorem check_0_1_2_3_8_9 : (pairsFor [0, 1, 2, 3, 8, 9]).all correct = true := by decide
theorem check_0_1_2_3_8_10 : (pairsFor [0, 1, 2, 3, 8, 10]).all correct = true := by decide
theorem check_0_1_2_3_9_10 : (pairsFor [0, 1, 2, 3, 9, 10]).all correct = true := by decide
theorem check_0_1_2_4_5_6 : (pairsFor [0, 1, 2, 4, 5, 6]).all correct = true := by decide
theorem check_0_1_2_4_5_7 : (pairsFor [0, 1, 2, 4, 5, 7]).all correct = true := by decide
theorem check_0_1_2_4_5_8 : (pairsFor [0, 1, 2, 4, 5, 8]).all correct = true := by decide
theorem check_0_1_2_4_5_9 : (pairsFor [0, 1, 2, 4, 5, 9]).all correct = true := by decide
theorem check_0_1_2_4_5_10 : (pairsFor [0, 1, 2, 4, 5, 10]).all correct = true := by decide
theorem check_0_1_2_4_6_7 : (pairsFor [0, 1, 2, 4, 6, 7]).all correct = true := by decide
theorem check_0_1_2_4_6_8 : (pairsFor [0, 1, 2, 4, 6, 8]).all correct = true := by decide
theorem check_0_1_2_4_6_9 : (pairsFor [0, 1, 2, 4, 6, 9]).all correct = true := by decide
theorem check_0_1_2_4_6_10 : (pairsFor [0, 1, 2, 4, 6, 10]).all correct = true := by decide
theorem check_0_1_2_4_7_8 : (pairsFor [0, 1, 2, 4, 7, 8]).all correct = true := by decide
theorem check_0_1_2_4_7_9 : (pairsFor [0, 1, 2, 4, 7, 9]).all correct = true := by decide
theorem check_0_1_2_4_7_10 : (pairsFor [0, 1, 2, 4, 7, 10]).all correct = true := by decide
theorem check_0_1_2_4_8_9 : (pairsFor [0, 1, 2, 4, 8, 9]).all correct = true := by decide
theorem check_0_1_2_4_8_10 : (pairsFor [0, 1, 2, 4, 8, 10]).all correct = true := by decide
theorem check_0_1_2_4_9_10 : (pairsFor [0, 1, 2, 4, 9, 10]).all correct = true := by decide
theorem check_0_1_2_5_6_7 : (pairsFor [0, 1, 2, 5, 6, 7]).all correct = true := by decide
theorem check_0_1_2_5_6_8 : (pairsFor [0, 1, 2, 5, 6, 8]).all correct = true := by decide
theorem check_0_1_2_5_6_9 : (pairsFor [0, 1, 2, 5, 6, 9]).all correct = true := by decide
theorem check_0_1_2_5_6_10 : (pairsFor [0, 1, 2, 5, 6, 10]).all correct = true := by decide
theorem check_0_1_2_5_7_8 : (pairsFor [0, 1, 2, 5, 7, 8]).all correct = true := by decide
theorem check_0_1_2_5_7_9 : (pairsFor [0, 1, 2, 5, 7, 9]).all correct = true := by decide
theorem check_0_1_2_5_7_10 : (pairsFor [0, 1, 2, 5, 7, 10]).all correct = true := by decide
theorem check_0_1_2_5_8_9 : (pairsFor [0, 1, 2, 5, 8, 9]).all correct = true := by decide
theorem check_0_1_2_5_8_10 : (pairsFor [0, 1, 2, 5, 8, 10]).all correct = true := by decide
theorem check_0_1_2_5_9_10 : (pairsFor [0, 1, 2, 5, 9, 10]).all correct = true := by decide
theorem check_0_1_2_6_7_8 : (pairsFor [0, 1, 2, 6, 7, 8]).all correct = true := by decide
theorem check_0_1_2_6_7_9 : (pairsFor [0, 1, 2, 6, 7, 9]).all correct = true := by decide
theorem check_0_1_2_6_7_10 : (pairsFor [0, 1, 2, 6, 7, 10]).all correct = true := by decide
theorem check_0_1_2_6_8_9 : (pairsFor [0, 1, 2, 6, 8, 9]).all correct = true := by decide
theorem check_0_1_2_6_8_10 : (pairsFor [0, 1, 2, 6, 8, 10]).all correct = true := by decide
theorem check_0_1_2_6_9_10 : (pairsFor [0, 1, 2, 6, 9, 10]).all correct = true := by decide
theorem check_0_1_2_7_8_9 : (pairsFor [0, 1, 2, 7, 8, 9]).all correct = true := by decide
theorem check_0_1_2_7_8_10 : (pairsFor [0, 1, 2, 7, 8, 10]).all correct = true := by decide
theorem check_0_1_2_7_9_10 : (pairsFor [0, 1, 2, 7, 9, 10]).all correct = true := by decide
theorem check_0_1_2_8_9_10 : (pairsFor [0, 1, 2, 8, 9, 10]).all correct = true := by decide
theorem check_0_1_3_4_5_6 : (pairsFor [0, 1, 3, 4, 5, 6]).all correct = true := by decide
theorem check_0_1_3_4_5_7 : (pairsFor [0, 1, 3, 4, 5, 7]).all correct = true := by decide
theorem check_0_1_3_4_5_8 : (pairsFor [0, 1, 3, 4, 5, 8]).all correct = true := by decide
theorem check_0_1_3_4_5_9 : (pairsFor [0, 1, 3, 4, 5, 9]).all correct = true := by decide
theorem check_0_1_3_4_5_10 : (pairsFor [0, 1, 3, 4, 5, 10]).all correct = true := by decide
theorem check_0_1_3_4_6_7 : (pairsFor [0, 1, 3, 4, 6, 7]).all correct = true := by decide
theorem check_0_1_3_4_6_8 : (pairsFor [0, 1, 3, 4, 6, 8]).all correct = true := by decide
theorem check_0_1_3_4_6_9 : (pairsFor [0, 1, 3, 4, 6, 9]).all correct = true := by decide
theorem check_0_1_3_4_6_10 : (pairsFor [0, 1, 3, 4, 6, 10]).all correct = true := by decide
theorem check_0_1_3_4_7_8 : (pairsFor [0, 1, 3, 4, 7, 8]).all correct = true := by decide
theorem check_0_1_3_4_7_9 : (pairsFor [0, 1, 3, 4, 7, 9]).all correct = true := by decide
theorem check_0_1_3_4_7_10 : (pairsFor [0, 1, 3, 4, 7, 10]).all correct = true := by decide
theorem check_0_1_3_4_8_9 : (pairsFor [0, 1, 3, 4, 8, 9]).all correct = true := by decide
theorem check_0_1_3_4_8_10 : (pairsFor [0, 1, 3, 4, 8, 10]).all correct = true := by decide
theorem check_0_1_3_4_9_10 : (pairsFor [0, 1, 3, 4, 9, 10]).all correct = true := by decide
theorem check_0_1_3_5_6_7 : (pairsFor [0, 1, 3, 5, 6, 7]).all correct = true := by decide
theorem check_0_1_3_5_6_8 : (pairsFor [0, 1, 3, 5, 6, 8]).all correct = true := by decide
theorem check_0_1_3_5_6_9 : (pairsFor [0, 1, 3, 5, 6, 9]).all correct = true := by decide
theorem check_0_1_3_5_6_10 : (pairsFor [0, 1, 3, 5, 6, 10]).all correct = true := by decide
theorem check_0_1_3_5_7_8 : (pairsFor [0, 1, 3, 5, 7, 8]).all correct = true := by decide
theorem check_0_1_3_5_7_9 : (pairsFor [0, 1, 3, 5, 7, 9]).all correct = true := by decide
theorem check_0_1_3_5_7_10 : (pairsFor [0, 1, 3, 5, 7, 10]).all correct = true := by decide
theorem check_0_1_3_5_8_9 : (pairsFor [0, 1, 3, 5, 8, 9]).all correct = true := by decide
theorem check_0_1_3_5_8_10 : (pairsFor [0, 1, 3, 5, 8, 10]).all correct = true := by decide
theorem check_0_1_3_5_9_10 : (pairsFor [0, 1, 3, 5, 9, 10]).all correct = true := by decide
theorem check_0_1_3_6_7_8 : (pairsFor [0, 1, 3, 6, 7, 8]).all correct = true := by decide
theorem check_0_1_3_6_7_9 : (pairsFor [0, 1, 3, 6, 7, 9]).all correct = true := by decide
theorem check_0_1_3_6_7_10 : (pairsFor [0, 1, 3, 6, 7, 10]).all correct = true := by decide
theorem check_0_1_3_6_8_9 : (pairsFor [0, 1, 3, 6, 8, 9]).all correct = true := by decide
theorem check_0_1_3_6_8_10 : (pairsFor [0, 1, 3, 6, 8, 10]).all correct = true := by decide
theorem check_0_1_3_6_9_10 : (pairsFor [0, 1, 3, 6, 9, 10]).all correct = true := by decide
theorem check_0_1_3_7_8_9 : (pairsFor [0, 1, 3, 7, 8, 9]).all correct = true := by decide
theorem check_0_1_3_7_8_10 : (pairsFor [0, 1, 3, 7, 8, 10]).all correct = true := by decide
theorem check_0_1_3_7_9_10 : (pairsFor [0, 1, 3, 7, 9, 10]).all correct = true := by decide
theorem check_0_1_3_8_9_10 : (pairsFor [0, 1, 3, 8, 9, 10]).all correct = true := by decide
theorem check_0_1_4_5_6_7 : (pairsFor [0, 1, 4, 5, 6, 7]).all correct = true := by decide
theorem check_0_1_4_5_6_8 : (pairsFor [0, 1, 4, 5, 6, 8]).all correct = true := by decide
theorem check_0_1_4_5_6_9 : (pairsFor [0, 1, 4, 5, 6, 9]).all correct = true := by decide
theorem check_0_1_4_5_6_10 : (pairsFor [0, 1, 4, 5, 6, 10]).all correct = true := by decide
theorem check_0_1_4_5_7_8 : (pairsFor [0, 1, 4, 5, 7, 8]).all correct = true := by decide
theorem check_0_1_4_5_7_9 : (pairsFor [0, 1, 4, 5, 7, 9]).all correct = true := by decide
theorem check_0_1_4_5_7_10 : (pairsFor [0, 1, 4, 5, 7, 10]).all correct = true := by decide
theorem check_0_1_4_5_8_9 : (pairsFor [0, 1, 4, 5, 8, 9]).all correct = true := by decide
theorem check_0_1_4_5_8_10 : (pairsFor [0, 1, 4, 5, 8, 10]).all correct = true := by decide
theorem check_0_1_4_5_9_10 : (pairsFor [0, 1, 4, 5, 9, 10]).all correct = true := by decide
theorem check_0_1_4_6_7_8 : (pairsFor [0, 1, 4, 6, 7, 8]).all correct = true := by decide
theorem check_0_1_4_6_7_9 : (pairsFor [0, 1, 4, 6, 7, 9]).all correct = true := by decide
theorem check_0_1_4_6_7_10 : (pairsFor [0, 1, 4, 6, 7, 10]).all correct = true := by decide
theorem check_0_1_4_6_8_9 : (pairsFor [0, 1, 4, 6, 8, 9]).all correct = true := by decide
theorem check_0_1_4_6_8_10 : (pairsFor [0, 1, 4, 6, 8, 10]).all correct = true := by decide
theorem check_0_1_4_6_9_10 : (pairsFor [0, 1, 4, 6, 9, 10]).all correct = true := by decide
theorem check_0_1_4_7_8_9 : (pairsFor [0, 1, 4, 7, 8, 9]).all correct = true := by decide
theorem check_0_1_4_7_8_10 : (pairsFor [0, 1, 4, 7, 8, 10]).all correct = true := by decide
theorem check_0_1_4_7_9_10 : (pairsFor [0, 1, 4, 7, 9, 10]).all correct = true := by decide
theorem check_0_1_4_8_9_10 : (pairsFor [0, 1, 4, 8, 9, 10]).all correct = true := by decide
theorem check_0_1_5_6_7_8 : (pairsFor [0, 1, 5, 6, 7, 8]).all correct = true := by decide
theorem check_0_1_5_6_7_9 : (pairsFor [0, 1, 5, 6, 7, 9]).all correct = true := by decide
theorem check_0_1_5_6_7_10 : (pairsFor [0, 1, 5, 6, 7, 10]).all correct = true := by decide
theorem check_0_1_5_6_8_9 : (pairsFor [0, 1, 5, 6, 8, 9]).all correct = true := by decide
theorem check_0_1_5_6_8_10 : (pairsFor [0, 1, 5, 6, 8, 10]).all correct = true := by decide
theorem check_0_1_5_6_9_10 : (pairsFor [0, 1, 5, 6, 9, 10]).all correct = true := by decide
theorem check_0_1_5_7_8_9 : (pairsFor [0, 1, 5, 7, 8, 9]).all correct = true := by decide
theorem check_0_1_5_7_8_10 : (pairsFor [0, 1, 5, 7, 8, 10]).all correct = true := by decide
theorem check_0_1_5_7_9_10 : (pairsFor [0, 1, 5, 7, 9, 10]).all correct = true := by decide
theorem check_0_1_5_8_9_10 : (pairsFor [0, 1, 5, 8, 9, 10]).all correct = true := by decide
theorem check_0_1_6_7_8_9 : (pairsFor [0, 1, 6, 7, 8, 9]).all correct = true := by decide
theorem check_0_1_6_7_8_10 : (pairsFor [0, 1, 6, 7, 8, 10]).all correct = true := by decide
theorem check_0_1_6_7_9_10 : (pairsFor [0, 1, 6, 7, 9, 10]).all correct = true := by decide
theorem check_0_1_6_8_9_10 : (pairsFor [0, 1, 6, 8, 9, 10]).all correct = true := by decide
theorem check_0_1_7_8_9_10 : (pairsFor [0, 1, 7, 8, 9, 10]).all correct = true := by decide
def cases6 : List (List Nat) := [[0, 1, 2, 3, 4, 5], [0, 1, 2, 3, 4, 6], [0, 1, 2, 3, 4, 7], [0, 1, 2, 3, 4, 8], [0, 1, 2, 3, 4, 9], [0, 1, 2, 3, 4, 10], [0, 1, 2, 3, 5, 6], [0, 1, 2, 3, 5, 7], [0, 1, 2, 3, 5, 8], [0, 1, 2, 3, 5, 9], [0, 1, 2, 3, 5, 10], [0, 1, 2, 3, 6, 7], [0, 1, 2, 3, 6, 8], [0, 1, 2, 3, 6, 9], [0, 1, 2, 3, 6, 10], [0, 1, 2, 3, 7, 8], [0, 1, 2, 3, 7, 9], [0, 1, 2, 3, 7, 10], [0, 1, 2, 3, 8, 9], [0, 1, 2, 3, 8, 10], [0, 1, 2, 3, 9, 10], [0, 1, 2, 4, 5, 6], [0, 1, 2, 4, 5, 7], [0, 1, 2, 4, 5, 8], [0, 1, 2, 4, 5, 9], [0, 1, 2, 4, 5, 10], [0, 1, 2, 4, 6, 7], [0, 1, 2, 4, 6, 8], [0, 1, 2, 4, 6, 9], [0, 1, 2, 4, 6, 10], [0, 1, 2, 4, 7, 8], [0, 1, 2, 4, 7, 9], [0, 1, 2, 4, 7, 10], [0, 1, 2, 4, 8, 9], [0, 1, 2, 4, 8, 10], [0, 1, 2, 4, 9, 10], [0, 1, 2, 5, 6, 7], [0, 1, 2, 5, 6, 8], [0, 1, 2, 5, 6, 9], [0, 1, 2, 5, 6, 10], [0, 1, 2, 5, 7, 8], [0, 1, 2, 5, 7, 9], [0, 1, 2, 5, 7, 10], [0, 1, 2, 5, 8, 9], [0, 1, 2, 5, 8, 10], [0, 1, 2, 5, 9, 10], [0, 1, 2, 6, 7, 8], [0, 1, 2, 6, 7, 9], [0, 1, 2, 6, 7, 10], [0, 1, 2, 6, 8, 9], [0, 1, 2, 6, 8, 10], [0, 1, 2, 6, 9, 10], [0, 1, 2, 7, 8, 9], [0, 1, 2, 7, 8, 10], [0, 1, 2, 7, 9, 10], [0, 1, 2, 8, 9, 10], [0, 1, 3, 4, 5, 6], [0, 1, 3, 4, 5, 7], [0, 1, 3, 4, 5, 8], [0, 1, 3, 4, 5, 9], [0, 1, 3, 4, 5, 10], [0, 1, 3, 4, 6, 7], [0, 1, 3, 4, 6, 8], [0, 1, 3, 4, 6, 9], [0, 1, 3, 4, 6, 10], [0, 1, 3, 4, 7, 8], [0, 1, 3, 4, 7, 9], [0, 1, 3, 4, 7, 10], [0, 1, 3, 4, 8, 9], [0, 1, 3, 4, 8, 10], [0, 1, 3, 4, 9, 10], [0, 1, 3, 5, 6, 7], [0, 1, 3, 5, 6, 8], [0, 1, 3, 5, 6, 9], [0, 1, 3, 5, 6, 10], [0, 1, 3, 5, 7, 8], [0, 1, 3, 5, 7, 9], [0, 1, 3, 5, 7, 10], [0, 1, 3, 5, 8, 9], [0, 1, 3, 5, 8, 10], [0, 1, 3, 5, 9, 10], [0, 1, 3, 6, 7, 8], [0, 1, 3, 6, 7, 9], [0, 1, 3, 6, 7, 10], [0, 1, 3, 6, 8, 9], [0, 1, 3, 6, 8, 10], [0, 1, 3, 6, 9, 10], [0, 1, 3, 7, 8, 9], [0, 1, 3, 7, 8, 10], [0, 1, 3, 7, 9, 10], [0, 1, 3, 8, 9, 10], [0, 1, 4, 5, 6, 7], [0, 1, 4, 5, 6, 8], [0, 1, 4, 5, 6, 9], [0, 1, 4, 5, 6, 10], [0, 1, 4, 5, 7, 8], [0, 1, 4, 5, 7, 9], [0, 1, 4, 5, 7, 10], [0, 1, 4, 5, 8, 9], [0, 1, 4, 5, 8, 10], [0, 1, 4, 5, 9, 10], [0, 1, 4, 6, 7, 8], [0, 1, 4, 6, 7, 9], [0, 1, 4, 6, 7, 10], [0, 1, 4, 6, 8, 9], [0, 1, 4, 6, 8, 10], [0, 1, 4, 6, 9, 10], [0, 1, 4, 7, 8, 9], [0, 1, 4, 7, 8, 10], [0, 1, 4, 7, 9, 10], [0, 1, 4, 8, 9, 10], [0, 1, 5, 6, 7, 8], [0, 1, 5, 6, 7, 9], [0, 1, 5, 6, 7, 10], [0, 1, 5, 6, 8, 9], [0, 1, 5, 6, 8, 10], [0, 1, 5, 6, 9, 10], [0, 1, 5, 7, 8, 9], [0, 1, 5, 7, 8, 10], [0, 1, 5, 7, 9, 10], [0, 1, 5, 8, 9, 10], [0, 1, 6, 7, 8, 9], [0, 1, 6, 7, 8, 10], [0, 1, 6, 7, 9, 10], [0, 1, 6, 8, 9, 10], [0, 1, 7, 8, 9, 10]]
theorem cover6 : cases6 = (choose 4 (elems.drop 2)).map (fun zs => 0::1::zs) := by decide
theorem classify6 : cases6.all (fun Z => (pairsFor Z).all correct) = true := by
  simp only [cases6, List.all_cons, List.all_nil, check_0_1_2_3_4_5, check_0_1_2_3_4_6, check_0_1_2_3_4_7, check_0_1_2_3_4_8, check_0_1_2_3_4_9, check_0_1_2_3_4_10, check_0_1_2_3_5_6, check_0_1_2_3_5_7, check_0_1_2_3_5_8, check_0_1_2_3_5_9, check_0_1_2_3_5_10, check_0_1_2_3_6_7, check_0_1_2_3_6_8, check_0_1_2_3_6_9, check_0_1_2_3_6_10, check_0_1_2_3_7_8, check_0_1_2_3_7_9, check_0_1_2_3_7_10, check_0_1_2_3_8_9, check_0_1_2_3_8_10, check_0_1_2_3_9_10, check_0_1_2_4_5_6, check_0_1_2_4_5_7, check_0_1_2_4_5_8, check_0_1_2_4_5_9, check_0_1_2_4_5_10, check_0_1_2_4_6_7, check_0_1_2_4_6_8, check_0_1_2_4_6_9, check_0_1_2_4_6_10, check_0_1_2_4_7_8, check_0_1_2_4_7_9, check_0_1_2_4_7_10, check_0_1_2_4_8_9, check_0_1_2_4_8_10, check_0_1_2_4_9_10, check_0_1_2_5_6_7, check_0_1_2_5_6_8, check_0_1_2_5_6_9, check_0_1_2_5_6_10, check_0_1_2_5_7_8, check_0_1_2_5_7_9, check_0_1_2_5_7_10, check_0_1_2_5_8_9, check_0_1_2_5_8_10, check_0_1_2_5_9_10, check_0_1_2_6_7_8, check_0_1_2_6_7_9, check_0_1_2_6_7_10, check_0_1_2_6_8_9, check_0_1_2_6_8_10, check_0_1_2_6_9_10, check_0_1_2_7_8_9, check_0_1_2_7_8_10, check_0_1_2_7_9_10, check_0_1_2_8_9_10, check_0_1_3_4_5_6, check_0_1_3_4_5_7, check_0_1_3_4_5_8, check_0_1_3_4_5_9, check_0_1_3_4_5_10, check_0_1_3_4_6_7, check_0_1_3_4_6_8, check_0_1_3_4_6_9, check_0_1_3_4_6_10, check_0_1_3_4_7_8, check_0_1_3_4_7_9, check_0_1_3_4_7_10, check_0_1_3_4_8_9, check_0_1_3_4_8_10, check_0_1_3_4_9_10, check_0_1_3_5_6_7, check_0_1_3_5_6_8, check_0_1_3_5_6_9, check_0_1_3_5_6_10, check_0_1_3_5_7_8, check_0_1_3_5_7_9, check_0_1_3_5_7_10, check_0_1_3_5_8_9, check_0_1_3_5_8_10, check_0_1_3_5_9_10, check_0_1_3_6_7_8, check_0_1_3_6_7_9, check_0_1_3_6_7_10, check_0_1_3_6_8_9, check_0_1_3_6_8_10, check_0_1_3_6_9_10, check_0_1_3_7_8_9, check_0_1_3_7_8_10, check_0_1_3_7_9_10, check_0_1_3_8_9_10, check_0_1_4_5_6_7, check_0_1_4_5_6_8, check_0_1_4_5_6_9, check_0_1_4_5_6_10, check_0_1_4_5_7_8, check_0_1_4_5_7_9, check_0_1_4_5_7_10, check_0_1_4_5_8_9, check_0_1_4_5_8_10, check_0_1_4_5_9_10, check_0_1_4_6_7_8, check_0_1_4_6_7_9, check_0_1_4_6_7_10, check_0_1_4_6_8_9, check_0_1_4_6_8_10, check_0_1_4_6_9_10, check_0_1_4_7_8_9, check_0_1_4_7_8_10, check_0_1_4_7_9_10, check_0_1_4_8_9_10, check_0_1_5_6_7_8, check_0_1_5_6_7_9, check_0_1_5_6_7_10, check_0_1_5_6_8_9, check_0_1_5_6_8_10, check_0_1_5_6_9_10, check_0_1_5_7_8_9, check_0_1_5_7_8_10, check_0_1_5_7_9_10, check_0_1_5_8_9_10, check_0_1_6_7_8_9, check_0_1_6_7_8_10, check_0_1_6_7_9_10, check_0_1_6_8_9_10, check_0_1_7_8_9_10, Bool.true_and]

/-- The projective ratio of two independent valid linear numerators
    must belong to R (infinity represented by 11). -/
def C := [0,1,5,6,10]
def R := [0,1,2,5,6,9,10,11]
def ratioGood (a b r : Nat) : Bool := C.any fun u => C.any fun v =>
  (u != 0 || v != 0) &&
  (if r == 11 then u == 0 else u != 0 && v == (r*u)%11) &&
  C.contains ((a*u+b*v)%11)

def validCombos := elems.flatMap fun a =>
  (elems.filter fun b => (R.filter (ratioGood a b)).length >= 7).map (a,·)

theorem ratio_basis_only : validCombos = [(0,0),(0,1),(0,10),(1,0),(10,0)] := by decide

theorem quartic_two_roots : (elems.filter fun x => (pow11 x 4+pow11 x 2+4*x+10)%11 == 0) = [8,9] := by decide

theorem profile_costs : [profA,profB,prof5,prof6,prof8,prof12].map cost = [5,15,5,6,8,12] := by decide

#print axioms classify4
#print axioms classify5
#print axioms classify6
#print axioms ratio_basis_only
#print axioms quartic_two_roots
#print axioms profile_costs
end ElevenThin83
