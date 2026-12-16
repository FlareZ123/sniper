import Std

/- Exact finite scalar certificate only. The graph-to-residue reduction is
   the analytic theorem in the associated manuscript. No native_decide,
   bv_decide, external axioms, or unproved graph assumptions are used here. -/
namespace SixLabelQuotientOrders129
set_option maxRecDepth 100000
set_option maxHeartbeats 0

structure Row where
  q : Nat
  m : Nat
  n : Nat
  u : Int
  v : Int
  w : Int
  deriving Repr, DecidableEq

def orders : List Nat := [3,5,7,9,11,13,15,17,19]
def rows : List Row := [
  ⟨3, 0, 1, -2, -1, 1⟩,
  ⟨3, 1, 0, -2, -1, -1⟩,
  ⟨3, 2, 2, -2, -1, 0⟩,
  ⟨5, 0, 2, -2, 0, 0⟩,
  ⟨5, 1, 1, -2, 0, 2⟩,
  ⟨5, 2, 0, -2, -1, -1⟩,
  ⟨5, 3, 4, -2, -1, 0⟩,
  ⟨5, 4, 3, -2, -1, 1⟩,
  ⟨7, 0, 3, -2, 0, 0⟩,
  ⟨7, 1, 2, -2, 0, 2⟩,
  ⟨7, 2, 1, -1, 0, 2⟩,
  ⟨7, 3, 0, -2, -1, -1⟩,
  ⟨7, 4, 6, -2, -1, 0⟩,
  ⟨7, 5, 5, -2, -1, 1⟩,
  ⟨7, 6, 4, -2, 0, -2⟩,
  ⟨9, 0, 4, -2, 0, 0⟩,
  ⟨9, 1, 3, -2, 0, 2⟩,
  ⟨9, 2, 2, -2, 2, 0⟩,
  ⟨9, 3, 1, -1, 1, 2⟩,
  ⟨9, 4, 0, -2, -1, -1⟩,
  ⟨9, 5, 8, -2, -1, 0⟩,
  ⟨9, 6, 7, -2, -1, 1⟩,
  ⟨9, 7, 6, -2, 1, -1⟩,
  ⟨9, 8, 5, -2, 0, -2⟩,
  ⟨11, 0, 5, -2, 0, 0⟩,
  ⟨11, 1, 4, -2, 0, 2⟩,
  ⟨11, 2, 3, -2, 1, 1⟩,
  ⟨11, 3, 2, -1, 1, 1⟩,
  ⟨11, 4, 1, 0, -2, 2⟩,
  ⟨11, 5, 0, -2, -1, -1⟩,
  ⟨11, 6, 10, -2, -1, 0⟩,
  ⟨11, 7, 9, -2, -1, 1⟩,
  ⟨11, 8, 8, -2, 2, 0⟩,
  ⟨11, 9, 7, -2, 1, 0⟩,
  ⟨11, 10, 6, -2, 0, -2⟩,
  ⟨13, 0, 6, -2, 0, 0⟩,
  ⟨13, 1, 5, -2, 0, 2⟩,
  ⟨13, 2, 4, -2, 1, 0⟩,
  ⟨13, 3, 3, -2, 2, 0⟩,
  ⟨13, 4, 2, -1, 1, 2⟩,
  ⟨13, 5, 1, 0, -2, 2⟩,
  ⟨13, 6, 0, -2, -1, -1⟩,
  ⟨13, 7, 12, -2, -1, 0⟩,
  ⟨13, 8, 11, -2, -1, 1⟩,
  ⟨13, 9, 10, -1, 1, -1⟩,
  ⟨13, 10, 9, -1, 1, 1⟩,
  ⟨13, 11, 8, -2, 1, 1⟩,
  ⟨13, 12, 7, -2, 0, -2⟩,
  ⟨15, 0, 7, -2, 0, 0⟩,
  ⟨15, 1, 6, -2, 0, 2⟩,
  ⟨15, 2, 5, -2, 1, -1⟩,
  ⟨15, 3, 4, -1, 1, -1⟩,
  ⟨15, 4, 3, -1, 1, 1⟩,
  ⟨15, 5, 2, -1, 2, 1⟩,
  ⟨15, 6, 1, 0, -2, 2⟩,
  ⟨15, 7, 0, -2, -1, -1⟩,
  ⟨15, 8, 14, -2, -1, 0⟩,
  ⟨15, 9, 13, -2, -1, 1⟩,
  ⟨15, 10, 12, -1, 1, -2⟩,
  ⟨15, 11, 11, -2, 2, 0⟩,
  ⟨15, 12, 10, -2, 1, -1⟩,
  ⟨15, 13, 9, -1, -2, 1⟩,
  ⟨15, 14, 8, -2, 0, -2⟩,
  ⟨17, 0, 8, -2, 0, 0⟩,
  ⟨17, 1, 7, -2, 0, 2⟩,
  ⟨17, 2, 6, -1, 0, 2⟩,
  ⟨17, 3, 5, -2, 1, 1⟩,
  ⟨17, 4, 4, -2, 2, 0⟩,
  ⟨17, 5, 3, -1, 1, 2⟩,
  ⟨17, 6, 2, 0, -1, 2⟩,
  ⟨17, 7, 1, 0, -2, 2⟩,
  ⟨17, 8, 0, -2, -1, -1⟩,
  ⟨17, 9, 16, -2, -1, 0⟩,
  ⟨17, 10, 15, -2, -1, 1⟩,
  ⟨17, 11, 14, -1, 2, 0⟩,
  ⟨17, 12, 13, -1, 1, -1⟩,
  ⟨17, 13, 12, -1, 1, 1⟩,
  ⟨17, 14, 11, -2, 1, 0⟩,
  ⟨17, 15, 10, -1, -2, 1⟩,
  ⟨17, 16, 9, -2, 0, -2⟩,
  ⟨19, 0, 9, -2, 0, 0⟩,
  ⟨19, 1, 8, -2, 0, 2⟩,
  ⟨19, 2, 7, -1, 0, 2⟩,
  ⟨19, 3, 6, -2, 1, 0⟩,
  ⟨19, 4, 5, -1, 1, -1⟩,
  ⟨19, 5, 4, -1, 1, 1⟩,
  ⟨19, 6, 3, -1, 2, 0⟩,
  ⟨19, 7, 2, 0, -1, 2⟩,
  ⟨19, 8, 1, 0, -2, 2⟩,
  ⟨19, 9, 0, -2, -1, -1⟩,
  ⟨19, 10, 18, -2, -1, 0⟩,
  ⟨19, 11, 17, -2, -1, 1⟩,
  ⟨19, 12, 16, -1, 2, -1⟩,
  ⟨19, 13, 15, -1, 1, -2⟩,
  ⟨19, 14, 14, -2, 2, 0⟩,
  ⟨19, 15, 13, -1, 1, 2⟩,
  ⟨19, 16, 12, -2, 1, 1⟩,
  ⟨19, 17, 11, -1, -2, 1⟩,
  ⟨19, 18, 10, -2, 0, -2⟩]

