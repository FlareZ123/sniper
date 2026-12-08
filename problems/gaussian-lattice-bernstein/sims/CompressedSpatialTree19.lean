import Std

/-!
Discrete cores of the compressed-spatial-tree Bernstein estimate.
The analytic grand-maximal, Fourier, Taylor and norm estimates are not
formalized here.  The integer statements below encode the branching/charge
budget, scale-density summation, adjacent-grid boundary spacing, and first
crossing argument used in the geometric proof.
-/
namespace CompressedSpatialTree19

def branchCount : List Nat → Nat
  | [] => 0
  | k :: ks => (if 2 ≤ k then 1 else 0) + branchCount ks

theorem branch_count_bound (l : List Nat) (h : ∀ k ∈ l, 1 ≤ k) :
    branchCount l + l.length ≤ l.sum := by
  induction l with
  | nil => simp [branchCount]
  | cons k ks ih =>
    have hk : 1 ≤ k := h k (by simp)
    have hks : ∀ a ∈ ks, 1 ≤ a := by
      intro a ha
      exact h a (by simp [ha])
    have ht := ih hks
    simp only [branchCount, List.length_cons, List.sum_cons]
    split <;> omega

/-- A level is recorded by the positive child counts of its occupied parents.
The indices are the actual occupied-cell counts before and after the levels. -/
inductive Levels : Nat → Nat → Type where
  | done (n : Nat) : Levels n n
  | step (kids : List Nat) (positive : ∀ k ∈ kids, 1 ≤ k)
      {finish : Nat} (rest : Levels kids.length finish) :
      Levels kids.sum finish

def branchTotal {start finish : Nat} : Levels start finish → Nat
  | .done _ => 0
  | .step kids _ rest => branchCount kids + branchTotal rest

theorem branching_budget {start finish : Nat} (levels : Levels start finish) :
    branchTotal levels + finish ≤ start := by
  induction levels with
  | done n => simp [branchTotal]
  | step kids positive rest ih =>
    have h := branch_count_bound kids positive
    simp only [branchTotal]
    omega

/-- Counting every initial component once and every newly merged component
once gives at most 2n-1 distinct nonempty components. -/
theorem compressed_component_budget {n finish : Nat}
    (levels : Levels n finish) (hfinish : 1 ≤ finish) :
    n + branchTotal levels + 1 ≤ 2*n := by
  have h := branching_budget levels
  omega

theorem sum_le_cap_mul_length (l : List Nat) (cap : Nat)
    (h : ∀ k ∈ l, k ≤ cap) : l.sum ≤ cap * l.length := by
  induction l with
  | nil => simp
  | cons k ks ih =>
    have hk := h k (by simp)
    have ht := ih (by intro a ha; exact h a (by simp [ha]))
    simp only [List.sum_cons, List.length_cons, Nat.mul_succ]
    omega

/-- Each bad cell is charged to a branching node with bounded multiplicity.
The list contains the numbers of charges assigned to individual nodes. -/
theorem charge_budget {n finish cap : Nat} (levels : Levels n finish)
    (hfinish : 1 ≤ finish) (charges : List Nat)
    (hlen : charges.length ≤ branchTotal levels)
    (hcap : ∀ k ∈ charges, k ≤ cap) :
    charges.sum ≤ cap * (n - 1) := by
  have hb := branching_budget levels
  have hh : charges.length ≤ n-1 := by omega
  exact Nat.le_trans (sum_le_cap_mul_length charges cap hcap)
    (Nat.mul_le_mul_left cap hh)

/-- Sum of integer powers 1+q+...+q^(len-1). -/
def geo (q : Nat) : Nat → Nat
  | 0 => 0
  | len+1 => q^len + geo q len

theorem geo_le_two_pow (q len : Nat) (hq : 2 ≤ q) :
    geo q (len+1) ≤ 2 * q^len := by
  induction len with
  | zero => simp [geo]
  | succ len ih =>
    have hqmul : 2 * q^len ≤ q^(len+1) := by
      rw [Nat.pow_succ, Nat.mul_comm 2 (q^len)]
      exact Nat.mul_le_mul_left _ hq
    calc
      geo q (len+1+1) = q^(len+1) + geo q (len+1) := rfl
      _ ≤ q^(len+1) + q^(len+1) :=
        Nat.add_le_add_left (Nat.le_trans ih hqmul) _
      _ = 2 * q^(len+1) := by omega

/-- Pointwise density sum after clearing denominators by the largest
scale's volume. Counts are ordered from finest to coarsest scale. -/
def weightedDensity (q : Nat) : List Nat → Nat
  | [] => 0
  | k :: ks => k * q^ks.length + weightedDensity q ks

theorem weightedDensity_le_geo (q cap : Nat) (l : List Nat)
    (h : ∀ k ∈ l, k ≤ cap) : weightedDensity q l ≤ cap * geo q l.length := by
  induction l with
  | nil => simp [weightedDensity, geo]
  | cons k ks ih =>
    have hk : k ≤ cap := h k (by simp)
    have ht := ih (by intro a ha; exact h a (by simp [ha]))
    simp only [weightedDensity, List.length_cons, geo, Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right _ hk) ht

