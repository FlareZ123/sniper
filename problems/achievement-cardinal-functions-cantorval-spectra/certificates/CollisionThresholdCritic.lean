import Std

/-! Finite cores for the collision-threshold obstruction and bounded-numerator
 dyadic rigidity. The topology, Fourier analysis and infinite-series bridges
 are proved in the accompanying manuscript, not asserted here. -/
namespace CollisionThreshold

def ones : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 1 else 0) + ones bs

def zeros : List Bool → Nat
  | [] => 0
  | b :: bs => (if b then 0 else 1) + zeros bs

theorem bitPartition (bs : List Bool) : ones bs + zeros bs = bs.length := by
  induction bs with
  | nil => rfl
  | cons b bs ih => cases b <;> simp [ones, zeros] at * <;> omega

/-- A list of at least 2t-1 indexed representatives has t agreeing bits. -/
theorem majority (bs : List Bool) (t : Nat)
    (h : 2 * t - 1 ≤ bs.length) (ht : 0 < t) :
    t ≤ ones bs ∨ t ≤ zeros bs := by
  have hp := bitPartition bs
  omega

/-- More generally a failed two-way majority bounds the number of groups. -/
theorem failedMajority (bs : List Bool) (t : Nat)
    (h1 : ones bs < t) (h0 : zeros bs < t) : bs.length ≤ 2 * t - 2 := by
  have hp := bitPartition bs
  omega

def sparse (k x : Nat) : Prop := x = 1 ∨ x = k ∨ x = k+1

private theorem sum_ge_length (xs : List Nat) (h : ∀ x ∈ xs, 0 < x) :
    xs.length ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have hxs := ih (fun y hy => h y (by simp [hy]))
    simp only [List.length_cons, List.sum_cons]
    omega

private theorem sum_ge_member_plus (xs : List Nat) (x : Nat) (hx : x ∈ xs)
    (h : ∀ y ∈ xs, 0 < y) : x + xs.length ≤ xs.sum + 1 := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    have hy := h y (by simp)
    have hys : ∀ z ∈ ys, 0 < z := fun z hz => h z (by simp [hz])
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · have hlen := sum_ge_length ys hys
      simp only [List.length_cons, List.sum_cons]
      omega
    · have hlen := ih hx hys
      simp only [List.length_cons, List.sum_cons]
      omega

private theorem sum_eq_length (xs : List Nat) (h : ∀ x ∈ xs, x = 1) :
    xs.sum = xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [hx, ht]
    omega

/-- If the only values allowed are 1,k,k+1, three or more groups
must all be singleton, and there are at least k groups. -/
theorem sparseGroupGap (k : Nat) (xs : List Nat) (hk : 5 ≤ k)
    (hs : ∀ x ∈ xs, sparse k x) (hSum : sparse k xs.sum)
    (hlen : 3 ≤ xs.length) : k ≤ xs.length := by
  have hp : ∀ x ∈ xs, 0 < x := by
    intro x hx
    have hsx := hs x hx
    unfold sparse at hsx
    omega
  have hone : ∀ x ∈ xs, x = 1 := by
    intro x hx
    have hxv := hs x hx
    have hb := sum_ge_member_plus xs x hx hp
    unfold sparse at hxv hSum
    omega
  have heq := sum_eq_length xs hone
  unfold sparse at hSum
  omega

/-- The gap excludes every threshold-3 witness for sparse k>=5. -/
theorem sparseNoWitness (k : Nat) (xs : List Nat) (hk : 5 ≤ k)
    (hs : ∀ x ∈ xs, sparse k x) (hSum : sparse k xs.sum) :
    ¬ (3 ≤ xs.length ∧ xs.length ≤ 4) := by
  intro h
  have hgap := sparseGroupGap k xs hk hs hSum h.1
  omega

/-- Recursive integer coding of a subset of odd coefficients, low denominator
bit first after multiplying all subsums by their largest denominator. -/
def encode : List Nat → List Bool → Nat
  | d :: ds, b :: bs => (if b then d else 0) + 2 * encode ds bs
  | _, _ => 0

/-- All finite binary choices have distinct exact lattice sums if every
coefficient is odd. This is the finite 2-adic injectivity bridge. -/
theorem oddCodeInjective (ds : List Nat) (bs cs : List Bool)
    (hb : bs.length = ds.length) (hc : cs.length = ds.length)
    (ho : ∀ d ∈ ds, d % 2 = 1)
    (he : encode ds bs = encode ds cs) : bs = cs := by
  induction ds generalizing bs cs with
  | nil =>
    cases bs <;> cases cs <;> simp_all
  | cons d ds ih =>
    cases bs with
    | nil => simp at hb
    | cons b bs =>
      cases cs with
      | nil => simp at hc
      | cons c cs =>
        have hd := ho d (by simp)
        have htail : ∀ x ∈ ds, x % 2 = 1 := fun x hx => ho x (by simp [hx])
        have hbl : bs.length = ds.length := by simpa using hb
        have hcl : cs.length = ds.length := by simpa using hc
        cases b <;> cases c <;> simp [encode] at he ⊢
        · exact ih bs cs hbl hcl htail (by omega)
        · omega
        · omega
        · exact ih bs cs hbl hcl htail (by omega)

/-- At denominators >=4 an odd numerator cannot be an odd half-integer. -/
theorem noHalfAtHigherLevel (c q j : Nat) (hc : c % 2 = 1) (hj : 1 ≤ j) :
    c ≠ (2*q+1)*2^j := by
  intro he
  have hsplit : j = (j-1)+1 := by omega
  have hpow : 2^j = 2^(j-1)*2 := calc
    2^j = 2^((j-1)+1) := congrArg (fun z : Nat => 2^z) hsplit
    _ = 2^(j-1)*2 := Nat.pow_succ 2 (j-1)
  rw [hpow, ← Nat.mul_assoc] at he
  omega

/-- Finite product lower bound, used for the Fourier tail. -/
def deficitProduct : List Rat → Rat
  | [] => 1
  | x :: xs => (1-x) * deficitProduct xs

private theorem ratSumNonneg (xs : List Rat) (h : ∀ x ∈ xs, 0 ≤ x) :
    0 ≤ xs.sum := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.sum_cons]
    grind

theorem productLower (xs : List Rat)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ 1) :
    1 - xs.sum ≤ deficitProduct xs := by
  induction xs with
  | nil => simp [deficitProduct]; grind
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht : ∀ y ∈ xs, 0 ≤ y ∧ y ≤ 1 := fun y hy => h y (by simp [hy])
    have hih := ih ht
    have hs : 0 ≤ xs.sum := ratSumNonneg xs (fun y hy => (ht y hy).1)
    have hm := Rat.mul_le_mul_of_nonneg_left hih (show 0 ≤ 1-x by grind)
    have hn := Rat.mul_nonneg hx.1 hs
    simp only [List.sum_cons, deficitProduct]
    grind

#print axioms bitPartition
#print axioms majority
#print axioms failedMajority
#print axioms sparseGroupGap
#print axioms sparseNoWitness
#print axioms oddCodeInjective
#print axioms noHalfAtHigherLevel
#print axioms productLower
end CollisionThreshold
