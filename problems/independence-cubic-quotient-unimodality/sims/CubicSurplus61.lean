import Std

/-! Finite combinatorial and exact scalar core of the cubic-surplus theorem.
    Complex analysis and the passage from a graph to its cover incidence
    counts are proved in the accompanying manuscript, not assumed here. -/
namespace CubicSurplus61

/-- Number of unordered pairs in an n-element set, via the insertion recurrence. -/
def pairs : Nat → Nat
  | 0 => 0
  | n+1 => pairs n + n

theorem pairs_twice (n : Nat) : 2 * pairs n = n * (n-1) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    cases n with
    | zero => rfl
    | succ k =>
      simp only [pairs, Nat.succ_sub_one] at *
      rw [Nat.mul_add, ih]
      simp only [Nat.succ_mul, Nat.mul_succ]
      omega

theorem collision_le_pairs (n : Nat) : n-1 ≤ pairs n := by
  cases n with
  | zero => decide
  | succ n => simp [pairs]

theorem twice_pairs_le (d s : Nat) (h : d ≤ s) :
    2 * pairs d ≤ s * (d-1) := by
  rw [pairs_twice]
  exact Nat.mul_le_mul_right _ h

/-- Number of edges to the selected cover, cardinality of its neighborhood,
    and duplicate incidences, for a list of neighborhood hit-counts. -/
def incidences : List Nat → Nat
  | [] => 0
  | n::ns => n + incidences ns

def unionSize : List Nat → Nat
  | [] => 0
  | n::ns => (if n=0 then 0 else 1) + unionSize ns

def excess : List Nat → Nat
  | [] => 0
  | n::ns => (n-1) + excess ns

def pairSum : List Nat → Nat
  | [] => 0
  | n::ns => pairs n + pairSum ns

def shared : List Nat → Nat
  | [] => 0
  | n::ns => (if n≥2 then n else 0) + shared ns

theorem incidence_decomposition (ns : List Nat) :
    incidences ns = unionSize ns + excess ns := by
  induction ns with
  | nil => rfl
  | cons n ns ih =>
    simp only [incidences, unionSize, excess, ih]
    split <;> omega

/-- Hall's inequality |J|≤|N(J)| ensures the exact nonnegative exponent
    decomposition used in the normalized independence polynomial. -/
theorem overlap_exponent (ns : List Nat) (j : Nat)
    (hall : j ≤ unionSize ns) :
    incidences ns - j = (unionSize ns - j) + excess ns := by
  rw [incidence_decomposition]
  omega

theorem overlap_le_pair_sum (ns : List Nat) : excess ns ≤ pairSum ns := by
  induction ns with
  | nil => decide
  | cons n ns ih =>
    simp only [excess, pairSum]
    have h := collision_le_pairs n
    omega

theorem aggregate_pair_bound (ns : List Nat) (s : Nat)
    (h : ∀ n ∈ ns, n ≤ s) : 2 * pairSum ns ≤ s * excess ns := by
  induction ns with
  | nil => simp [pairSum, excess]
  | cons n ns ih =>
    have hn : n ≤ s := h n (by simp)
    have ht : ∀ m ∈ ns, m ≤ s := by
      intro m hm
      exact h m (by simp [hm])
    have h1 := twice_pairs_le n s hn
    have h2 := ih ht
    simp only [pairSum, excess, Nat.mul_add]
    omega

/-- Every shared (nonprivate) incidence belongs to a vertex of degree ≥2;
    their total is at most twice the total degree surplus. -/
theorem shared_bound (ns : List Nat) : shared ns ≤ 2 * excess ns := by
  induction ns with
  | nil => decide
  | cons n ns ih =>
    simp only [shared, excess, Nat.mul_add]
    split <;> omega

theorem union_all_positive (ns : List Nat) (h : ∀ n ∈ ns, 0 < n) :
    unionSize ns = ns.length := by
  induction ns with
  | nil => rfl
  | cons n ns ih =>
    have hn : n ≠ 0 := by have := h n (by simp); omega
    have ht : ∀ m ∈ ns, 0 < m := by
      intro m hm
      exact h m (by simp [hm])
    simp [unionSize, hn, ih ht, Nat.add_comm]

