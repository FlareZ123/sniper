import Std

namespace ParallelNine56

/-- Canonically sorted height multisets in {0,...,16}. -/
def sortedHeights : Nat → Nat → List (List Nat)
  | 0, _ => [[]]
  | k+1, lo => (List.range' lo (17-lo)).flatMap fun a =>
      (sortedHeights k a).map fun tail => a :: tail

/-- Every weakly increasing bounded list appears in the enumeration. -/
theorem sortedHeights_complete (xs : List Nat) (lo : Nat)
    (bounded : ∀ a ∈ xs, a < 17) (lower : ∀ a ∈ xs, lo ≤ a)
    (sorted : xs.Pairwise (· ≤ ·)) : xs ∈ sortedHeights xs.length lo := by
  induction xs generalizing lo with
  | nil => simp [sortedHeights]
  | cons a xs ih =>
    rw [List.pairwise_cons] at sorted
    simp only [List.length_cons, sortedHeights, List.mem_flatMap, List.mem_map]
    refine ⟨a, ?_, xs, ?_, rfl⟩
    · have h1 := lower a (by simp)
      have h2 := bounded a (by simp)
      rw [List.mem_range'_1]
      omega
    · exact ih a (fun b hb => bounded b (by simp [hb])) sorted.1 sorted.2

/-- The residual power sum after subtracting half of each normalized endpoint 0,1. -/
def p (xs : List Nat) (j : Nat) : Nat :=
  ((xs.foldl (fun s a => (s + a^j) % 17) 0) + 8) % 17

/-- The four nonleading coefficients of Q, via Newton identities over F_17. -/
def q (xs : List Nat) : List Nat :=
  let p1 := p xs 1; let p2 := p xs 2; let p3 := p xs 3; let p4 := p xs 4
  let q1 := (17-p1)%17
  let q2 := (9*((34-(p2+q1*p1)%17)%17))%17
  let q3 := (6*((34-(p3+q1*p2+q2*p1)%17)%17))%17
  let q4 := (13*((34-(p4+q1*p3+q2*p2+q3*p1)%17)%17))%17
  [q1,q2,q3,q4]

/-- Newton's recurrence for power sums of the four virtual roots at j>4. -/
def fitsAt (xs : List Nat) (qs : List Nat) (j : Nat) : Bool :=
  match qs with
  | [a,b,c,d] => (p xs j + a*p xs (j-1) + b*p xs (j-2) + c*p xs (j-3) + d*p xs (j-4)) % 17 == 0
  | _ => false

def admissible (xs : List Nat) : Bool :=
  let p1 := p xs 1; let p2 := p xs 2; let p3 := p xs 3; let p4 := p xs 4
  let q1 := (17-p1)%17
  let q2 := (9*((34-(p2+q1*p1)%17)%17))%17
  let q3 := (6*((34-(p3+q1*p2+q2*p1)%17)%17))%17
  let q4 := (13*((34-(p4+q1*p3+q2*p2+q3*p1)%17)%17))%17
  let p5 := p xs 5
  (p5+q1*p4+q2*p3+q3*p2+q4*p1)%17 == 0 &&
    let p6 := p xs 6
    (p6+q1*p5+q2*p4+q3*p3+q4*p2)%17 == 0 &&
      let p7 := p xs 7
      (p7+q1*p6+q2*p5+q3*p4+q4*p3)%17 == 0 &&
        let p8 := p xs 8
        (p8+q1*p7+q2*p6+q3*p5+q4*p4)%17 == 0

/-- Each prefix is checked independently by kernel reduction. -/
def row (a : Nat) : List (List Nat) :=
  ((sortedHeights 4 a).map fun tail => a :: tail).filter admissible

set_option maxRecDepth 100000
set_option maxHeartbeats 0

private theorem row_0 : row 0 = [[0,3,5,10,14]] := by decide
private theorem row_1 : row 1 = [[1,4,8,13,15]] := by decide
private theorem row_2 : row 2 = [] := by decide
private theorem row_3 : row 3 = [] := by decide
private theorem row_4 : row 4 = [] := by decide
private theorem row_5 : row 5 = [] := by decide
private theorem row_6 : row 6 = [] := by decide
private theorem row_7 : row 7 = [] := by decide
private theorem row_8 : row 8 = [] := by decide
private theorem row_9 : row 9 = [] := by decide
private theorem row_10 : row 10 = [] := by decide
private theorem row_11 : row 11 = [] := by decide
private theorem row_12 : row 12 = [] := by decide
private theorem row_13 : row 13 = [] := by decide
private theorem row_14 : row 14 = [] := by decide
private theorem row_15 : row 15 = [] := by decide
private theorem row_16 : row 16 = [] := by decide

theorem central_candidates : (sortedHeights 5 0).filter admissible =
    [[0,3,5,10,14],[1,4,8,13,15]] := by
  rw [sortedHeights, List.filter_flatMap]
  change (List.range' 0 17).flatMap row = _
  rw [show List.range' 0 17 = [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16] by decide]
  simp only [List.flatMap_cons, List.flatMap_nil, row_0, row_1, row_2, row_3, row_4, row_5, row_6, row_7, row_8, row_9, row_10, row_11, row_12, row_13, row_14, row_15, row_16, List.append_nil]
  rfl

/-- This conclusion applies to every sorted actual multiset, not just a tested sample. -/
theorem central_complete (xs : List Nat)
    (length : xs.length = 5) (bounded : ∀ a ∈ xs, a < 17)
    (sorted : xs.Pairwise (· ≤ ·)) (fit : admissible xs = true) :
    xs = [0,3,5,10,14] ∨ xs = [1,4,8,13,15] := by
  have hm := sortedHeights_complete xs 0 bounded (fun _ _ => Nat.zero_le _) sorted
  rw [length] at hm
  have hf : xs ∈ (sortedHeights 5 0).filter admissible := List.mem_filter.mpr ⟨hm, fit⟩
  rw [central_candidates] at hf
  simpa using hf

/-- The exact Newton coefficients and residual ninth moments. -/
theorem case_data : q [0,3,5,10,14] = [11,2,11,1] ∧
    q [1,4,8,13,15] = [2,7,16,9] ∧
    p [0,3,5,10,14] 1 = 6 ∧ p [1,4,8,13,15] 1 = 15 ∧
    (p [0,3,5,10,14] 9 + 17 - ([4,8,13,15].foldl (fun s a => (s+a^9)%17) 0))%17 = 4 ∧
    (p [1,4,8,13,15] 9 + 17 - ([3,5,10,14].foldl (fun s a => (s+a^9)%17) 0))%17 = 13 := by decide

/-- Verify the claimed factorization by the elementary symmetric coefficients. -/
def mulMonicRoot (cs : List Nat) (r : Nat) : List Nat :=
  (List.zipWith (fun a b => (a + (17-r)*b)%17) (cs++[0]) (0::cs))

def coeffRoots (rs : List Nat) : List Nat := rs.foldl mulMonicRoot [1]

theorem case_factorizations : coeffRoots [4,8,13,15] = [1,11,2,11,1] ∧
    coeffRoots [3,5,10,14] = [1,2,7,16,9] := by decide

/-- Normalized hyperbola: y^2+4b must be a square, with the b=0 exception. -/
def squares : List Nat := [0,1,2,4,8,9,13,15,16]
def allowed (b a : Nat) : Bool :=
  if b = 0 then a != 0 else squares.contains ((a+4*b)%17)

def coverCount (xs : List Nat) : Nat :=
  ((List.range 17).filter fun b => xs.all (allowed b)).length

def validTriple (xs : List Nat) : Bool :=
  decide (xs.Pairwise (· < ·)) && xs.all squares.contains

theorem hyper_triples : (sortedHeights 3 0).all (fun xs =>
    if validTriple xs then decide (coverCount xs ≤ 3) else true) = true := by decide

theorem hyper_cover_three (xs : List Nat) (len : xs.length = 3)
    (bounded : ∀ a ∈ xs, a < 17) (sorted : xs.Pairwise (· ≤ ·))
    (valid : validTriple xs = true) : coverCount xs ≤ 3 := by
  have hm := sortedHeights_complete xs 0 bounded (fun _ _ => Nat.zero_le _) sorted
  rw [len] at hm
  have h := List.all_eq_true.mp hyper_triples xs hm
  rw [valid] at h
  simp at h
  exact h

/-- Even collision budget S permits at least 95 unit-containing zero pencils. -/
theorem unit_abundance : ∀ e : Fin 10,
    295 - 18*e.val - ((104-8*e.val)^2 / 54) ≥ 95 := by decide

/-- Exponents excluding nonlinear degrees 3,...,7 from the local moment test. -/
theorem local_degree_choices : ∀ m : Fin 8, 3 ≤ m.val →
    ∃ j : Fin 8, 2 ≤ j.val ∧ m.val*j.val ≤ 15 ∧
      8+j.val ≤ m.val*j.val := by decide

/-- The projective cubic incidence contradiction with at most one line component. -/
theorem cubic_one_component : ∀ E : Nat, E ≤ 35 → 3*E + 48 < 171 := by omega

#print axioms sortedHeights_complete
#print axioms central_candidates
#print axioms central_complete
#print axioms case_data
#print axioms case_factorizations
#print axioms hyper_triples
#print axioms hyper_cover_three
#print axioms unit_abundance
#print axioms local_degree_choices
#print axioms cubic_one_component
end ParallelNine56
