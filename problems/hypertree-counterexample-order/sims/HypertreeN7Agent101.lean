import Std

/-!
  Kernel-checked finite arithmetic for the N(7) endpoint obstruction.
  The accompanying manuscript gives the analytic reduction from a
  chain-connected 7-uniform hypergraph to a pair-covering support family.
  This file checks the finite charge table, block-capacity table, the two
  possible one-unit-defect block shapes, and the final incidence-count
  contradictions. It is not an end-to-end formalization of the hypergraph
  reduction.
-/
namespace HypertreeN7Agent101

-- The support merge is cost-nonincreasing whenever the intersection has
-- at least six vertices.
theorem n7_merge_cost_le (b c t : Nat)
    (hb : 6 <= b) (hc : 6 <= c) (ht : 6 <= t)
    (htb : t <= b) (htc : t <= c) :
    b+c-t-6 <= (b-6)+(c-6) := by
  omega

-- This is the termwise weighted-support inequality. Its exact slack is
-- 6*a*(A-a), which is nonnegative because a is one summand of A.
theorem n7_charge_term (a A : Nat) (ha : a <= A) :
    (7+A+6*a)*(7+a) <= 7*(7+A)*(a+1) := by
  have h : 7+a <= 7+A := Nat.add_le_add_left ha 7
  have hmul : 6*a*(7+a) <= 6*a*(7+A) := Nat.mul_le_mul_left (6*a) h
  calc
    (7+A+6*a)*(7+a) = (7+A)*(7+a) + 6*a*(7+a) := by
      rw [Nat.add_mul]
    _ <= (7+A)*(7+a) + 6*a*(7+A) := Nat.add_le_add_left hmul _
    _ = (7+A) * ((7+a) + 6*a) := by
      rw [Nat.mul_comm (6*a) (7+A), <- Nat.mul_add]
    _ = (7+A) * (7*(a+1)) := by
      congr 1
      omega
    _ = ((7+A)*7)*(a+1) := by
      rw [Nat.mul_assoc]
    _ = (7*(7+A))*(a+1) := by
      rw [Nat.mul_comm (7+A) 7]
    _ = 7*(7+A)*(a+1) := rfl

-- The charge lower bound, after multiplying by 7*(7+A), has numerator
-- d*(7+A)+6*A. Feasible (d,A) satisfy 2<=d, d+A<=24 and 30<=6*d+A.
def n7ChargeCaseTest : Bool :=
  (List.range 25).all fun d =>
    (List.range 25).all fun A =>
      !(decide (2 <= d /\ d + A <= 24 /\ 30 <= 6*d + A)) ||
      decide (d = 5 /\ A = 0) ||
      decide (31 * (d*(7+A) + 6*A) > 24 * 7 * (7+A))

theorem n7_charge_case_table : n7ChargeCaseTest = true := by decide

-- A block of size s meeting each of five parts in at most five points
-- covers cross-part pairs counted by this quadratic expression.
def n7CrossPairs (a b c d e : Nat) : Nat :=
  a*b + a*c + a*d + a*e + b*c + b*d + b*e + c*d + c*e + d*e

def n7BlockCapacityTest : Bool :=
  (List.range 6).all fun a =>
    (List.range 6).all fun b =>
      (List.range 6).all fun c =>
        (List.range 6).all fun d =>
          (List.range 6).all fun e =>
            let s := a+b+c+d+e
            s < 7 || decide (n7CrossPairs a b c d e <= 19*(s-6))

theorem n7_block_capacity : n7BlockCapacityTest = true := by decide

def n7LargeBlockGapTest : Bool :=
  (List.range 6).all fun a =>
    (List.range 6).all fun b =>
      (List.range 6).all fun c =>
        (List.range 6).all fun d =>
          (List.range 6).all fun e =>
            let s := a+b+c+d+e
            s < 8 || decide (13 + n7CrossPairs a b c d e <= 19*(s-6))

