import Lean

/-! Finite certificate of the least Frobenius number of a numerical-semigroup
counterexample to the RF determinant conjecture. The independent mathematical
reduction identifies a numerical semigroup of F <= 10 with its gap mask. -/
namespace EtoMinimum15

set_option maxRecDepth 8192
set_option maxHeartbeats 0

def member (mask n : Nat) : Bool := !(mask.testBit n)
def isSemigroup (mask : Nat) : Bool :=
  member mask 0 && (List.range 11).all (fun i => (List.range (11-i)).all (fun j =>
    !(member mask i && member mask j) || member mask (i+j)))
def masks : List Nat := (List.range 2048).filter (fun m => m != 0 && isSemigroup m)
def frobenius (mask : Nat) : Nat := ((List.range 11).filter (fun n => !member mask n)).getLastD 0
def isPrimitive (mask n : Nat) : Bool :=
  member mask n && n != 0 && (List.range n).all (fun j => j == 0 || !(member mask j && member mask (n-j)))
def generators (mask : Nat) : List Nat := (List.range 22).filter (isPrimitive mask)

-- Laplace expansion; fuel is initially the order of the square matrix.
def det : Nat → List (List Int) → Int
  | 0, _ => 1
  | _fuel+1, [] => 1
  | fuel+1, row::rest => (row.zipIdx.map (fun (x,j) =>
      if x == 0 then 0 else (if j%2 == 0 then x else -x) * det fuel (rest.map (fun r => r.eraseIdx j)))).sum

def validRF (mask : Nat) (M : List (List Int)) : Bool :=
  let gs := generators mask
  let e := gs.length
  let f := (frobenius mask : Int)
  M.length == e && M.zipIdx.all (fun (r,i) =>
    r.length == e && r.zipIdx.all (fun (v,j) => if i == j then v == -1 else v >= 0) &&
    (r.zipIdx.map (fun (v,j) => v * (gs.getD j 0 : Int))).sum == f)

def goodRF (mask : Nat) (M : List (List Int)) : Bool :=
  validRF mask M && det M.length M == (if M.length % 2 == 0 then -(frobenius mask : Int) else (frobenius mask : Int))

/-- Exact enumeration of nonnegative factorizations by descending list of generators. -/
def facs : Nat → List Nat → List (List Nat)
  | n, [] => if n == 0 then [[]] else []
  | n, g::gs => (List.range (n/g+1)).flatMap (fun x => (facs (n-g*x) gs).map (fun xs => x::xs))

def rowOptions (mask : Nat) (i : Nat) : List (List Int) :=
  let gs := generators mask
  let n := frobenius mask + gs.getD i 0
  (facs n (gs.eraseIdx i)).map (fun xs => (xs.take i).map Int.ofNat ++ [-1] ++ (xs.drop i).map Int.ofNat)

/-- Depth-first exact search, terminating as soon as a valid determinant witness is found. -/
def hasGoodMatrix (mask : Nat) : List (List (List Int)) → List (List Int) → Bool
  | [], revRows => goodRF mask revRows.reverse
  | opts::more, revRows => opts.any (fun r => hasGoodMatrix mask more (r::revRows))

def hasGoodRF (mask : Nat) : Bool :=
  hasGoodMatrix mask ((List.range (generators mask).length).map (rowOptions mask)) []

-- Native finite computation (compiler trust, not kernel-only).
theorem masks_cardinality : masks.length = 79 := by native_decide
theorem sole_failure : masks.filter (fun m => !hasGoodRF m) = [1726] := by native_decide
theorem exceptional_mask : isSemigroup 1726 = true ∧ frobenius 1726 = 10 ∧ generators 1726 = [6,8,11,13,15] := by decide

/-- All solutions for F+6=16 using the other generators. -/
theorem row0 (b c d e : Nat) (h : 8*b+11*c+13*d+15*e = 16) : b=2 ∧ c=0 ∧ d=0 ∧ e=0 := by
  have hc : c=0 ∨ c=1 := by omega
  have hd : d=0 ∨ d=1 := by omega
  have he : e=0 ∨ e=1 := by omega
  rcases hc with rfl | rfl <;> rcases hd with rfl | rfl <;> rcases he with rfl | rfl <;> omega
/-- All solutions for F+8=18. -/
theorem row1 (a c d e : Nat) (h : 6*a+11*c+13*d+15*e = 18) : a=3 ∧ c=0 ∧ d=0 ∧ e=0 := by
  have hc : c=0 ∨ c=1 := by omega
  have hd : d=0 ∨ d=1 := by omega
  have he : e=0 ∨ e=1 := by omega
  rcases hc with rfl | rfl <;> rcases hd with rfl | rfl <;> rcases he with rfl | rfl <;> omega
/-- All solutions for F+11=21. -/
theorem row2 (a b d e : Nat) (h : 6*a+8*b+13*d+15*e = 21) :
  (a=0 ∧ b=1 ∧ d=1 ∧ e=0) ∨ (a=1 ∧ b=0 ∧ d=0 ∧ e=1) := by
  have hd : d=0 ∨ d=1 := by omega
  have he : e=0 ∨ e=1 := by omega
  rcases hd with rfl | rfl <;> rcases he with rfl | rfl <;> omega
/-- All solutions for F+13=23. -/
theorem row3 (a b c e : Nat) (h : 6*a+8*b+11*c+15*e = 23) :
  (a=0 ∧ b=1 ∧ c=0 ∧ e=1) ∨ (a=2 ∧ b=0 ∧ c=1 ∧ e=0) := by
  have hc : c=0 ∨ c=1 ∨ c=2 := by omega
  have he : e=0 ∨ e=1 := by omega
  rcases hc with rfl | rfl | rfl <;> rcases he with rfl | rfl <;> omega
/-- All solutions for F+15=25. -/
theorem row4 (a b c d : Nat) (h : 6*a+8*b+11*c+13*d = 25) :
  (a=1 ∧ b=1 ∧ c=1 ∧ d=0) ∨ (a=2 ∧ b=0 ∧ c=0 ∧ d=1) := by
  have hc : c=0 ∨ c=1 ∨ c=2 := by omega
  have hd : d=0 ∨ d=1 := by omega
  rcases hc with rfl | rfl | rfl <;> rcases hd with rfl | rfl <;> omega
/-- Membership of 10 is impossible; consecutive 11 through 16 give conductor 11. -/
theorem ten_gap (a b c d e : Nat) : 6*a+8*b+11*c+13*d+15*e ≠ 10 := by
  intro h
  have hc : c=0 := by omega
  have hd : d=0 := by omega
  have he : e=0 := by omega
  subst c; subst d; subst e
  omega
end EtoMinimum15
#print axioms EtoMinimum15.masks_cardinality
#print axioms EtoMinimum15.sole_failure
#print axioms EtoMinimum15.exceptional_mask

#print axioms EtoMinimum15.row0
#print axioms EtoMinimum15.row1
#print axioms EtoMinimum15.row2
#print axioms EtoMinimum15.row3
#print axioms EtoMinimum15.row4
#print axioms EtoMinimum15.ten_gap
