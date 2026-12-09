import Std

/-- A binary merge tree records the distinct clusters in a nested component filtration. -/
inductive MergeTree where
  | leaf
  | merge : MergeTree -> MergeTree -> MergeTree
  deriving Repr, DecidableEq

open MergeTree

def leafCount : MergeTree -> Nat
  | .leaf => 1
  | .merge l r => leafCount l + leafCount r

def nodeCount : MergeTree -> Nat
  | .leaf => 1
  | .merge l r => 1 + nodeCount l + nodeCount r

theorem merge_tree_node_count (t : MergeTree) :
    nodeCount t = 2 * leafCount t - 1 := by
  induction t with
  | leaf => simp [nodeCount, leafCount]
  | merge l r ihl ihr =>
      simp [nodeCount, leafCount, ihl, ihr]
      omega

/-- A sequence that contracts by at least r at each step has a geometric tail. -/
theorem left_geometric_decay (r : Rat) (hr0 : 0 <= r)
    (u : Nat -> Rat) (hu0 : ∀ n, 0 <= u n)
    (hstep : ∀ n, u (n + 1) <= r * u n) :
    ∀ a k, u (a + k) <= u a * r ^ k := by
  intro a k
  induction k with
  | zero => simp
  | succ k ih =>
      have hs := hstep (a + k)
      have hm := mul_le_mul_of_nonneg_left ih hr0
      calc
        u (a + (k + 1)) <= r * u (a + k) := by simpa [Nat.add_assoc] using hs
        _ <= r * (u a * r ^ k) := hm
        _ = u a * r ^ (k + 1) := by
          simp [pow_succ, mul_assoc, mul_left_comm, mul_comm]

/-- The reverse-time version of geometric contraction. -/
theorem right_geometric_decay_aux (r : Rat) (hr0 : 0 <= r)
    (v : Nat -> Rat) (hv0 : ∀ n, 0 <= v n)
    (hstep : ∀ n, v n <= r * v (n + 1)) :
    ∀ b k, k <= b -> v (b - k) <= r ^ k * v b := by
  intro b k
  induction k with
  | zero => intro _; simp
  | succ k ih =>
      intro hk
      have hk' : k <= b := by omega
      have hi := ih b hk'
      have hidx : b - (k + 1) + 1 = b - k := by omega
      have hs := hstep (b - (k + 1))
      have hm := mul_le_mul_of_nonneg_left hi hr0
      calc
        v (b - (k + 1)) <= r * v (b - (k + 1) + 1) := hs
        _ = r * v (b - k) := by rw [hidx]
        _ <= r * (r ^ k * v b) := hm
        _ = r ^ (k + 1) * v b := by
          simp [pow_succ, mul_assoc, mul_left_comm, mul_comm]

theorem right_geometric_decay (r : Rat) (hr0 : 0 <= r)
    (v : Nat -> Rat) (hv0 : ∀ n, 0 <= v n)
    (hstep : ∀ n, v n <= r * v (n + 1)) :
    ∀ j b, j <= b -> v j <= r ^ (b - j) * v b := by
  intro j b hj
  have hidx : b - (b - j) = j := by omega
  simpa [hidx] using
    right_geometric_decay_aux r hr0 v hv0 hstep b (b - j) (by omega)

