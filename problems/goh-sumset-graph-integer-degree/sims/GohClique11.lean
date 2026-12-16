import Std
namespace GohClique11
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- The two inequalities bounding the continuous objective in the
-- irreducible case, with u=2b-1.  No division or square roots.
private theorem sq_nonneg (u : Int) : 0 ≤ u*u := by
  by_cases h : 0 ≤ u
  · exact Int.mul_nonneg h h
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem first_bound (u c : Int) (hu : 0 ≤ u) :
    9*(u+1)*c ≤ (u+4*c+9)*(u+c) := by
  have h := sq_nonneg (u-2*c)
  have hi : (u+4*c+9)*(u+c)-9*(u+1)*c = (u-2*c)*(u-2*c)+9*u := by grind
  omega

theorem second_bound (u c : Int) (hu : 0 ≤ u) :
    5*(u+1)*c ≤ (u+2*c+5)*(u+c) := by
  have h := sq_nonneg (u-c)
  have hc := sq_nonneg c
  have hi' : (u+2*c+5)*(u+c)-5*(u+1)*c = (u-c)*(u-c)+c*c+5*u := by grind
  omega

-- Exact scalar profile reduction, q < 107 or q < 138.
def divisors (q : Nat) : List Nat := (List.range' 1 q).filter fun h => q%h=0
def difLower (q c : Nat) : Nat :=
  (divisors q).foldl (fun best j => min best ((2*((c+j-1)/j)-1)*j)) q

def threshold (a d i j q b c s : Nat) : Bool :=
  d*b*c ≥ a*q*s || j*d*b*(c-1)+i*d*s ≥ j*a*q*s

def profiles (factor a d i j cutoff : Nat) : List (Nat × Nat × Nat × Nat × Nat) :=
  ((List.range' 3 (cutoff-3)).filter fun q => Nat.gcd q factor=1 && q%4 != 0).flatMap fun q =>
  (List.range' 1 (q-2)).flatMap fun c =>
    let L := difLower q c
    (List.range' 1 (min ((q+2-3*c)/2) ((q+2-L-2*c)/2))).filterMap fun b =>
      let s := 2*b+c-1
      if threshold a d i j q b c s then some (q,b,c,s,L) else none

theorem small_profiles_11 : profiles 105 3 44 1 4 107 =
  [(11,2,2,5,3),(11,3,2,7,3),(11,1,3,4,5),(13,4,2,9,3),
   (13,2,3,6,5),(17,4,3,10,5),(19,3,4,9,7),(22,5,4,13,6)] := by decide

theorem small_profiles_13 : profiles 1155 6 91 2 7 138 =
  [(13,3,2,7,3),(13,4,2,9,3),(13,2,3,6,5),(17,3,3,8,5),
   (17,4,3,10,5),(17,2,4,7,7),(19,3,4,9,7),(23,5,4,13,7)] := by decide

-- Literal enumeration of the eight exceptional profiles in each scope.
-- Normalization: C contains 0 and 1 (prime q, or mixed parity q=22),
-- or C is entirely even and contains 0 and 2 (q=22).
def choose : List Nat → Nat → List (List Nat)
| _, 0 => [[]]
| [], _+1 => []
| x::xs, k+1 => (choose xs k).map (fun ys => x::ys) ++ choose xs (k+1)

def normalizedCRaw (q c : Nat) : List (List Nat) :=
  let main := (choose (List.range' 2 (q-2)) (c-2)).map (fun xs => 0::1::xs)
  if q=22 then main ++ (choose ((List.range' 2 9).map (2*·)) (c-2)).map (fun xs => 0::2::xs)
  else main

def mask (xs : List Nat) : Nat := xs.foldl (fun m x => m ||| (1 <<< x)) 0

-- Select the least mask among affine images with the chosen anchor.
-- At most c(c-1) normalized images need checking (find the unit
-- sending the selected ordered pair to the anchor difference).
def canonicalC (q : Nat) (C : List Nat) : Bool :=
  let k := if q=22 && C.all (fun x => x%2=0) then 2 else 1
  C.all fun a => C.all fun b =>
    if a=b then true else
    match (List.range' 1 (q-1)).find? (fun d => Nat.gcd d q=1 && ((b+q-a)*d)%q=k) with
    | none => true
    | some d => mask C ≤ mask (C.map (fun x => ((x+q-a)*d)%q))

def normalizedC (q c : Nat) : List (List Nat) := (normalizedCRaw q c).filter (canonicalC q)

def sumMask (q : Nat) (A B : List Nat) : Nat :=
  A.foldl (fun m a => B.foldl (fun m b => m ||| (1 <<< ((a+b)%q))) m) 0

def allowedB (q : Nat) (C : List Nat) : List Nat :=
  let D := sumMask q C C
  (List.range q).filter fun b => C.all fun x => !(D.testBit ((x+b)%q))

def affineImage (q : Nat) (B C B0 C0 : List Nat) : Bool :=
  B.any fun a => (List.range' 1 (q-1)).any fun d =>
    Nat.gcd d q=1 &&
      mask (B.map (fun x => ((x+q-a)*d)%q))=mask B0 &&
      mask (C.map (fun x => ((x+q-a)*d)%q))=mask C0

def checkRow (a d i j q b c : Nat) : Bool :=
  (normalizedC q c).all fun C =>
    let D := sumMask q C C
    (choose (allowedB q C) b).all fun B =>
      if (sumMask q B B &&& D) ≠ 0 then true else
      let S := sumMask q (B++C) B
      let s := ((List.range q).filter (S.testBit ·)).length
      if !threshold a d i j q b c s then true else
      (a=3 && q=11 && b=1 && c=3 && s=4 && affineImage q B C [0] [1,3,5]) ||
      (a=3 && q=11 && b=3 && c=2 && s=8 && affineImage q B C [0,1,2] [4,5]) ||
      (a=6 && q=13 && b=2 && c=3 && s=7 && affineImage q B C [0,1] [4,5,6])

theorem row_11_2_2 : checkRow 3 44 1 4 11 2 2 = true := by decide
theorem row_11_3_2 : checkRow 3 44 1 4 11 3 2 = true := by decide
theorem row_11_1_3 : checkRow 3 44 1 4 11 1 3 = true := by decide
theorem row_13_4_2 : checkRow 3 44 1 4 13 4 2 = true := by decide
theorem row_13_2_3 : checkRow 3 44 1 4 13 2 3 = true := by decide
theorem row_17_4_3 : checkRow 3 44 1 4 17 4 3 = true := by decide
theorem row_19_3_4 : checkRow 3 44 1 4 19 3 4 = true := by decide
theorem row_22_5_4 : checkRow 3 44 1 4 22 5 4 = true := by decide

theorem row13_13_3_2 : checkRow 6 91 2 7 13 3 2 = true := by decide
theorem row13_13_4_2 : checkRow 6 91 2 7 13 4 2 = true := by decide
theorem row13_13_2_3 : checkRow 6 91 2 7 13 2 3 = true := by decide
theorem row13_17_3_3 : checkRow 6 91 2 7 17 3 3 = true := by decide
theorem row13_17_4_3 : checkRow 6 91 2 7 17 4 3 = true := by decide
theorem row13_17_2_4 : checkRow 6 91 2 7 17 2 4 = true := by decide
theorem row13_19_3_4 : checkRow 6 91 2 7 19 3 4 = true := by decide
theorem row13_23_5_4 : checkRow 6 91 2 7 23 5 4 = true := by decide

-- Explicit witnesses, including the two different leading-order q=11 forms.
def isClique (q : Nat) (B C : List Nat) : Bool :=
  let S := sumMask q (B++C) B
  (mask B &&& mask C)=0 && (sumMask q C C &&& S)=0

theorem witness11a : isClique 11 [0] [1,3,5] = true ∧
  sumMask 11 [0,1,3,5] [0] = 43 := by decide
theorem witness11b : isClique 11 [0,1,2] [4,5] = true ∧
  ((List.range 11).filter ((sumMask 11 [0,1,2,4,5] [0,1,2]).testBit ·)).length=8 := by decide
theorem witness13 : isClique 13 [0,1] [4,5,6] = true ∧
  ((List.range 13).filter ((sumMask 13 [0,1,4,5,6] [0,1]).testBit ·)).length=7 := by decide

#print axioms first_bound
#print axioms second_bound
#print axioms small_profiles_11
#print axioms small_profiles_13
#print axioms row_11_2_2
#print axioms row_11_3_2
#print axioms row_11_1_3
#print axioms row_13_4_2
#print axioms row_13_2_3
#print axioms row_17_4_3
#print axioms row_19_3_4
#print axioms row_22_5_4
#print axioms row13_13_3_2
#print axioms row13_13_4_2
#print axioms row13_13_2_3
#print axioms row13_17_3_3
#print axioms row13_17_4_3
#print axioms row13_17_2_4
#print axioms row13_19_3_4
#print axioms row13_23_5_4
#print axioms witness11a
#print axioms witness11b
#print axioms witness13
end GohClique11