theorem n7_large_block_gap : n7LargeBlockGapTest = true := by decide

def n7Count (k a b c d e : Nat) : Nat :=
  ([a,b,c,d,e].filter fun x => x == k).length

def n7TypeA (a b c d e : Nat) : Bool :=
  decide (n7Count 2 a b c d e = 2 /\ n7Count 1 a b c d e = 3 /\
    n7Count 0 a b c d e = 0 /\ n7Count 3 a b c d e = 0 /\
    n7Count 4 a b c d e = 0 /\ n7Count 5 a b c d e = 0)

def n7TypeB (a b c d e : Nat) : Bool :=
  (decide (n7Count 3 a b c d e = 1 /\ n7Count 1 a b c d e = 4 /\
    n7Count 0 a b c d e = 0 /\ n7Count 2 a b c d e = 0 /\
    n7Count 4 a b c d e = 0 /\ n7Count 5 a b c d e = 0)) ||
  (decide (n7Count 2 a b c d e = 3 /\ n7Count 1 a b c d e = 1 /\
    n7Count 0 a b c d e = 1 /\ n7Count 3 a b c d e = 0 /\
    n7Count 4 a b c d e = 0 /\ n7Count 5 a b c d e = 0))

def n7BlockShapeTest : Bool :=
  (List.range 6).all fun a =>
    (List.range 6).all fun b =>
      (List.range 6).all fun c =>
        (List.range 6).all fun d =>
          (List.range 6).all fun e =>
            let s := a+b+c+d+e
            let p := n7CrossPairs a b c d e
            (!(decide (s = 7 /\ p = 19)) || n7TypeA a b c d e) &&
            (!(decide (s = 7 /\ p = 18)) || n7TypeB a b c d e)

theorem n7_block_shapes : n7BlockShapeTest = true := by decide

-- Semantic bridges from the finite Boolean tables to arbitrary feasible
-- natural-number inputs in their stated ranges.
theorem n7_charge_case_sound (h : n7ChargeCaseTest = true)
    (d A : Nat) (hd : 2 <= d) (hb : d+A <= 24)
    (hc : 30 <= 6*d+A) (hnot : d = 5 -> A = 0 -> False) :
    31 * (d*(7+A) + 6*A) > 24 * 7 * (7+A) := by
  simp only [n7ChargeCaseTest, List.all_eq_true] at h
  have hd' : d ∈ List.range 25 := List.mem_range.mpr (by omega)
  have hA' : A ∈ List.range 25 := List.mem_range.mpr (by omega)
  have hh := h d hd' A hA'
  have hex : ¬ (d = 5 /\ A = 0) := by
    intro hh
    rcases hh with ⟨hd5, hA0⟩
    exact hnot hd5 hA0
  simp [hd, hb, hc, hex] at hh
  exact hh

