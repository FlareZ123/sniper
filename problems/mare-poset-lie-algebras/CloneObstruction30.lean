import Std

/-! Finite arithmetic certificates for Agent 30's odd-cycle/root-cell obstruction.
The roots below are exactly twice the standard-coordinate E8 roots. The note
proves the Lie-theoretic, Euclidean and graph bridges separately. -/

namespace CloneObstruction30
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def signs (k : Nat) : Int := if k % 2 = 0 then 1 else -1
private def bitSign (m i : Nat) : Int := signs (m / 2^i)
private def parity (m : Nat) : Nat :=
  ((List.range 8).map (fun i => (m / 2^i) % 2)).foldl (· + ·) 0 % 2
private def pairRoot (i j m : Nat) : Array Int :=
  ((List.range 8).map (fun k =>
    if k = i then 2 * signs m else if k = j then 2 * signs (m/2) else 0)).toArray
private def halfRoot (m : Nat) : Array Int :=
  ((List.range 8).map (bitSign m)).toArray
private def pairRoots : List (Array Int) :=
  (List.range 8).flatMap (fun i => (List.range 8).flatMap (fun j =>
    if i < j then (List.range 4).map (pairRoot i j) else []))
private def halfRoots : List (Array Int) :=
  ((List.range 256).filter (fun m => parity m = 0)).map halfRoot
private def roots : List (Array Int) := pairRoots ++ halfRoots
private def coord (r : Array Int) (i : Nat) : Int := r[i]!
private def dot (a b : Array Int) : Int :=
  (List.range 8).foldl (fun s i => s + coord a i * coord b i) 0
private def second (i j : Nat) : Int :=
  roots.foldl (fun s r => s + coord r i * coord r j) 0
private def fourth (i j k l : Nat) : Int :=
  roots.foldl (fun s r => s + coord r i * coord r j * coord r k * coord r l) 0
private def delta (i j : Nat) : Int := if i = j then 1 else 0
private def fourthTarget (i j k l : Nat) : Int :=
  192 * (delta i j * delta k l + delta i k * delta j l + delta i l * delta j k)

-- Exact root counts and norm squares (scale factor two).
theorem root_counts : pairRoots.length = 112 ∧ halfRoots.length = 128 ∧ roots.length = 240 := by decide +kernel
theorem root_norms : roots.all (fun r => decide (dot r r = 8)) = true := by decide +kernel
-- Entries of the second moment tensor, all unordered pairs.
theorem second_tensor : (List.range 8).all (fun i => (List.range 8).all (fun j =>
  if i ≤ j then decide (second i j = 240 * delta i j) else true)) = true := by decide +kernel
-- Split by first index to keep kernel evaluation bounded. Symmetry of the
-- product and of fourthTarget supplies every permutation of the indices.
private def fourthRow (i : Nat) : Bool :=
  (List.range 8).all (fun j => (List.range 8).all (fun k => (List.range 8).all (fun l =>
    if i ≤ j ∧ j ≤ k ∧ k ≤ l then decide (fourth i j k l = fourthTarget i j k l) else true)))
theorem fourth_row0 : fourthRow 0 = true := by decide +kernel
theorem fourth_row1 : fourthRow 1 = true := by decide +kernel
theorem fourth_row2 : fourthRow 2 = true := by decide +kernel
theorem fourth_row3 : fourthRow 3 = true := by decide +kernel
theorem fourth_row4 : fourthRow 4 = true := by decide +kernel
theorem fourth_row5 : fourthRow 5 = true := by decide +kernel
theorem fourth_row6 : fourthRow 6 = true := by decide +kernel
theorem fourth_row7 : fourthRow 7 = true := by decide +kernel

-- The scaled second/fourth moments of a single unit direction imply the
-- number of half-integer and one-coordinate vector projections.
-- Here each variable counts roots, not weights with multiplicity omitted.
theorem projection_counts (l h v : Nat) (hl : 3 ≤ l) (hu : l ≤ 7)
    (h2 : 16 * (l-1) + 4*v + h = 240)
    (h4 : 64 * (l-1) + 16*v + h = 576) :
    h = 128 ∧ v = 32 - 4*l ∧ 0 < v := by omega

-- If orthogonality has two components, positivity implies a complete
-- bipartite Gram graph; Cauchy-Schwarz gives pq <= 4. Rank eight is impossible.
theorem two_components_small (p q : Nat) (hp : 0 < p) (hq : 0 < q)
    (h : p*q ≤ 4) : p+q ≤ 5 := by
  have hp4 : p ≤ 4 := by
    have := Nat.mul_le_mul_left p hq
    simpa using Nat.le_trans this h
  have hq4 : q ≤ 4 := by
    have := Nat.mul_le_mul_right q hp
    simpa using Nat.le_trans this h
  have hpCases : p = 1 ∨ p = 2 ∨ p = 3 ∨ p = 4 := by omega
  have hqCases : q = 1 ∨ q = 2 ∨ q = 3 ∨ q = 4 := by omega
  rcases hpCases with rfl | rfl | rfl | rfl <;>
    rcases hqCases with rfl | rfl | rfl | rfl <;> omega

