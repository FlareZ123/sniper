import Std

/-! Supporting certificates for the exact-equality block-chain argument.
These are abstract finite-mass and local fort deductions. The graph-theoretic
rooted forcing, cycle-prefix and ear-extension arguments are analytic. -/
namespace FullSubdivision18

-- All weights are scaled by a common positive integer denominator.
def mass (w : α → Nat) (xs : List α) : Nat := (xs.map w).sum

def load (w : α → Nat) (has : α → β → Bool) (xs : List α) (v : β) : Nat :=
  mass w (xs.filter fun f => has f v)

theorem mass_append (w : α → Nat) (xs ys : List α) :
    mass w (xs ++ ys) = mass w xs + mass w ys := by
  simp [mass, List.sum_append]

theorem mass_positive_member {w : α → Nat} {xs : List α} {x : α}
    (hx : x ∈ xs) (hw : 0 < w x) : 0 < mass w xs := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    simp only [List.mem_cons] at hx
    simp only [mass, List.map_cons, List.sum_cons]
    rcases hx with rfl | hx
    · omega
    · have h := ih hx
      change 0 < (List.map w xs).sum at h
      omega

theorem mass_filter_partition (w : α → Nat) (test : α → Bool) (xs : List α) :
    mass w (xs.filter test) + mass w (xs.filter fun x => !test x) = mass w xs := by
  induction xs with
  | nil => simp [mass]
  | cons x xs ih =>
    cases h : test x <;>
      simp [h, mass] at ih ⊢ <;> omega

-- If a unit-mass class is known to contain v, all positive mass outside
-- the class must avoid v.  This is the saturation mechanism used below.
theorem saturating_class (unit classMass otherLoad cap : Nat)
    (hc : classMass = unit) (hcap : cap = unit)
    (hload : classMass + otherLoad ≤ cap) : otherLoad = 0 := by omega

theorem saturation_excludes_positive {w : α → Nat} {has : α → β → Bool}
    {xs : List α} {v : β} {x : α}
    (hload : load w has xs v = 0) (hx : x ∈ xs) (hw : 0 < w x) :
    has x v = false := by
  cases h : has x v with
  | false => rfl
  | true =>
    have hm : x ∈ xs.filter (fun f => has f v) := by simp [hx, h]
    have hp := mass_positive_member hm hw
    change 0 < load w has xs v at hp
    omega

-- Equality in the unit-capacity transversal bound leaves no deficit and
-- no repeated positive-weight hit.
theorem tight_transversal (unit k total hitLoad deficit extra : Nat)
    (heq : total = unit*k) (hupper : hitLoad + deficit = unit*k)
    (hlower : hitLoad = total + extra) : deficit = 0 ∧ extra = 0 := by omega

-- The three discarded families have disjoint support; remaining mass is
-- exactly the local block rank plus one.  No assertion about LP duality
-- is made here; it is used analytically to supply these masses.
theorem two_terminal_mass (unit rB rL rR o total left right off retained : Nat)
    (htotal : total = unit*(rB+rL+rR+o+1))
    (hleft : left = unit*rL) (hright : right = unit*rR)
    (hoff : off = unit*o) (hpartition : total = left+right+off+retained) :
    retained = unit*(rB+1) := by
  rw [htotal, hleft, hright, hoff] at hpartition
  simp only [Nat.mul_add] at hpartition ⊢
  omega

theorem interface_mass (unit rank all discarded remain : Nat)
    (ha : all = unit*(rank+1)) (hd : discarded = unit*rank)
    (hp : all = discarded+remain) : remain = unit := by
  rw [ha, hd, Nat.mul_add, Nat.mul_one] at hp
  omega

-- Local outside-vertex fort condition, including the artificial leaf
-- chosen iff the internal count is exactly one.
def stub (selected : Bool) (inside : Nat) : Nat :=
  if selected || inside == 1 then 1 else 0

