import Std

namespace TreeV104

-- A compressed perfect matching records cross-edge multiplicities and
-- pairs within one type. Replacing counts by their parity preserves feasibility.
def paritySum (xs : List Nat) : Nat := (xs.map (fun x => x % 2)).sum

theorem parity_sum_le (xs : List Nat) : paritySum xs ≤ xs.sum := by
  induction xs with
  | nil => simp [paritySum]
  | cons x xs ih =>
    simp [paritySum, List.sum_cons] at ih ⊢
    omega

theorem parity_sum_mod (xs : List Nat) : paritySum xs % 2 = xs.sum % 2 := by
  induction xs with
  | nil => simp [paritySum]
  | cons x xs ih =>
    simp [paritySum, List.sum_cons] at ih ⊢
    omega

theorem pair_remainder (n q : Nat) (hle : q ≤ n) (hpar : q%2=n%2) :
    ∃ k : Nat, n = q+2*k := by
  refine ⟨(n-q)/2, ?_⟩
  omega

theorem compressed_reduction (xs : List Nat) (n k : Nat)
    (h : n = xs.sum+2*k) : ∃ k' : Nat, n = paritySum xs+2*k' := by
  apply pair_remainder
  · have := parity_sum_le xs; omega
  · have := parity_sum_mod xs; omega

theorem compressed_criterion (n q : Nat) :
    (∃ k : Nat, n=q+2*k) ↔ q≤n ∧ q%2=n%2 := by
  constructor
  · rintro ⟨k,h⟩; omega
  · rintro ⟨hle,hp⟩; exact pair_remainder n q hle hp

theorem cut_crossing_parity (size internal cross : Nat)
    (h : size = 2*internal+cross) : size%2 = cross%2 := by omega

-- At a vertex of an oriented tree of odd total weight, write n=o+1+2δ.
-- Root deletion requires o copies at the root and o±1 at other vertices.
theorem root_condition (n o d : Int) (h : n=o+1+2*d) :
    o≤n-1 ↔ 0≤d := by omega

theorem nonroot_incoming (n o d : Int) (h : n=o+1+2*d) :
    o+1≤n ↔ 0≤d := by omega

theorem nonroot_outgoing (n o d : Int) (h : n=o+1+2*d) :
    o-1≤n ↔ -1≤d := by omega

theorem bad_positive (n o : Int) (h : n=o-1) : 1≤n ↔ 2≤o := by omega

theorem parity_defect_exists (n o : Int) (h : (n+o)%2=1) :
    ∃ d : Int, n=o+1+2*d := by
  refine ⟨(n-o-1)/2, ?_⟩
  omega

-- A side of an edge directed into a subtree has exactly R-1 outgoing
-- internal edges in the aggregate and no outgoing cut edge.
theorem oriented_side_odd (r out bad weight : Int)
    (ho : out=r-1) (hw : weight=out+r-2*bad) : weight%2=1 := by omega

theorem oriented_side_even (r out bad weight : Int)
    (ho : out=r) (hw : weight=out+r-2*bad) : weight%2=0 := by omega

-- Aggregate exact budget and sharp extremal arithmetic.
theorem budget_identity (R out delta weight t : Int)
    (ho : out=R-1) (hw : weight=out+R+2*delta) (ht : weight=2*t+1) :
    t=R-1+delta := by omega

theorem budget_lower (R alpha bad delta t : Int)
    (hd : -bad≤delta) (ha : bad≤alpha) (ht : t=R-1+delta) :
    R-1-alpha≤t := by omega

theorem tree_sharp_bound (R L P alpha n T : Int)
    (hn : n=R+L) (hp : P≤L) (ha : R-P≤2*alpha) (ht : T=R-alpha) :
    T≤n/2 := by omega

theorem peak_bound (n T N : Int) (_hn : 2≤n)
    (ht : T≤n/2) (hp : 2*N+1≤T) : 4*N+2≤n := by omega

-- One-vertex-sum block decomposition, parity and aggregate budget.
theorem block_parity (N D : Int) (h : N%2=D%2) : (N+D+1)%2=1 := by omega

theorem block_cut_shift (N e : Int) : (N+2*e)%2=N%2 := by omega

theorem block_lower_aggregate (N D k t : Int)
    (hd : D≤k-1) (ht : N+k=2*t+1) : N+D≤2*t := by omega

#print axioms parity_sum_le
#print axioms parity_sum_mod
#print axioms pair_remainder
#print axioms compressed_reduction
#print axioms compressed_criterion
#print axioms cut_crossing_parity
#print axioms root_condition
#print axioms nonroot_incoming
#print axioms nonroot_outgoing
#print axioms bad_positive
#print axioms parity_defect_exists
#print axioms oriented_side_odd
#print axioms oriented_side_even
#print axioms budget_identity
#print axioms budget_lower
#print axioms tree_sharp_bound
#print axioms peak_bound
#print axioms block_parity
#print axioms block_cut_shift
#print axioms block_lower_aggregate

end TreeV104
