import Std
namespace CheegerBounds71
set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- Quotient cells indexed by the nonzero 3-bit membership masks, minus 1.
def weights : List Nat := [8,8,2,8,2,2,0]
def qe : List (Nat × Nat × Nat) := [(0,1,1),(0,2,2),(0,3,1),(0,4,2),(0,6,2),
 (1,2,2),(1,3,1),(1,5,2),(1,6,2),(2,6,2),
 (3,4,2),(3,5,2),(3,6,2),(4,6,2),(5,6,2)]
def weight (m : Nat) : Nat := ((List.range 7).map (fun i => if m.testBit i then weights[i]! else 0)).sum
def qcut (m : Nat) : Nat := (qe.map (fun (i,j,w) => if m.testBit i != m.testBit j then w else 0)).sum
def qgood (m : Nat) : Bool := if weight m ≤ 14 then decide (weight m ≤ qcut m ∧ (m.testBit 6 = true → 12 ≤ qcut m)) else true

theorem qcert : (List.range 128).all qgood = true := by decide

theorem quotient_cut (m : Nat) (hm : m < 128) (hw : weight m ≤ 14) :
    weight m ≤ qcut m ∧ (m.testBit 6 = true → 12 ≤ qcut m) := by
  have h := List.all_eq_true.mp qcert m (List.mem_range.mpr hm)
  simp only [qgood, ite_eq_left hw, decide_eq_true_eq] at h
  exact h

theorem tight_cuts : ∀ m ∈ [85,102,120], weight m=12 ∧ qcut m=12 ∧ m.testBit 6=true := by decide

theorem blocks_cover (i : Fin 7) : ∃ m ∈ [85,102,120], m.testBit i.val=true := by
  have h : i.val=0 ∨ i.val=1 ∨ i.val=2 ∨ i.val=3 ∨ i.val=4 ∨ i.val=5 ∨ i.val=6 := by omega
  rcases h with h|h|h|h|h|h|h <;> rw [h] <;> decide

theorem partial_cut_scaling (s : Nat) : 12*(15*s+8) ≤ 15*(12*s+16) := by omega

theorem full_cut_scaling (s w c u : Nat) (hu : u≤1) (hc : w≤c) (hs : 12*u≤c) :
    12*(s*w+16*u) ≤ c*(12*s+16) := by
  have h1 := Nat.mul_le_mul_left s hc
  have h2 := Nat.mul_le_mul_left 16 hs
  grind

-- Finite inequalities used by the membership-layer estimates.
def choose2 (n : Nat) := n*(n-1)/2

theorem r4_layer (t : Nat) (ht : 1≤t ∧ t≤4) : 5 ≤ 2*t+choose2 (4-t) := by
  have h : t=1 ∨ t=2 ∨ t=3 ∨ t=4 := by omega
  rcases h with h|h|h|h <;> subst t <;> decide

theorem r5_layer (t : Nat) (ht : 1≤t ∧ t≤5) : 9 ≤ 3*t+choose2 (5-t) := by
  have h : t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 := by omega
  rcases h with h|h|h|h|h <;> subst t <;> decide

theorem r6_layer (t : Nat) (ht : t≤6) : 12 ≤ 3*t+choose2 (6-t) := by
  have h : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 ∨ t=6 := by omega
  rcases h with h|h|h|h|h|h|h <;> subst t <;> decide

-- Per-edge inequality for singleton/completely-covered cells, r=3.
def pop (r m : Nat) := (List.range r).countP (fun i => m.testBit i)
def dist (r a b : Nat) := (List.range r).countP (fun i => a.testBit i != b.testBit i)
def cellCost (a b : Nat) := ([1,2,4,7] : List Nat).countP (fun i => (a==i) != (b==i))
theorem three_cover_metric : (List.range 7).all (fun a => (List.range 7).all (fun b => decide (cellCost (a+1) (b+1) ≤ dist 3 (a+1) (b+1)))) = true := by decide

-- Edge cost for pair-complement cuts and weighted upper membership layers.
def avoidPair (a i j : Nat) : Bool := !(a.testBit i || a.testBit j)
def pairCost (r a b : Nat) := ((List.range r).map (fun i => (List.range r).countP (fun j => i<j && (avoidPair a i j != avoidPair b i j)))).sum
def upperCost (r a b : Nat) := ((List.range r).map (fun j => if decide (3≤j) && ((decide (j≤pop r a)) != (decide (j≤pop r b))) then j-2 else 0)).sum + (if (3≤r ∧ ((r≤pop r a) != (r≤pop r b))) then r-2 else 0)
-- upperCost uses layers 3..r inclusive.
def metricGood (r a b : Nat) : Bool := decide (pairCost r a b + upperCost r a b ≤ (r-2)*dist r a b)
def metricCheck (r : Nat) : Bool := (List.range (2^r-1)).all (fun a => (List.range (2^r-1)).all (fun b => metricGood r (a+1) (b+1)))
theorem four_cover_metric : metricCheck 4=true := by decide
theorem five_cover_metric : metricCheck 5=true := by decide

end CheegerBounds71
#print axioms CheegerBounds71.quotient_cut
#print axioms CheegerBounds71.tight_cuts
#print axioms CheegerBounds71.blocks_cover
#print axioms CheegerBounds71.partial_cut_scaling
#print axioms CheegerBounds71.full_cut_scaling
#print axioms CheegerBounds71.r4_layer
#print axioms CheegerBounds71.r5_layer
#print axioms CheegerBounds71.r6_layer
#print axioms CheegerBounds71.three_cover_metric
#print axioms CheegerBounds71.four_cover_metric
#print axioms CheegerBounds71.five_cover_metric