-- A binary rank-one block between clone cells has squared coefficient
-- equal to the product of the cell sizes. A commuting square forces equality
-- of the two squared color coefficients.
theorem square_equal_weights (m0 m1 m2 m3 c1 c2 : Nat)
    (h01 : m0*m1 = c1) (h23 : m2*m3 = c1)
    (h02 : m0*m2 = c2) (h13 : m1*m3 = c2) : c1 = c2 := by
  apply Nat.mul_self_inj.mp
  calc
    c1*c1 = (m0*m1)*(m2*m3) := by rw [h01,h23]
    _ = (m0*m2)*(m1*m3) := by simp [Nat.mul_left_comm,Nat.mul_comm]
    _ = c2*c2 := by rw [h02,h13]

theorem adjacent_equal_cells (a b m c : Nat) (hm : 0 < m)
    (ha : a*m = c) (hb : b*m = c) : a = b :=
  Nat.mul_right_cancel hm (ha.trans hb.symm)

-- A genuine finite-support proof, not an assumption of the final inequality.
private def bit (b : Bool) : Nat := if b then 1 else 0
private def card (xs : List Nat) (p : Nat → Bool) : Nat := (xs.map (fun x => bit (p x))).sum
private theorem pointwise_disjoint (a b c d : Bool)
    (hbc : (b && c) = false) (hbd : (b && d) = false) (hcd : (c && d) = false) :
    bit (a && b) + bit (a && c) + bit (a && d) ≤ bit a := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [bit]
private theorem disjoint_intersections (xs : List Nat) (a b c d : Nat → Bool)
    (hbc : ∀ i, (b i && c i) = false)
    (hbd : ∀ i, (b i && d i) = false)
    (hcd : ∀ i, (c i && d i) = false) :
    card xs (fun i => a i && b i) + card xs (fun i => a i && c i) +
      card xs (fun i => a i && d i) ≤ card xs a := by
  induction xs with
  | nil => simp [card]
  | cons x xs ih =>
    have hx := pointwise_disjoint (a x) (b x) (c x) (d x) (hbc x) (hbd x) (hcd x)
    simp only [card, List.map_cons, List.sum_cons] at ih ⊢
    omega

theorem three_disjoint_impossible (xs : List Nat) (a b c d : Nat → Bool) (k : Nat)
    (hk : k > 0) (hcenter : card xs a = 2*k)
    (hab : card xs (fun i => a i && b i) = k)
    (hac : card xs (fun i => a i && c i) = k)
    (had : card xs (fun i => a i && d i) = k)
    (hbc : ∀ i, (b i && c i) = false)
    (hbd : ∀ i, (b i && d i) = false)
    (hcd : ∀ i, (c i && d i) = false) : False := by
  have h := disjoint_intersections xs a b c d hbc hbd hcd
  omega

-- The two transitions of each color in the lifted cycle yield the sum of
-- all off-diagonal cocycle values. Pair the terms to use b_ij+b_ji=Gram_ij mod 2.
private def pairs : List Nat → List (Nat × Nat)
  | [] => []
  | x :: xs => xs.map (fun y => (x,y)) ++ pairs xs
private def cycleAdj (n i j : Nat) : Nat :=
  if i+1 = j ∨ j+1 = i ∨ (i = 0 ∧ j+1 = n) ∨ (j = 0 ∧ i+1 = n) then 1 else 0
private theorem sum_parity {α : Type} (xs : List α) (f g : α → Nat)
    (h : ∀ x, f x % 2 = g x % 2) : (xs.map f).sum % 2 = (xs.map g).sum % 2 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons,List.sum_cons]; have hx := h x; omega
private theorem odd_cycle_count (n : Nat) (hn : n = 3 ∨ n = 5 ∨ n = 7) :
    ((pairs (List.range n)).map (fun p => cycleAdj n p.1 p.2)).sum = n := by
  rcases hn with rfl | rfl | rfl <;> decide +kernel

theorem odd_cycle_exponent (n : Nat) (hn : n = 3 ∨ n = 5 ∨ n = 7)
    (b : Nat → Nat → Nat) (h : ∀ i j, (b i j + b j i) % 2 = cycleAdj n i j % 2) :
    ((pairs (List.range n)).map (fun p => b p.1 p.2 + b p.2 p.1)).sum % 2 = 1 := by
  have hs := sum_parity (pairs (List.range n)) (fun p => b p.1 p.2 + b p.2 p.1)
    (fun p => cycleAdj n p.1 p.2) (fun p => h p.1 p.2)
  rw [odd_cycle_count n hn] at hs
  rcases hn with rfl | rfl | rfl <;> simpa using hs

#print axioms root_counts
#print axioms root_norms
#print axioms second_tensor
#print axioms fourth_row0
#print axioms fourth_row1
#print axioms fourth_row2
#print axioms fourth_row3
#print axioms fourth_row4
#print axioms fourth_row5
#print axioms fourth_row6
#print axioms fourth_row7
#print axioms projection_counts
#print axioms two_components_small
#print axioms three_disjoint_impossible
#print axioms square_equal_weights
#print axioms adjacent_equal_cells
#print axioms odd_cycle_exponent
end CloneObstruction30