theorem outside_stub_balances (inside : Nat) :
    inside + stub false inside ≠ 1 := by
  unfold stub
  by_cases h : inside = 1 <;> simp [h] <;> omega

theorem selected_port_has_stub (inside : Nat) : stub true inside = 1 := by
  simp [stub]

theorem stub_requires_exterior (inside exterior : Nat)
    (hfort : inside+exterior ≠ 1) (hs : stub false inside = 1) : 0 < exterior := by
  unfold stub at hs
  by_cases h : inside = 1
  · omega
  · simp [h] at hs

-- At an outside vertex with one known selected preceding neighbor,
-- excluding all but one continuation forces that continuation.
theorem force_continuation (previous extra continuation : Nat)
    (hp : previous = 1) (he : extra = 0) (hc : continuation ≤ 1)
    (hfort : previous+extra+continuation ≠ 1) : continuation = 1 := by omega

-- The case with no continuation contradicts the fort condition.
theorem no_continuation (previous other : Nat)
    (hp : previous = 1) (ho : other = 0) : previous+other = 1 := by omega

-- Initial two-terminal classes: the leaf is outside, the port is
-- outside, and its two private neighbors must have matching statuses.
theorem port_neighbors_agree (a b : Nat) (ha : a ≤ 1) (hb : b ≤ 1)
    (hfort : a+b ≠ 1) : a = b := by omega

-- If a leaf belongs to a class and the two private neighbors do not,
-- the port cannot be outside.
theorem leaf_only_impossible (l a b : Nat) (hl : l = 1)
    (ha : a = 0) (hb : b = 0) : l+a+b = 1 := by omega

-- Cycle count used for all off-chain blocks, excluding the rank-two-only
-- case where the independent bridge-backbone fort supplies one more.
theorem local_cycle_bound (rank cycles : Nat) (hr : 1 ≤ rank)
    (hc : max 1 (rank-1) ≤ cycles) : rank ≤ 2*cycles := by
  have h1 : 1 ≤ cycles := Nat.le_trans (Nat.le_max_left _ _) hc
  have h2 : rank-1 ≤ cycles := Nat.le_trans (Nat.le_max_right _ _) hc
  omega

theorem local_strict_cycle_bound (rank cycles : Nat) (hr : 1 ≤ rank)
    (h2 : rank ≠ 2) (hc : max 1 (rank-1) ≤ cycles) : rank+1 ≤ 2*cycles := by
  have h1 : 1 ≤ cycles := Nat.le_trans (Nat.le_max_left _ _) hc
  have h3 : rank-1 ≤ cycles := Nat.le_trans (Nat.le_max_right _ _) hc
  omega

theorem sum_cycle_bound (rs cs : List Nat) (extra : Nat)
    (h : rs.sum ≤ 2*cs.sum) (hx : 1 ≤ extra) :
    rs.sum+1 ≤ 2*(cs.sum+extra) := by omega

end FullSubdivision18
#print axioms FullSubdivision18.mass_append
#print axioms FullSubdivision18.mass_positive_member
#print axioms FullSubdivision18.mass_filter_partition
#print axioms FullSubdivision18.saturating_class
#print axioms FullSubdivision18.saturation_excludes_positive
#print axioms FullSubdivision18.tight_transversal
#print axioms FullSubdivision18.two_terminal_mass
#print axioms FullSubdivision18.interface_mass
#print axioms FullSubdivision18.outside_stub_balances
#print axioms FullSubdivision18.selected_port_has_stub
#print axioms FullSubdivision18.stub_requires_exterior
#print axioms FullSubdivision18.force_continuation
#print axioms FullSubdivision18.no_continuation
#print axioms FullSubdivision18.port_neighbors_agree
#print axioms FullSubdivision18.leaf_only_impossible
#print axioms FullSubdivision18.local_cycle_bound
#print axioms FullSubdivision18.local_strict_cycle_bound
#print axioms FullSubdivision18.sum_cycle_bound