/--
If one envelope component contracts forward and the other contracts backward,
their maximum is bounded by the sum of the two endpoint geometric tails.
-/
theorem max_two_sided_envelope (r : Rat) (hr0 : 0 <= r)
    (u v : Nat -> Rat) (hu0 : ∀ n, 0 <= u n) (hv0 : ∀ n, 0 <= v n)
    (hleft : ∀ n, u (n + 1) <= r * u n)
    (hright : ∀ n, v n <= r * v (n + 1)) :
    ∀ a j b, a <= j -> j <= b ->
      max (u j) (v j) <= u a * r ^ (j - a) + v b * r ^ (b - j) := by
  intro a j b haj hjb
  have hu := left_geometric_decay r hr0 u hu0 hleft a (j - a)
  have huv : u (a + (j - a)) = u j := by congr 1 <;> omega
  have hv := right_geometric_decay r hr0 v hv0 hright j b hjb
  have hleft' : u j <= u a * r ^ (j - a) := by simpa [huv] using hu
  have hright' : v j <= v b * r ^ (b - j) := by simpa [mul_comm] using hv
  have htermL : 0 <= v b * r ^ (b - j) :=
    mul_nonneg (hv0 b) (pow_nonneg hr0 _)
  have htermR : 0 <= u a * r ^ (j - a) :=
    mul_nonneg (hu0 a) (pow_nonneg hr0 _)
  apply max_le
  · exact hleft'.trans (le_add_of_nonneg_right htermL)
  · exact hright'.trans (le_add_of_nonneg_left htermR)

def geomSum (r : Rat) (n : Nat) : Rat :=
  ∑ j ∈ Finset.range (n + 1), r ^ j

theorem reverse_geometric_sum (r : Rat) (n : Nat) :
    (∑ j ∈ Finset.range (n + 1), r ^ (n - j)) = geomSum r n := by
  unfold geomSum
  simpa using (Finset.sum_range_reflect (f := fun j => r ^ j) (n + 1)).symm

theorem geomSum_mul (r : Rat) (n : Nat) :
    (1 - r) * geomSum r n = 1 - r ^ (n + 1) := by
  induction n with
  | zero => simp [geomSum]
  | succ n ih =>
      unfold geomSum at *
      rw [Finset.sum_range_succ]
      rw [Finset.mul_add]
      rw [ih]
      simp [pow_succ]
      <;> ring

theorem geomSum_le (r : Rat) (hr0 : 0 <= r) (hr1 : r < 1) (n : Nat) :
    geomSum r n <= 1 / (1 - r) := by
  have hpos : 0 < 1 - r := by omega
  have hpow : 0 <= r ^ (n + 1) := pow_nonneg hr0 _
  have hmul := geomSum_mul r n
  have hle : (1 - r) * geomSum r n <= 1 := by linarith
  apply (le_div_iff₀ hpos).2
  simpa [mul_comm] using hle

/--
A finite sequence dominated by the two endpoint tails has a bounded sum,
with a constant independent of the interval length.
-/
theorem envelope_sum_le (A B r : Rat) (hA : 0 <= A) (hB : 0 <= B)
    (hr0 : 0 <= r) (hr1 : r < 1) (n : Nat) (u : Nat -> Rat)
    (hu : ∀ j ∈ Finset.range (n + 1),
      u j <= A * r ^ j + B * r ^ (n - j)) :
    (∑ j ∈ Finset.range (n + 1), u j) <= (A + B) / (1 - r) := by
  have hsum :
      (∑ j ∈ Finset.range (n + 1), u j) <=
        (∑ j ∈ Finset.range (n + 1), (A * r ^ j + B * r ^ (n - j))) := by
    apply Finset.sum_le_sum
    intro j hj
    exact hu j hj
  have hexpand :
      (∑ j ∈ Finset.range (n + 1), (A * r ^ j + B * r ^ (n - j))) =
        (A + B) * geomSum r n := by
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
      reverse_geometric_sum]
    simp only [geomSum]
    ring
  have hgeom := geomSum_le r hr0 hr1 n
  have hfactor : 0 <= A + B := by omega
  calc
    (∑ j ∈ Finset.range (n + 1), u j)
        <= (∑ j ∈ Finset.range (n + 1), (A * r ^ j + B * r ^ (n - j))) := hsum
    _ = (A + B) * geomSum r n := hexpand
    _ <= (A + B) * (1 / (1 - r)) :=
      mul_le_mul_of_nonneg_left hgeom hfactor
    _ = (A + B) / (1 - r) := by ring
