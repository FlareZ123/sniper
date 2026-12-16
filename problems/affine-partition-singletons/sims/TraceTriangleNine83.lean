import Std
namespace TraceTriangleNine83

set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- GF(9) = GF(3)[i]/(i^2+1), real + 3*imaginary encoding.
def R : List Nat := List.range 9
def P : List Nat := List.range 3
def add (a b : Nat) : Nat :=
  (a%3+b%3)%3 + 3*((a/3+b/3)%3)
def neg (a : Nat) : Nat := (3-a%3)%3 + 3*((3-a/3)%3)
def sub (a b : Nat) : Nat := add a (neg b)
def mul (a b : Nat) : Nat :=
  ((a%3)*(b%3)+2*(a/3)*(b/3))%3 +
  3*(((a%3)*(b/3)+(a/3)*(b%3))%3)
def pow (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => mul a (pow a n)
def inv (a : Nat) : Nat := pow a 7
def tr (a : Nat) : Nat := (2*(a%3))%3
def digitNeg (a : Nat) : Nat := (3-a)%3

def point (x y t : Nat) : Nat := x+9*y+81*t
def isHole (x y t : Nat) : Bool :=
  if t == 0 then tr x + tr y ≥ 3
  else if t == 1 then digitNeg (tr x) + digitNeg (tr y) ≥ 3
  else false
def holeCodes : List Nat :=
  R.flatMap (fun t => R.flatMap (fun y => R.filterMap (fun x =>
    if isHole x y t then some (point x y t) else none)))

def vx (t : Nat) : Nat := mul 3 (sub 1 t)
def vy (t : Nat) : Nat := mul 3 t

-- Each tuple is (x0,y0,x1,y1) for the endpoints in t=0,1.
def reps : List (Nat × Nat × Nat × Nat) :=
  [(0,1,5,0), (0,2,1,4), (0,4,4,6), (0,5,7,1),
   (0,6,0,0), (0,7,2,6), (0,8,8,6), (1,6,0,7),
   (2,2,1,3), (2,5,7,0), (2,6,0,8), (2,8,4,1)]
def lineFrom (r : Nat × Nat × Nat × Nat) (k : Nat) : List Nat :=
  let (x0,y0,x1,y1) := r
  R.map (fun t =>
    point (add (add (mul (sub 1 t) x0) (mul t x1)) (mul k (vx t)))
      (add (add (mul (sub 1 t) y0) (mul t y1)) (mul k (vy t))) t)
def transLines : List (List Nat) :=
  reps.flatMap (fun r => P.map (lineFrom r))

-- A horizontal line is vx(t)*y-vy(t)*x=c.
def intercepts : List (List Nat) :=
  [[0,2], [1,2], [0,3,4,5,6], [0,1,2,6,8],
   [0,3,5,7,8], [0,1,2,4,5], [0,3,5,7,8],
   [0,1,6,7,8], [0,1,2,4,8]]
def hLine (t c : Nat) : List Nat :=
  if vx t == 0 then
    R.map (fun y => point (mul (inv (vy t)) (neg c)) y t)
  else
    R.map (fun x => point x (mul (inv (vx t)) (add c (mul (vy t) x))) t)
def horizontalLines : List (List Nat) :=
  R.flatMap (fun t => (intercepts[t]!).map (hLine t))
def lines : List (List Nat) := transLines ++ horizontalLines

-- Radix sort for point codes; each pass partitions without changing multiplicities.
def bitPass (bit : Nat) (xs : List Nat) : List Nat :=
  xs.filter (fun x => !x.testBit bit) ++ xs.filter (fun x => x.testBit bit)
def radixSort (xs : List Nat) : List Nat :=
  (List.range 10).foldl (fun ys bit => bitPass bit ys) xs

theorem finiteCounts :
    transLines.length = 36 ∧ horizontalLines.length = 39 ∧
    lines.length = 75 ∧ holeCodes.length = 54 := by decide
theorem lineSize : lines.all (fun l => l.length == 9) = true := by decide
theorem fullCoverage :
    radixSort (lines.flatten ++ holeCodes) = List.range 729 := by decide
theorem exactHoleSlices :
    (holeCodes.filter (fun v => v/81 == 0)).length = 27 := by decide
theorem exactHoleSlices1 :
    (holeCodes.filter (fun v => v/81 == 1)).length = 27 := by decide

-- Prove the sorting certificate preserves multiplicities, not just its output.
theorem bitPass_perm (bit : Nat) (xs : List Nat) :
    (bitPass bit xs).Perm xs := by
  unfold bitPass
  simpa using List.filter_append_perm (fun x : Nat => !x.testBit bit) xs
theorem radixFold_perm (bits xs : List Nat) :
    (bits.foldl (fun ys bit => bitPass bit ys) xs).Perm xs := by
  induction bits generalizing xs with
  | nil => exact List.Perm.refl xs
  | cons bit bits ih =>
    simpa only [List.foldl_cons] using
      (ih (bitPass bit xs)).trans (bitPass_perm bit xs)
theorem coverage_perm :
    (lines.flatten ++ holeCodes).Perm (List.range 729) := by
  have h := radixFold_perm (List.range 10) (lines.flatten ++ holeCodes)
  change (radixSort (lines.flatten ++ holeCodes)).Perm _ at h
  rw [fullCoverage] at h
  exact h.symm
theorem disjointCoverage : (lines.flatten ++ holeCodes).Nodup :=
  coverage_perm.nodup_iff.mpr List.nodup_range

-- All horizontal directions: (a,1) and (1,0), all intercepts.
def allHor (t : Nat) : List (List Nat) :=
  (R.flatMap (fun a => R.map (fun b =>
    R.map (fun s => point (add b (mul a s)) s t)))) ++
  (R.map (fun b => R.map (fun s => point s b t)))
def holePoint (v : Nat) : Bool :=
  isHole (v%9) (v/9%9) (v/81)
theorem noHoleHorizontal :
    ((allHor 0) ++ (allHor 1)).all (fun l => l.any (fun v => !holePoint v)) = true := by decide
theorem noHoleOtherSlices :
    (List.range 729).all (fun v => if v/81 ≥ 2 then !holePoint v else true) = true := by decide

-- Both horizontal directions and a transverse line are present.
theorem spanningFixture :
    (hLine 0 0 == R.map (fun x => point x 0 0)) &&
    (hLine 1 1).contains (point (mul (inv 3) (neg 1)) 0 1) &&
    (hLine 1 1).contains (point (mul (inv 3) (neg 1)) 1 1) &&
    (lineFrom (0,1,5,0) 0).contains (point 0 1 0) &&
    (lineFrom (0,1,5,0) 0).contains (point 5 0 1) = true := by decide

theorem fieldInverse : R.all (fun a => if a==0 then true else mul a (inv a)==1) = true := by decide
theorem traceCorrect : R.all (fun a => tr a == add a (pow a 3)) = true := by decide

#print axioms finiteCounts
#print axioms lineSize
#print axioms fullCoverage
#print axioms coverage_perm
#print axioms disjointCoverage
#print axioms exactHoleSlices
#print axioms exactHoleSlices1
#print axioms noHoleHorizontal
#print axioms noHoleOtherSlices
#print axioms spanningFixture
#print axioms fieldInverse
#print axioms traceCorrect
end TraceTriangleNine83