def valid (r : Row) : Bool := decide (
  0 < r.q ∧ r.m < r.q ∧ r.n < r.q ∧
  r.n = ((r.q-1)/2 + r.q-r.m) % r.q ∧
  (2*r.m+2*r.n+1) % r.q = 0 ∧
  (-2 : Int) ≤ r.u ∧ r.u ≤ 2 ∧
  (-2 : Int) ≤ r.v ∧ r.v ≤ 2 ∧
  (-2 : Int) ≤ r.w ∧ r.w ≤ 2 ∧
  0 < r.u.natAbs+r.v.natAbs+r.w.natAbs ∧
  r.u.natAbs+r.v.natAbs+r.w.natAbs ≤ 4 ∧
  (r.u * Int.ofNat r.m + r.v * Int.ofNat r.n + r.w) % Int.ofNat r.q = 0)

def targetPairs : List (Nat × Nat) :=
  orders.flatMap (fun q => (List.range q).map (fun m => (q,m)))

theorem table_length : rows.length = 99 := by decide

theorem table_coverage : rows.map (fun r => (r.q,r.m)) = targetPairs := by decide

theorem all_rows_valid : rows.all valid = true := by decide

/-- Every m at each of the nine stated odd orders has an explicit, checked
    short relation in the ledger. This is a closed finite statement. -/
theorem every_small_pair_certified :
  orders.all (fun q => (List.range q).all (fun m =>
    rows.any (fun r => (r.q == q) && (r.m == m) && valid r))) = true := by decide

#print axioms table_length
#print axioms table_coverage
#print axioms all_rows_valid
#print axioms every_small_pair_certified
end SixLabelQuotientOrders129