theorem n7_block_capacity_sound (h : n7BlockCapacityTest = true)
    (a b c d e : Nat) (ha : a <= 5) (hb : b <= 5)
    (hc : c <= 5) (hd : d <= 5) (he : e <= 5)
    (hs : 7 <= a+b+c+d+e) :
    n7CrossPairs a b c d e <= 19*(a+b+c+d+e-6) := by
  simp only [n7BlockCapacityTest, List.all_eq_true] at h
  have ha' : a ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hb' : b ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hc' : c ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hd' : d ∈ List.range 6 := List.mem_range.mpr (by omega)
  have he' : e ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hh := h a ha' b hb' c hc' d hd' e he'
  have hs' : ¬ (a+b+c+d+e < 7) := by omega
  simp [hs'] at hh
  exact hh

theorem n7_large_block_gap_sound (h : n7LargeBlockGapTest = true)
    (a b c d e : Nat) (ha : a <= 5) (hb : b <= 5)
    (hc : c <= 5) (hd : d <= 5) (he : e <= 5)
    (hs : 8 <= a+b+c+d+e) :
    13 + n7CrossPairs a b c d e <= 19*(a+b+c+d+e-6) := by
  simp only [n7LargeBlockGapTest, List.all_eq_true] at h
  have ha' : a ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hb' : b ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hc' : c ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hd' : d ∈ List.range 6 := List.mem_range.mpr (by omega)
  have he' : e ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hh := h a ha' b hb' c hc' d hd' e he'
  have hs' : ¬ (a+b+c+d+e < 8) := by omega
  simp [hs'] at hh
  exact hh

theorem n7_block_shape_A_sound (h : n7BlockShapeTest = true)
    (a b c d e : Nat) (ha : a <= 5) (hb : b <= 5)
    (hc : c <= 5) (hd : d <= 5) (he : e <= 5)
    (hs : a+b+c+d+e = 7)
    (hp : n7CrossPairs a b c d e = 19) :
    n7TypeA a b c d e = true := by
  simp only [n7BlockShapeTest, List.all_eq_true] at h
  have ha' : a ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hb' : b ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hc' : c ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hd' : d ∈ List.range 6 := List.mem_range.mpr (by omega)
  have he' : e ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hh := h a ha' b hb' c hc' d hd' e he'
  simp [hs, hp] at hh
  exact hh

theorem n7_block_shape_B_sound (h : n7BlockShapeTest = true)
    (a b c d e : Nat) (ha : a <= 5) (hb : b <= 5)
    (hc : c <= 5) (hd : d <= 5) (he : e <= 5)
    (hs : a+b+c+d+e = 7)
    (hp : n7CrossPairs a b c d e = 18) :
    n7TypeB a b c d e = true := by
  simp only [n7BlockShapeTest, List.all_eq_true] at h
  have ha' : a ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hb' : b ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hc' : c ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hd' : d ∈ List.range 6 := List.mem_range.mpr (by omega)
  have he' : e ∈ List.range 6 := List.mem_range.mpr (by omega)
  have hh := h a ha' b hb' c hc' d hd' e he'
  simp [hs, hp] at hh
  exact hh

-- If all 19 external blocks are type A, each part must be doubled in at
-- least eight blocks, contradicting the total of 38 double incidences.
theorem n7_typeA_incidence_impossible
    (r0 r1 r2 r3 r4 : Nat)
    (hsum : r0+r1+r2+r3+r4 = 38)
    (h0 : 8 <= r0) (h1 : 8 <= r1) (h2 : 8 <= r2)
    (h3 : 8 <= r3) (h4 : 8 <= r4) : False := by
  omega

-- One exceptional (3,1,1,1,1) block leaves 18 type-A blocks.
theorem n7_typeB_triple_impossible
    (r0 r1 r2 r3 r4 : Nat)
    (hsum : r0+r1+r2+r3+r4 = 36)
    (h0 : 6 <= r0) (h1 : 8 <= r1) (h2 : 8 <= r2)
    (h3 : 8 <= r3) (h4 : 8 <= r4) : False := by
  omega

-- One exceptional (2,2,2,1,0) block leaves 18 type-A blocks.
theorem n7_typeB_22110_impossible
    (r0 r1 r2 r3 r4 : Nat)
    (hsum : r0+r1+r2+r3+r4 = 36)
    (h0 : 7 <= r0) (h1 : 7 <= r1) (h2 : 7 <= r2)
    (h3 : 8 <= r3) (h4 : 9 <= r4) : False := by
  omega

#print axioms n7_merge_cost_le
#print axioms n7_charge_term
#print axioms n7_charge_case_table
#print axioms n7_block_capacity
#print axioms n7_large_block_gap
#print axioms n7_block_shapes
#print axioms n7_charge_case_sound
#print axioms n7_block_capacity_sound
#print axioms n7_large_block_gap_sound
#print axioms n7_block_shape_A_sound
#print axioms n7_block_shape_B_sound
#print axioms n7_typeA_incidence_impossible
#print axioms n7_typeB_triple_impossible
#print axioms n7_typeB_22110_impossible

end HypertreeN7Agent101
