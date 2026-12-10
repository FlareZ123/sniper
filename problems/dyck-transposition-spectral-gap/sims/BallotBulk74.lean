import Std
open Std
set_option maxHeartbeats 8000000
namespace BallotBulk74

-- Exact local tridiagonal certificate.  For l=2..7, the internal
-- critical cuts are an arbitrary subset of 2,...,l-2.
abbrev Q := Rat

def cuts (l mask : Nat) : List Nat :=
  if l = 2 then [1] else
    [1] ++ ((List.range (l-3)).filter (fun j => (mask / (2^j)) % 2 == 1)).map (fun j => j+2) ++ [l-1]

def sizes (l mask : Nat) : List (Nat × Nat) :=
  let cs := cuts l mask
  cs.zipWith (fun i j => (i,j)) (cs.drop 1)

structure Coeff where
  a : Q
  b : Q
  c : Q
  d : Q
  deriving Repr

def coeff (l p k n : Nat) : Coeff :=
  let S : Q := ((k+1 : Nat) : Q)
  let T : Q := ((l-k+1 : Nat) : Q)
  let ss : Q := if p=0 then 2 else ((k-p : Nat) : Q)
  let uu : Q := if n=l then 2 else ((n-k : Nat) : Q)
  {a := (T-2)/(S*uu), b := (S-2)/(T*ss), c := 1-(l:Q)/(S*T),
   d := if n=l then 0 else (l:Q)/(S*((l-n+1 : Nat):Q))-1}

def allCoeffs (l mask : Nat) : List Coeff :=
  let cs := cuts l mask
  (List.range cs.length).map fun i =>
    coeff l (if i=0 then 0 else cs[i-1]!) cs[i]! (if i+1=cs.length then l else cs[i+1]!)

def diagEntry (x y : Coeff) : Q :=
  x.d+x.a*(x.b+x.c)/(x.a+x.b+x.c)+y.b*(y.a+y.c)/(y.a+y.b+y.c)

def offEntry (x : Coeff) : Q := -x.a*x.b/(x.a+x.b+x.c)

def diagonals (cs : List Coeff) : List Q := cs.zipWith diagEntry cs.tail

def offdiagonals (cs : List Coeff) : List Q := (cs.tail.take (cs.length-2)).map offEntry

def pivotsAux (fuel : Nat) (ds os : List Q) : List Q :=
  match fuel, ds, os with
  | 0, _, _ => []
  | _+1, [], _ => []
  | _+1, [d], _ => [d]
  | n+1, d::e::rest, o::os' => d :: pivotsAux n ((e-o*o/d)::rest) os'
  | _+1, _, _ => [0]

def pivots (ds os : List Q) : List Q := pivotsAux ds.length ds os

def positivePivots (l mask : Nat) : Bool :=
  let cs := allCoeffs l mask
  let ds := diagonals cs
  let os := offdiagonals cs
  let ps := pivots ds os
  (ps.length == ds.length) && ps.all (fun p => decide (0 < p))

-- All 32 literal patterns; unused high mask bits are not tested.
theorem local_rank_le_seven :
  ((List.range 6).all fun j =>
    let l := j+2
    (List.range (2^(l-3))).all fun mask => positivePivots l mask) = true := by decide +kernel

-- Convenient arithmetic premises of the large-bulk Schur proof.
theorem large_bulk_margin (r a : Nat) (hr : 3 ≤ r) (ha : 64*r*r*r ≤ a) :
    7*r*r < a ∧ 28*r*r*r < a-7*r*r ∧ 32*r*r*r ≤ a ∧ 2*r*r ≤ a := by
  have hr1 : 1 ≤ r := by omega
  have hrr : r*r ≤ r*r*r := by
    have h := Nat.mul_le_mul_left (r*r) hr1
    simpa using h
  have h1 : 7*r*r ≤ 7*(r*r*r) := by
    have h := Nat.mul_le_mul_left 7 hrr
    simpa [Nat.mul_assoc] using h
  have h2 : 2*r*r ≤ 2*(r*r*r) := by
    have h := Nat.mul_le_mul_left 2 hrr
    simpa [Nat.mul_assoc] using h
  have hrp : 0 < r := by omega
  have hpos : 0 < r*r*r := Nat.mul_pos (Nat.mul_pos hrp hrp) hrp
  simp only [Nat.mul_assoc] at *
  omega

theorem high_diagonal_defect (r s : Nat) (hr : 1 ≤ r) (hs : 1 ≤ s) (hsr : s ≤ r) :
  s*(r-s)+(r-1) ≤ r*r := by
  have h : r-s ≤ r-1 := by omega
  have h' := Nat.mul_le_mul hsr h
  have hr0 : r-1+1=r := by omega
  have he : r*(r-1)+r = r*r := by
    calc
      r*(r-1)+r = r*(r-1+1) := by simp [Nat.mul_add]
      _ = r*r := by rw [hr0]
  omega

theorem level_two_defect (r : Nat) (hr : 3 ≤ r) : 3*r-5 ≤ r*r := by
  have h := Nat.mul_le_mul_right r hr
  omega

theorem offdiag_square_margin (r a : Nat) (ha : 32*r*r*r ≤ a) :
  16*(2*r*r*r*a) ≤ a*a := by
  have h := Nat.mul_le_mul_right a ha
  simpa only [← Nat.mul_assoc] using h

-- Last-clone antisymmetry is excluded by an explicit positive-square identity.
theorem last_pair_margin (x y : Q) (h : x=y) :
  x*x+y*y+2*x*y = 2*(x*x+y*y) := by rw [h]; grind

end BallotBulk74
#print axioms BallotBulk74.local_rank_le_seven
#print axioms BallotBulk74.large_bulk_margin
#print axioms BallotBulk74.high_diagonal_defect
#print axioms BallotBulk74.level_two_defect
#print axioms BallotBulk74.offdiag_square_margin
#print axioms BallotBulk74.last_pair_margin
