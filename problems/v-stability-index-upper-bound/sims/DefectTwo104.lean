import Std

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace DefectTwo104

abbrev Row := List Int
abbrev Matrix := List Row

def row (n i j k : Nat) : Row :=
  (List.range n).map fun l => (if l == i then 1 else 0) - (if l == j then 1 else 0) - (if l == k then 1 else 0)

def rows (n i : Nat) : List Row :=
  (List.range n).flatMap fun j =>
    if j == i then [] else (List.range n).filterMap fun k =>
      if k >= j && k != i then some (row n i j k) else none

def cols3 (n : Nat) : List (Nat × Nat × Nat) :=
  (List.range n).flatMap fun i => (List.range n).flatMap fun j =>
    if i < j then (List.range n).filterMap fun k => if j < k then some (i,j,k) else none else []

def cols4 (n : Nat) : List (Nat × Nat × Nat × Nat) :=
  (cols3 n).flatMap fun (i,j,k) => (List.range n).filterMap fun l =>
    if k < l then some (i,j,k,l) else none

def det3 (a b c d e f g h i : Int) : Int := a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def det3Rows (a b c : Row) (i j k : Nat) : Int :=
  det3 (a.getD i 0) (a.getD j 0) (a.getD k 0) (b.getD i 0) (b.getD j 0) (b.getD k 0) (c.getD i 0) (c.getD j 0) (c.getD k 0)

def det4Rows (a b c d : Row) (i j k l : Nat) : Int :=
  (a.getD i 0) * det3Rows b c d j k l - (a.getD j 0) * det3Rows b c d i k l +
  (a.getD k 0) * det3Rows b c d i j l - (a.getD l 0) * det3Rows b c d i j k

def gcdMinors (cs : List (Nat × Nat × Nat × Nat)) (a b c d : Row) : Nat :=
  let rec go : List (Nat × Nat × Nat × Nat) → Nat → Nat
    | [], g => g
    | (i,j,k,l)::xs, g => if g == 1 then 1 else go xs (Nat.gcd g (det4Rows a b c d i j k l).natAbs)
  go cs 0

def allGcd (cs : List (Nat × Nat × Nat × Nat)) (w : Matrix) : Nat :=
  let rec go : List (Nat × Nat × Nat × Nat) → Nat → Nat
    | [], g => g
    | (i,j,k,l)::xs, g => if g == 1 then 1 else go xs (Nat.gcd g (gcdMinors cs (w.getD i []) (w.getD j []) (w.getD k []) (w.getD l [])))
  go cs 0

def lexLE (a b c : Row) (i j : Nat) : Bool :=
  (a.getD i 0) < (a.getD j 0) || ((a.getD i 0) == (a.getD j 0) && ((b.getD i 0) < (b.getD j 0) || ((b.getD i 0) == (b.getD j 0) && (c.getD i 0) <= (c.getD j 0))))

def admissible (n : Nat) (cs : List (Nat × Nat × Nat)) (a b c : Row) : Bool :=
  (List.range n).all (fun i => i < 4 || lexLE a b c (i-1) i) &&
  (List.range n).all (fun i => (a.getD i 0) != 0 || (b.getD i 0) != 0 || (c.getD i 0) != 0) &&
  cs.any (fun (i,j,k) => det3Rows a b c i j k != 0)

-- A row extension is discarded only if the gcd of the four-row minors is 1.
-- At a surviving leaf, either the basis-row gcd already gives the claimed
-- bound, or we check the gcd of all four-row minors.
def extensions (n : Nat) (cs : List (Nat × Nat × Nat × Nat)) (a b c : Row) : List (List (Row × Nat)) :=
  ((List.range n).drop 3).map fun i => (rows n i).filterMap fun r =>
    let g := gcdMinors cs a b c r
    if g == 1 then none else some (r,g)

def leavesOK (cs : List (Nat × Nat × Nat × Nat)) (bound : Nat) : List (List (Row × Nat)) → Matrix → Nat → Bool
  | [], w, g => if g == 1 then true else
      if 0 < g && g <= bound then true else
        let h := allGcd cs w
        0 < h && h <= bound
  | opts::tail, w, g => opts.all fun (r,h) =>
      let gh := Nat.gcd g h
      gh == 1 || leavesOK cs bound tail (w ++ [r]) gh