/-- For q=2^d>=2, bounded multiplicity at each scale gives a pointwise
sum of reciprocal volumes at most twice cap times the largest reciprocal
volume. Multiplication by q^(l.length-1) clears the denominators. -/
theorem weak_density_budget (q cap : Nat) (l : List Nat)
    (hq : 2 ≤ q) (hne : l ≠ []) (h : ∀ k ∈ l, k ≤ cap) :
    weightedDensity q l ≤ 2 * cap * q^(l.length-1) := by
  cases l with
  | nil => exact False.elim (hne rfl)
  | cons k ks =>
    have h0 := weightedDensity_le_geo q cap (k::ks) h
    have h1 := Nat.mul_le_mul_left cap (geo_le_two_pow q ks.length hq)
    simp only [List.length_cons, Nat.add_sub_cancel] at h0 ⊢
    calc
      weightedDensity q (k::ks) ≤ cap * geo q (ks.length+1) := h0
      _ ≤ cap * (2*q^ks.length) := h1
      _ = 2*cap*q^ks.length := by
        rw [← Nat.mul_assoc, Nat.mul_comm cap 2]

/-- A connected chain with increments bounded by step cannot jump from
at most threshold to above threshold+step on its first crossing. -/
def ForwardSteps (step : Nat) : List Nat → Prop
  | [] => True
  | [_] => True
  | a :: b :: xs => b ≤ a + step ∧ ForwardSteps step (b::xs)

theorem first_crossing (step threshold a : Nat) (xs : List Nat)
    (ha : a ≤ threshold) (hpath : ForwardSteps step (a::xs))
    (hfar : ∃ b ∈ xs, threshold < b) :
    ∃ b ∈ xs, threshold < b ∧ b ≤ threshold + step := by
  induction xs generalizing a with
  | nil => simp at hfar
  | cons b ys ih =>
    have hp : b ≤ a+step ∧ ForwardSteps step (b::ys) := hpath
    by_cases hb : threshold < b
    · exact ⟨b, by simp, hb, by omega⟩
    · have htail : ∃ c ∈ ys, threshold < c := by
        obtain ⟨c, hc, htc⟩ := hfar
        simp only [List.mem_cons] at hc
        rcases hc with rfl | hc
        · omega
        · exact ⟨c, hc, htc⟩
      obtain ⟨c, hc, htc, hupper⟩ := ih b (by omega) hp.2 htail
      exact ⟨c, by simp [hc], htc, hupper⟩

/-- For a fixed component, the diameter and separation tests hold on a
single interval of scales: if they hold at the endpoints, they hold between. -/
theorem good_between (diam gap a b t0 t t1 : Nat)
    (hlo : t0 ≤ t) (hhi : t ≤ t1)
    (hdiam : diam ≤ a*t0) (hgap : b*t1 < gap) :
    diam ≤ a*t ∧ b*t < gap := by
  exact ⟨Nat.le_trans hdiam (Nat.mul_le_mul_left a hlo),
    Nat.lt_of_le_of_lt (Nat.mul_le_mul_left b hhi) hgap⟩

/-- Boundary points belonging to distinct one-third shifts of a grid
are separated by at least one third of the cell side.  Coordinates are
scaled so that a third of a cell side is the positive integer u. -/
theorem shift_boundary_distinct (k l r s : Int)
    (hr0 : 0 ≤ r) (hr3 : r < 3) (hs0 : 0 ≤ s) (hs3 : s < 3)
    (hrs : r ≠ s) : 3*k+r ≠ 3*l+s := by omega

theorem two_shift_boundaries_impossible (u x y k l r s : Int)
    (hu : 0 < u) (hshort : y-x < u)
    (hr0 : 0 ≤ r) (hr3 : r < 3) (hs0 : 0 ≤ s) (hs3 : s < 3)
    (hrs : r ≠ s)
    (hx1 : x < (3*k+r)*u) (hy1 : (3*k+r)*u ≤ y)
    (hx2 : x < (3*l+s)*u) (hy2 : (3*l+s)*u ≤ y) : False := by
  have hne := shift_boundary_distinct k l r s hr0 hr3 hs0 hs3 hrs
  rcases Int.lt_or_gt_of_ne hne with hlt | hgt
  · have hh : 3*k+r+1 ≤ 3*l+s := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hh (Int.le_of_lt hu)
    rw [Int.add_mul, Int.one_mul] at hm
    omega
  · have hh : 3*l+s+1 ≤ 3*k+r := by omega
    have hm := Int.mul_le_mul_of_nonneg_right hh (Int.le_of_lt hu)
    rw [Int.add_mul, Int.one_mul] at hm
    omega

#print axioms branch_count_bound
#print axioms branching_budget
#print axioms compressed_component_budget
#print axioms charge_budget
#print axioms geo_le_two_pow
#print axioms weightedDensity_le_geo
#print axioms weak_density_budget
#print axioms first_crossing
#print axioms good_between
#print axioms shift_boundary_distinct
#print axioms two_shift_boundaries_impossible

end CompressedSpatialTree19
