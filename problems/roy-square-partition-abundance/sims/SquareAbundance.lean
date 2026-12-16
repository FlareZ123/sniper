import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Exact enumeration of multiplicities of 25, 16, 9, 4; ones fill the remainder.
-- This is the unrestricted square-partition count for n < 36.
def pSmall (n : Nat) : Nat :=
  ((List.range (n/25+1)).map fun d =>
    let t := n-25*d
    ((List.range (t/16+1)).map fun c =>
      let u := t-16*c
      ((List.range (u/9+1)).map fun b => (u-9*b)/4+1).sum).sum).sum

def margin (p : Nat → Int) (m n : Nat) : Int := p m * p n - p (m+n)
def dm (m n : Nat) : Int := margin (fun t => pSmall t) m n

theorem exact_small_counts : (List.range 32).map pSmall =
 [1,1,1,1,2,2,2,2,3,4,4,4,5,6,6,6,8,9,10,10,12,13,14,14,16,19,20,21,23,26,27,28] := by decide

def eqSmall (m : Nat) : List Nat :=
  (List.range (24-m)).map (·+m) |>.filter (fun n => decide (dm m n = 0))

theorem equality_rows_1_3 : [eqSmall 1,eqSmall 2,eqSmall 3] =
 [[1,2,4,5,6,9,10,13,14,18,22],[4,5,9,13],[4]] := by decide

def rangeFrom (m t : Nat) : List Nat := (List.range (t+4-m)).map (·+m)
def eqRow (m t : Nat) : List Nat := (rangeFrom m t).filter (fun n => decide (dm m n = 0))
def failRow (m t : Nat) : List Nat := (rangeFrom m t).filter (fun n => decide (dm m n < 0))

theorem equality_rows_4_7 : [eqRow 4 8,eqRow 5 16,eqRow 6 16,eqRow 7 20] =
 [[5,6,7],[5,6,8,11,15],[8,10,12,14],[8,9,12,13,19]] := by decide

theorem failure_rows_4_7 : [failRow 4 8,failRow 5 16,failRow 6 16,failRow 7 20] =
 [[],[7],[6,7,11,15],[7,10,11,14,15]] := by decide

theorem positive_seeds : ([[4,8],[5,16],[6,16],[7,20]] : List (List Nat)).all
  (fun mt => (List.range 4).all fun j => decide (dm mt[0]! (mt[1]!+j) > 0)) = true := by decide

theorem positive_base_square : (List.range 4).all (fun i => (List.range 4).all
  (fun j => decide (dm (i+8) (j+8) > 0))) = true := by decide

-- Cardinality comparison for crossing-part fibers, with R residual weight.
theorem capacity_nonempty (R : Nat) : (R+6)/7 ≤ R/4+1 := by omega

theorem capacity_empty (R : Nat) (hR : 4 ≤ R) : (R+6)/7+1 ≤ R/4+1 := by omega

theorem four_nine_all (n : Nat) (hn : 24 ≤ n) :
  ∃ a b : Nat, n = 4*a+9*b := by
  refine ⟨(n-9*(n%4))/4,n%4,?_⟩
  omega

-- Conditional on the manuscript's combinatorial inequality for q, the
-- following checks the exact additive propagation of the margin.
theorem margin_step (p q : Nat → Int) (m n : Nat)
    (hp : ∀ t, p (t+4) = p t + q (t+4))
    (hq : q (m+n+4) ≤ p m * q (n+4)) :
    margin p m n ≤ margin p m (n+4) := by
  unfold margin
  have he : m+(n+4) = (m+n)+4 := by omega
  rw [he,hp n,hp (m+n),Int.mul_add]
  omega

theorem four_step_tail (D : Nat → Int) (h : ∀ n, D n ≤ D (n+4))
    (t : Nat) (h0 : ∀ i, i < 4 → 0 < D (t+i)) :
    ∀ n, t ≤ n → 0 < D n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn
    by_cases hnear : n < t+4
    · have hpos := h0 (n-t) (by omega)
      have he : t+(n-t)=n := by omega
      rw [he] at hpos
      exact hpos
    · have hpos := ih (n-4) (by omega) (by omega)
      have hstep := h (n-4)
      have he : n-4+4=n := by omega
      rw [he] at hstep
      omega

#print axioms exact_small_counts
#print axioms equality_rows_1_3
#print axioms equality_rows_4_7
#print axioms failure_rows_4_7
#print axioms positive_seeds
#print axioms positive_base_square
#print axioms capacity_nonempty
#print axioms capacity_empty
#print axioms four_nine_all
#print axioms margin_step
#print axioms four_step_tail