/-- Exact edge surplus decomposition for a graph with a maximum independent
    set I, whose vertices all have positive degree.  The list has one entry
    for each i∈I and ec is the number of cover edges. -/
theorem edge_surplus (ns : List Nat) (ec : Nat)
    (h : ∀ n ∈ ns, 0 < n) :
    ec + incidences ns - ns.length = ec + excess ns := by
  rw [incidence_decomposition, union_all_positive ns h]
  omega

/-- The factor 3 is a valid uniform exponent bound in the relative-product
    comparison if R≤9/2 and x/R≥1/3: for the later trigonometric lobes
    it suffices to use e>8/3, and for the initial lobe R-x≤2R/3. -/
theorem lobe_constants :
    ((2 : Rat) * (9/2) / 3 ≤ 3) ∧
    ((2 : Rat) * (9/2) * (1-(1/3)^2) / (8/3) ≤ 3) := by
  decide +kernel

/-- Exact Taylor enclosure for e²: S_11 and the geometric majorant of
    its remaining positive terms.  The analytic Taylor/geometric argument
    is stated in the proof. -/
def expTwoPartial : Rat :=
  1 + 2 + 2 + 4/3 + 2/3 + 4/15 + 4/45 + 8/315 + 2/315 + 4/2835 + 4/14175 + 8/155925

def expTwoTail : Rat := (4/467775) / (1-2/13)

theorem exp_two_bracket_certificate :
    (7389/1000 : Rat) < expTwoPartial ∧
    expTwoPartial + expTwoTail < (73891/10000 : Rat) := by
  decide +kernel

/-- Exact positive Taylor enclosure for e³. -/
def taylorTerm (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => taylorTerm x n * x / (n+1 : Nat)

def taylorPartial (x : Rat) : Nat → Rat
  | 0 => 1
  | n+1 => taylorPartial x n + taylorTerm x (n+1)

theorem exp_three_bracket_certificate :
    taylorPartial 3 12 + taylorTerm 3 13 / (1-3/14) < (201/10 : Rat) := by
  decide +kernel

/-- The scalar threshold, level-interval endpoints, and d-bounds. -/
def a0 : Rat := 567/2500
def a1 : Rat := 57/250
def elo : Rat := 7389/1000
def ehi : Rat := 73891/10000
def lo : Rat := 41/10
def hi : Rat := 118/25
def dlo : Rat := (elo-1-hi+a0*hi^2)/hi^3
def dhi : Rat := (ehi-1-lo+a1*lo^2)/lo^3

theorem level_constants :
    a0+1/1000 < 1/(ehi-3) ∧ 1/(elo-3) < a1 ∧
    a0*lo^2-2*lo+elo-3 > 0 ∧ a0*hi^2-2*hi+elo-3 > 0 ∧
    lo < 1/a0 ∧ 1/a0 < hi ∧ 0 < dlo ∧ dlo < dhi := by
  decide +kernel

theorem monotone_d_certificate :
    (1/a0 : Rat) < 3*(elo-1) := by
  decide +kernel

theorem root_geometry_certificate :
    1+(1+a1)/dlo < (9/2)^2 ∧
    a0/(2*dhi) + 1/(2*(1+a1+dhi)) > (3/2 : Rat) := by
  decide +kernel

/-- With delta≤1/1000, the upper bound for the relative error at a root
    is strictly less than 1. e^(3+.0405) is bounded above by
    (201/10)/(1-81/2000), using e^v≤1/(1-v) for 0≤v<1. -/
theorem relative_error_contradiction :
    (1/1000 : Rat)*(729/16)*(201/10)/(1-81/2000) < 1 := by
  decide +kernel

#print axioms pairs_twice
#print axioms collision_le_pairs
#print axioms twice_pairs_le
#print axioms incidence_decomposition
#print axioms overlap_exponent
#print axioms overlap_le_pair_sum
#print axioms aggregate_pair_bound
#print axioms shared_bound
#print axioms union_all_positive
#print axioms edge_surplus
#print axioms lobe_constants
#print axioms exp_two_bracket_certificate
#print axioms exp_three_bracket_certificate
#print axioms level_constants
#print axioms monotone_d_certificate
#print axioms root_geometry_certificate
#print axioms relative_error_contradiction
end CubicSurplus61
