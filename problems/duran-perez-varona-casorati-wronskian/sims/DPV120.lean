import Std

/-! Independent finite-algebra kernel checks supporting the DPV review.
This file does not formalize the spectral theorem, moment-cone argument, or
real/complex root-continuity arguments. -/
namespace DPV120

def step (a b : Bool) : Nat := if a = b then 0 else 1

def cost (a : Bool) (xs : List Bool) (b : Bool) : Nat :=
  match xs with
  | [] => step a b
  | x :: tail => step a x + cost x tail b

def alt (a : Bool) : Nat → List Bool
  | 0 => []
  | n+1 => (!a) :: alt (!a) n

def lastAlt (a : Bool) : Nat → Bool
  | 0 => a
  | n+1 => lastAlt (!a) n

theorem cost_bound (a b : Bool) (xs : List Bool) :
    cost a xs b ≤ xs.length + 1 := by
  induction xs generalizing a with
  | nil => cases a <;> cases b <;> decide
  | cons x xs ih =>
    simp [cost]
    have h := ih x
    have hstep : step a x ≤ 1 := by cases a <;> cases x <;> decide
    omega

theorem cost_parity (a b : Bool) (xs : List Bool) :
    cost a xs b % 2 = step a b := by
  induction xs generalizing a with
  | nil => cases a <;> cases b <;> decide
  | cons x xs ih =>
    have h := ih x
    cases a <;> cases x <;> cases b <;>
      simp [cost, step] at h ⊢ <;> omega

theorem constant_cost (a b : Bool) (n : Nat) :
    cost a (List.replicate n a) b = step a b := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, cost, step, ih]

theorem alt_length (a : Bool) (n : Nat) :
    (alt a n).length = n := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih => simp [alt, ih]

theorem alternating_cost (a b : Bool) (n : Nat) :
    cost a (alt a n) b = n + step (lastAlt a n) b := by
  induction n generalizing a with
  | zero => simp [alt, lastAlt, cost]
  | succ n ih =>
    simp only [alt, cost, lastAlt, ih]
    cases a <;> simp [step] <;> omega

theorem lastAlt_parity (a : Bool) (n : Nat) :
    lastAlt a n = if n % 2 = 0 then a else !a := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    simp only [lastAlt, ih]
    by_cases h : n % 2 = 0
    · have h' : (n+1)%2 ≠ 0 := by omega
      simp [h, h']
    · have h' : (n+1)%2 = 0 := by omega
      simp [h, h']

theorem even_block_width (a b : Bool) (n : Nat) (he : n % 2 = 0) :
    cost a (alt a n) b = n + cost a (List.replicate n a) b := by
  rw [alternating_cost, lastAlt_parity, constant_cost]
  simp [he]

theorem arbitrary_block_width (a b : Bool) (n : Nat) :
    cost a (alt a n) b + 1 ≥ n + cost a (List.replicate n a) b := by
  rw [alternating_cost, constant_cost]
  have h : step a b ≤ 1 := by cases a <;> cases b <;> decide
  omega

theorem even_marked_block_width (a b : Bool) (n m : Nat)
    (hm : m ≤ n) (he : m % 2 = 0) :
    cost a (alt a n) b ≥ m + cost a (List.replicate n a) b := by
  by_cases hn : n % 2 = 0
  · rw [even_block_width a b n hn]; omega
  · have h := arbitrary_block_width a b n
    omega

-- Any monomial reaching the unique largest admissible degree must use both maxima.
theorem highest_degree_unique (n j N J : Nat)
    (hn : n ≤ N) (hj : j ≤ J) (h : n+j=N+J) :
    n=N ∧ j=J := by omega

theorem earlier_column_strict (n j N J : Nat)
    (hn : n < N) (hj : j ≤ J) : n+j < N+J := by omega

theorem moment_coordinate_available (n j K : Nat)
    (hn : n ≤ K) (hj : j < n) : n+j < 2*K := by omega

-- W(U,UA-tVB), using symbols for function values and derivatives.
def wr (u ud v vd : Int) : Int := u*vd-ud*v

theorem split_wronskian (u ud v vd A Ad B Bd t : Int) :
    wr u ud (u*A-t*v*B) (ud*A+u*Ad-t*(vd*B+v*Bd)) =
      u*u*Ad-t*wr u ud (v*B) (vd*B+v*Bd) := by
  simp [wr]; grind

theorem split_at_prefix_root (ud v vd A Ad B Bd t : Int) :
    wr 0 ud (0*A-t*v*B) (ud*A+0*Ad-t*(vd*B+v*Bd)) =
      t*ud*v*B := by
  simp [wr]; grind

theorem common_root_w_and_derivative (ud udd vd v A Ad Bdd Bd t : Int) :
    wr 0 ud (0*A-t*v*0) (ud*A+0*Ad-t*(vd*0+v*Bd))=0 ∧
    0*(udd*A+2*ud*Ad-t*(2*vd*Bd+v*Bdd))-
       udd*(0*A-t*v*0)=0 := by simp [wr]

-- Original C2.14 literal recurrence and Wronskian.
def p2 (a x : Int) : Int := (x-a)*x-1
def p3 (a b x : Int) : Int := (x-b)*p2 a x-x
def p3d (a b x : Int) : Int := 3*x*x-2*(a+b)*x+a*b-2

theorem w13 (a b x : Int) :
    wr x 1 (p3 a b x) (p3d a b x) =
    2*x*x*x-(a+b)*x*x-b := by
  simp [wr,p2,p3,p3d]; grind

theorem w13_parity_counterexample (x : Int) :
    wr x 1 (p3 1 0 x) (p3d 1 0 x) = x*x*(2*x-1) := by
  rw [w13]; grind

theorem w13_three_signs :
    wr (-1) 1 (p3 5 (-1) (-1)) (p3d 5 (-1) (-1)) < 0 ∧
    wr 0 1 (p3 5 (-1) 0) (p3d 5 (-1) 0) > 0 ∧
    wr 1 1 (p3 5 (-1) 1) (p3d 5 (-1) 1) < 0 ∧
    wr 3 1 (p3 5 (-1) 3) (p3d 5 (-1) 3) > 0 := by decide

#print axioms cost_bound
#print axioms cost_parity
#print axioms constant_cost
#print axioms alt_length
#print axioms alternating_cost
#print axioms lastAlt_parity
#print axioms even_block_width
#print axioms arbitrary_block_width
#print axioms even_marked_block_width
#print axioms highest_degree_unique
#print axioms earlier_column_strict
#print axioms moment_coordinate_available
#print axioms split_wronskian
#print axioms split_at_prefix_root
#print axioms common_root_w_and_derivative
#print axioms w13
#print axioms w13_parity_counterexample
#print axioms w13_three_signs
end DPV120