def checkTriple (n bound : Nat) (c3 : List (Nat × Nat × Nat)) (c4 : List (Nat × Nat × Nat × Nat)) (a b c : Row) : Bool :=
  !admissible n c3 a b c || leavesOK c4 bound (extensions n c4 a b c) [a,b,c] 0

def check (n bound : Nat) : Bool :=
  let c3 := cols3 n
  let c4 := cols4 n
  (rows n 0).all fun a => (rows n 1).all fun b => (rows n 2).all fun c =>
    checkTriple n bound c3 c4 a b c

-- These are actual finite Boolean computations, not a native_decide oracle.
-- The checked property concerns all triples and all remaining row choices.
-- Analytic bridge: take a generating triple modulo a prime dividing d,
-- extend to Q-independent rows, and sort the remaining columns.

-- Full five-variable check
theorem five_rank_certificate : check 5 5 = true := by decide
#print axioms five_rank_certificate

def firstPairs : List (Nat × Nat) := [(1,1),(1,2),(2,2),(1,3),(2,3),(3,3),(3,4)]

def checkPart (n bound j k : Nat) : Bool :=
  let c3 := cols3 n
  let c4 := cols4 n
  (rows n 1).all fun b => (rows n 2).all fun c =>
    checkTriple n bound c3 c4 (row n 0 j k) b c

def checkCanonical (n bound : Nat) : Bool :=
  firstPairs.all fun (j,k) => checkPart n bound j k

theorem part6_11 : checkPart 6 4 1 1 = true := by decide
theorem part6_12 : checkPart 6 4 1 2 = true := by decide
theorem part6_22 : checkPart 6 4 2 2 = true := by decide
theorem part6_13 : checkPart 6 4 1 3 = true := by decide
theorem part6_23 : checkPart 6 4 2 3 = true := by decide
theorem part6_33 : checkPart 6 4 3 3 = true := by decide
theorem part6_34 : checkPart 6 4 3 4 = true := by decide
theorem rank6_certificate : checkCanonical 6 4 = true := by
  simp [checkCanonical, firstPairs, part6_11, part6_12, part6_22, part6_13, part6_23, part6_33, part6_34]
#print axioms rank6_certificate
theorem part7_11 : checkPart 7 2 1 1 = true := by decide
theorem part7_12 : checkPart 7 2 1 2 = true := by decide
theorem part7_22 : checkPart 7 2 2 2 = true := by decide
theorem part7_13 : checkPart 7 2 1 3 = true := by decide
theorem part7_23 : checkPart 7 2 2 3 = true := by decide
theorem part7_33 : checkPart 7 2 3 3 = true := by decide
theorem part7_34 : checkPart 7 2 3 4 = true := by decide
theorem rank7_certificate : checkCanonical 7 2 = true := by
  simp [checkCanonical, firstPairs, part7_11, part7_12, part7_22, part7_13, part7_23, part7_33, part7_34]
#print axioms rank7_certificate
theorem part8_11 : checkPart 8 2 1 1 = true := by decide
theorem part8_12 : checkPart 8 2 1 2 = true := by decide
theorem part8_22 : checkPart 8 2 2 2 = true := by decide
theorem part8_13 : checkPart 8 2 1 3 = true := by decide
theorem part8_23 : checkPart 8 2 2 3 = true := by decide
theorem part8_33 : checkPart 8 2 3 3 = true := by decide
theorem part8_34 : checkPart 8 2 3 4 = true := by decide
theorem rank8_certificate : checkCanonical 8 2 = true := by
  simp [checkCanonical, firstPairs, part8_11, part8_12, part8_22, part8_13, part8_23, part8_33, part8_34]
#print axioms rank8_certificate
theorem part9_11 : checkPart 9 2 1 1 = true := by decide
theorem part9_12 : checkPart 9 2 1 2 = true := by decide
theorem part9_22 : checkPart 9 2 2 2 = true := by decide
theorem part9_13 : checkPart 9 2 1 3 = true := by decide
theorem part9_23 : checkPart 9 2 2 3 = true := by decide
theorem part9_33 : checkPart 9 2 3 3 = true := by decide
theorem part9_34 : checkPart 9 2 3 4 = true := by decide
theorem rank9_certificate : checkCanonical 9 2 = true := by
  simp [checkCanonical, firstPairs, part9_11, part9_12, part9_22, part9_13, part9_23, part9_33, part9_34]
#print axioms rank9_certificate
end DefectTwo104
