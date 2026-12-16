import Std.Tactic

set_option maxHeartbeats 0
set_option maxRecDepth 10000
abbrev F := BitVec 5
abbrev V := BitVec 8

def xt (a : F) : F := (a <<< 1) ^^^ (if a.getLsbD 4 then 5 else 0)
def fm (a b : F) : F :=
  (if b.getLsbD 0 then a else 0) ^^^
  (if b.getLsbD 1 then xt a else 0) ^^^
  (if b.getLsbD 2 then xt (xt a) else 0) ^^^
  (if b.getLsbD 3 then xt (xt (xt a)) else 0) ^^^
  (if b.getLsbD 4 then xt (xt (xt (xt a))) else 0)

def pi (a b : F) : V := (b.extractLsb' 1 4) ++ (a.extractLsb' 1 4)

def inv (a : F) : F :=
  let a2 := fm a a
  let a4 := fm a2 a2
  let a8 := fm a4 a4
  let a16 := fm a8 a8
  fm (fm a2 a4) (fm a8 a16)

-- Polynomial x^5+x^2+1, the exact executable field model.
theorem fm_one : ∀ a : F, fm a 1 = a := by decide
theorem fm_inv : ∀ a : F, a ≠ 0 → fm a (inv a) = 1 := by decide

-- The quotient F^2 / F_2^2 is exactly the dropped constant coefficients.
theorem pi_zero : ∀ a b : F, pi a b = 0 ↔ (a = 0 ∨ a = 1) ∧ (b = 0 ∨ b = 1) := by decide

theorem nonrational_line_zero : ∀ m a : F, m ≠ 0 → m ≠ 1 → a ≠ 0 → pi a (fm m a) ≠ 0 := by decide

-- It is enough to check the two lifts with the same first coordinate in the quotient.
theorem lift_pair_distinct : ∀ m a : F, m ≠ 0 → m ≠ 1 →
    pi a (fm m a) ≠ pi (a ^^^ 1) (fm m (a ^^^ 1)) := by decide

def orbit (m : F) : List F := [m, inv m, m ^^^ 1, inv (m ^^^ 1), inv m ^^^ 1, inv (m ^^^ 1) ^^^ 1]
def reps : List F := [2,4,6,10,20]
-- Literal complete coverage by the 6 GL(2,2) transforms of each chosen normal.
theorem rep_cover : ∀ m : F, m ≠ 0 → m ≠ 1 → m ∈ reps.flatMap orbit := by decide

theorem q32_dir_count (c : Nat) (he : 255 = 3*15+30*7+c*24) : c = 0 := by omega
theorem q32_nonrational_dir_count (c : Nat) (he : 255 = 33*7+c*24) : c = 1 := by omega

-- A two-dimensional binary kernel has the nonzero triple a,b,a+b;
-- selecting one representative of b and b+a does not lose a completion.
theorem pair_representative : ∀ a b : F, a ≠ 0 → b ≠ 0 → a ≠ b →
    (b < (a ^^^ b)) ∨ ((a ^^^ b) < b) := by decide
theorem pair_representative_nonzero : ∀ a b : F, a ≠ 0 → b ≠ 0 → a ≠ b →
    a ^^^ b ≠ 0 ∧ a ^^^ b ≠ a ∧ a ^^^ b ≠ b := by decide

#print axioms fm_one
#print axioms fm_inv
#print axioms pi_zero
#print axioms nonrational_line_zero
#print axioms lift_pair_distinct
#print axioms rep_cover
#print axioms q32_dir_count
#print axioms q32_nonrational_dir_count
#print axioms pair_representative
#print axioms pair_representative_nonzero
