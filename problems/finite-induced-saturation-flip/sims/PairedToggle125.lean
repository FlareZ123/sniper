import Std

namespace PairedToggle125

-- The two mask triangles are disjoint, and their union is the source block.
def triangleA : List Nat := [3, 13, 14]
def triangleB : List Nat := [7, 11, 12]
def sourceMasks : List Nat := [3, 7, 11, 12, 13, 14]

theorem triangles_exact :
    triangleA.all (fun a => !triangleB.contains a) = true ∧
    (triangleA ++ triangleB).all sourceMasks.contains = true ∧
    sourceMasks.all (triangleA ++ triangleB).contains = true ∧
    (3 ^^^ 13 : Nat) = 14 ∧ (7 ^^^ 11 : Nat) = 12 := by decide

-- A local column is 2*mask + sign.  All two-forbidden cases admit two
-- disjoint pairs, with distinct masks within each pair.
def localPairs : List (Nat × Nat) :=
  (List.range 6).flatMap (fun a => (List.range 6).filterMap (fun b =>
    if a < b && a / 2 != b / 2 then some (a,b) else none))

def pairOK (p q : Nat × Nat) (f g : Nat) : Bool :=
  let (a,b) := p
  let (c,d) := q
  a != c && a != d && b != c && b != d &&
  [a,b,c,d].all (fun x => x != f && x != g)

def twoPairsExist (f g : Nat) : Bool :=
  localPairs.any (fun p => localPairs.any (fun q => pairOK p q f g))

set_option maxRecDepth 10000 in
set_option maxHeartbeats 1000000 in
theorem all_local_forbidden_pairs :
    (List.range 6).all (fun f => (List.range 6).all (twoPairsExist f)) = true := by decide

-- Algebra-free dimension consequences used after the field-linear argument.
theorem isotropic_support_contradiction (k ell : Nat)
    (bases : 2 * ell + 2 ≤ k) (isotropic : 2 * (k - ell) ≤ k + 1)
    (hle : ell ≤ k) : False := by omega

theorem positive_pivot_exceeds (r s rem : Nat) (hs : 0 < s)
    (hrem : 2*r ≤ rem) : 2*r < s + rem := by omega

theorem low_internal_degree_retains_rows (N delta lost : Nat)
    (_hN : 16 ≤ N) (hdiv : N % 16 = 0)
    (hdelta : 8 * (delta + 1) ≤ N) (hlost : lost ≤ 2*delta) :
    4 * (lost + 1) < N := by omega

theorem weighted_cut_retains_cells (N delta lost : Nat)
    (_hN : 16 ≤ N) (hdiv : N % 16 = 0)
    (hdelta : 16 * (delta + 1) ≤ N) (hlost : lost ≤ 2*delta) :
    8 * (lost + 1) < N := by omega

-- Local deletion forcing, over any operations satisfying the displayed
-- zero and no-zero-divisor laws.  This verifies the final scalar step,
-- not the preceding rank-split or field-vector-space dimension arguments.
theorem deletion_forces_nonzero {R : Type} [Zero R] [Add R] [Mul R]
    (zero_add' : ∀ a : R, 0 + a = a)
    (mul_zero' : ∀ a : R, a * 0 = 0)
    (zero_mul' : ∀ a : R, 0 * a = 0)
    (no_zero_div : ∀ a b : R, a * b = 0 → a = 0 ∨ b = 0)
    (alpha beta v w : R) (hv : v ≠ 0)
    (hgood : alpha * 0 + beta * w ≠ 0) :
    alpha * 0 + beta * v ≠ 0 := by
  intro hbad
  rw [mul_zero', zero_add'] at hbad
  have hb : beta = 0 := by
    rcases no_zero_div beta v hbad with h | h
    · exact h
    · exact False.elim (hv h)
  apply hgood
  rw [hb, mul_zero', zero_mul', zero_add']

#print axioms triangles_exact
#print axioms all_local_forbidden_pairs
#print axioms isotropic_support_contradiction
#print axioms positive_pivot_exceeds
#print axioms low_internal_degree_retains_rows
#print axioms weighted_cut_retains_cells
#print axioms deletion_forces_nonzero

end PairedToggle125
