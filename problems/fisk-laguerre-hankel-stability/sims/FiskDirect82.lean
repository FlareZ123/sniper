import Std

/-! Independent coefficient-level bridge from ordinary Laguerre Hankel determinants
    to the rectangular Schur series. The universal declarations below establish
    the two elementary integer identities used in the direct Cauchy--Binet proof.
    Finite exact determinant checks follow; no claim of formal Haar integration. -/
namespace FiskDirect82

def choose : Nat → Nat → Int
  | _, 0 => 1
  | 0, _ + 1 => 0
  | n + 1, k + 1 => choose n k + choose n (k + 1)

def diff : Nat → (Nat → Nat → Int) → Nat → Nat → Int
  | 0, f => f
  | s+1, f => fun n k => diff s f (n+1) k - diff s f n k

theorem diff_choose_shift (s n k : Nat) : diff s choose n (s+k) = choose n k := by
  induction s generalizing n k with
  | zero => simp [diff]
  | succ s ih =>
    rw [show s + 1 + k = s + (k+1) by omega]
    simp only [diff]
    rw [ih, ih]
    simp [choose]

theorem diff_choose_below (s n k : Nat) (h : k < s) : diff s choose n k = 0 := by
  induction s generalizing n k with
  | zero => omega
  | succ s ih =>
    by_cases hlt : k < s
    · simp [diff, ih _ _ hlt]
    · have heq : k = s := by omega
      subst k
      rw [show s = s+0 by omega]
      simp only [diff]
      rw [diff_choose_shift, diff_choose_shift]
      simp [choose]

def fact : Nat → Nat
  | 0 => 1
  | n+1 => fact n * (n+1)

def rising (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => rising a n * (a+n)

theorem fact_pos (n : Nat) : 0 < fact n := by
  induction n with
  | zero => decide
  | succ n ih => simp only [fact]; exact Nat.mul_pos ih (Nat.zero_lt_succ n)

theorem fact_split (a k : Nat) : fact (a+k) = fact a * rising (a+1) k := by
  induction k with
  | zero => simp [rising]
  | succ k ih =>
    rw [Nat.add_succ, fact, ih, rising, Nat.mul_assoc]
    congr 2
    omega

#print axioms diff_choose_shift
#print axioms diff_choose_below
#print axioms fact_pos
#print axioms fact_split

/-! The finite audit uses exact integer arithmetic: every entry is multiplied by
    `(n+2*m-2)!`. `sourceH` implements the literal reflected Laguerre Hankel
    determinant, without first applying differences. `directSchur` implements
    the independently derived sum of Vandermonde times dual Jacobi--Trudi minors.
    No floating arithmetic, root finder, or author-supplied certificate. -/

def paritySign (i : Nat) : Int := if i % 2 = 0 then 1 else -1

def det : (n : Nat) → (Nat → Nat → Int) → Int
  | 0, _ => 1
  | n+1, f => ((List.range (n+1)).map fun j =>
      paritySign j * f 0 j * det n (fun i k => f (i+1) (if k < j then k else k+1))).sum

def subsetsOfSize : List Nat → Nat → List (List Nat)
  | _, 0 => [[]]
  | [], _+1 => []
  | i::is, k+1 => (subsetsOfSize is k).map (i::·) ++ subsetsOfSize is (k+1)

def product (xs : List Int) : Int := xs.foldl (· * ·) 1

/-! Exact negative-rank hook-content sign. Cells are zero- or one-based
    consistently; only the difference of the column and row enters. -/
def cellContent (b : Int) (ij : Nat × Nat) : Int := b + Int.ofNat ij.2 - Int.ofNat ij.1

def cellTranspose (ij : Nat × Nat) : Nat × Nat := (ij.2, ij.1)

def cellProduct (b : Int) (cells : List (Nat × Nat)) : Int :=
  (cells.map (cellContent b)).foldr (· * ·) 1

theorem transpose_cell (b : Int) (ij : Nat × Nat) :
    cellContent (-b) ij = -cellContent b (cellTranspose ij) := by
  rcases ij with ⟨i,j⟩
  simp [cellContent, cellTranspose]
  omega

theorem negative_rank_product (b : Int) (cells : List (Nat × Nat)) :
    cellProduct (-b) cells = (-1 : Int)^cells.length * cellProduct b (cells.map cellTranspose) := by
  induction cells with
  | nil => simp [cellProduct]
  | cons a as ih =>
    simp only [cellProduct, List.map_cons, List.foldr_cons, List.length_cons] at ih ⊢
    rw [transpose_cell, ih, Int.pow_succ]
    simp [Int.neg_mul, Int.mul_neg, Int.mul_assoc, Int.mul_comm]

/-! Removing two columns from the unpadded beta numbers leaves the
    stable parity sort unchanged; an odd-length padded zero remains below them. -/
theorem beta_parity (k : Nat) (h : 2 ≤ k) : (k-2)%2 = k%2 := by omega

theorem beta_order (j k : Nat) (hj : 2 ≤ j) (hk : 2 ≤ k) :
    (j-2 < k-2) ↔ j < k := by omega

theorem beta_padded_zero (k : Nat) (hk : 3 ≤ k) : 0 < k-2 := by omega

#print axioms transpose_cell
#print axioms negative_rank_product
#print axioms beta_parity
#print axioms beta_order
#print axioms beta_padded_zero

def vandermonde : List Nat → Int
  | [] => 1
  | a::as => product (as.map fun b => Int.ofNat b - Int.ofNat a) * vandermonde as

def scale (m n : Nat) : Nat := fact (n+2*m-2)

def sourceEntry (m n i j : Nat) (x : Int) : Int :=
  ((List.range (n+i+j+1)).map fun k => choose (n+i+j) k * Int.ofNat (scale m n / fact k) * x^k).sum

def sourceH (m n : Nat) (x : Int) : Int := det m (fun i j => sourceEntry m n i j x)

def jt (n : Nat) (l : List Nat) : Int := det l.length (fun i j =>
  let a := l.getD i 0
  if j ≤ a then choose n (a-j) else 0)

def schurTerm (m n : Nat) (l : List Nat) : Int :=
  vandermonde l * product (l.map fun k => Int.ofNat (scale m n / fact (m-1+k))) * jt n l

def schurCoeffs (m n : Nat) : List Int :=
  let ls := subsetsOfSize (List.range (n+m)) m
  (List.range (m*n+1)).map fun k =>
    ((ls.filter fun l => l.sum = k + m*(m-1)/2).map (schurTerm m n)).sum

def evalCoeffs (cs : List Int) (x : Int) : Int := cs.foldr (fun a z => a+x*z) 0

def audit (m n : Nat) : Bool :=
  let cs := schurCoeffs m n
  (cs.all fun a => a > 0) &&
  (List.range (m*n+m*(m-1)+1)).all (fun t =>
    let x := Int.ofNat t
    sourceH m n x == paritySign (m*(m-1)/2) * x^(m*(m-1)) * evalCoeffs cs x)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_rank_one : (List.range 5).all (audit 1) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_rank_two : (List.range 5).all (audit 2) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_rank_three : (List.range 4).all (audit 3) = true := by decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem exact_rank_four : (List.range 3).all (audit 4) = true := by decide

#print axioms exact_rank_one
#print axioms exact_rank_two
#print axioms exact_rank_three
#print axioms exact_rank_four

end FiskDirect82
