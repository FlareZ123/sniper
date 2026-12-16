import Std
namespace MaximumInsertion26

def below (m : Nat) (xs : List Nat) : List Nat := xs.filter (fun x => x < m)

def inversions : List Nat → Nat
  | [] => 0
  | x :: xs => (below x xs).length + inversions xs

def triples321 : List Nat → Nat
  | [] => 0
  | x :: xs => inversions (below x xs) + triples321 xs

theorem below_append (m : Nat) (a b : List Nat) :
    below m (a ++ b) = below m a ++ below m b := by
  simp [below]

theorem below_cons_of_lt {m x : Nat} (h : x < m) (xs : List Nat) :
    below m (x :: xs) = x :: below m xs := by
  simp [below, h]

theorem below_cons_of_ge {m x : Nat} (h : m ≤ x) (xs : List Nat) :
    below m (x :: xs) = below m xs := by
  simp [below, Nat.not_lt.mpr h]

theorem below_all (m : Nat) (xs : List Nat)
    (h : ∀ x ∈ xs, x < m) : below m xs = xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [below_cons_of_lt (h x (by simp)), ih]
    intro y hy
    exact h y (by simp [hy])

-- The exact insertion identity holds even for repeated entries in the old list.
theorem inversion_insert_max (a b : List Nat) (m : Nat)
    (ha : ∀ x ∈ a, x < m) (hb : ∀ x ∈ b, x < m) :
    inversions (a ++ m :: b) = inversions (a ++ b) + b.length := by
  induction a with
  | nil => simp [inversions, below_all m b hb, Nat.add_comm]
  | cons x xs ih =>
    have hx : x < m := ha x (by simp)
    have ht : ∀ y ∈ xs, y < m := by
      intro y hy; exact ha y (by simp [hy])
    simp only [List.cons_append, inversions]
    rw [below_append, below_cons_of_ge (Nat.le_of_lt hx), ← below_append, ih ht]
    omega

theorem triples_insert_max (a b : List Nat) (m : Nat)
    (ha : ∀ x ∈ a, x < m) (hb : ∀ x ∈ b, x < m) :
    triples321 (a ++ m :: b) = triples321 (a ++ b) + inversions b := by
  induction a with
  | nil => simp [triples321, below_all m b hb, Nat.add_comm]
  | cons x xs ih =>
    have hx : x < m := ha x (by simp)
    have ht : ∀ y ∈ xs, y < m := by
      intro y hy; exact ha y (by simp [hy])
    simp only [List.cons_append, triples321]
    rw [below_append, below_cons_of_ge (Nat.le_of_lt hx), ← below_append, ih ht]
    omega

-- The shorter suffix wholly to the right of the inserted maximum is unchanged.
theorem suffix_unchanged (a b : List Nat) (m l : Nat) (h : l ≤ b.length) :
    (a ++ m :: b).drop ((a ++ m :: b).length - l) =
      (a ++ b).drop ((a ++ b).length - l) := by
  simp only [List.length_append, List.length_cons]
  have h1 : a.length + (b.length + 1) - l = a.length + (1 + (b.length - l)) := by omega
  have h2 : a.length + b.length - l = a.length + (b.length - l) := by omega
  rw [h1,h2]
  simp [List.drop_append, Nat.add_comm]

-- Every longer suffix is an old suffix with the maximum inserted.
theorem suffix_inversions_longer (a b : List Nat) (m l : Nat)
    (ha : ∀ x ∈ a, x < m) (hb : ∀ x ∈ b, x < m) (h : b.length < l) :
    inversions ((a ++ m :: b).drop ((a ++ m :: b).length - l)) =
      inversions ((a ++ b).drop ((a ++ b).length - (l-1))) + b.length := by
  simp only [List.length_append, List.length_cons]
  let d := a.length + (b.length + 1) - l
  have hd : d ≤ a.length := by dsimp [d]; omega
  have he : a.length + b.length - (l-1) = d := by dsimp [d]; omega
  rw [he, List.drop_append_of_le_length hd, List.drop_append_of_le_length hd]
  apply inversion_insert_max
  · intro x hx; exact ha x (List.mem_of_mem_drop hx)
  · exact hb

-- Direct sums of permutations have no crossing decreasing triples.
theorem direct_sum_triples (a b : List Nat)
    (h : ∀ x ∈ a, ∀ y ∈ b, x ≤ y) :
    triples321 (a ++ b) = triples321 a + triples321 b := by
  induction a with
  | nil => simp [triples321]
  | cons x xs ih =>
    have hb : below x b = [] := by
      apply List.filter_eq_nil_iff.mpr
      intro y hy
      simp [Nat.not_lt.mpr (h x (by simp) y hy)]
    have ht : ∀ z ∈ xs, ∀ y ∈ b, z ≤ y := by
      intro z hz y hy; exact h z (by simp [hz]) y hy
    simp only [List.cons_append, triples321]
    rw [below_append, hb, List.append_nil, ih ht]
    omega

-- Shift a sequence by a constant: preserves every strict comparison.
theorem below_shift (m t : Nat) (xs : List Nat) :
    below (m+t) (xs.map (·+t)) = (below m xs).map (·+t) := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    by_cases h : x < m
    · have h' : x+t < m+t := by omega
      simp only [List.map_cons, below_cons_of_lt h, below_cons_of_lt h', ih]
    · have h' : m+t ≤ x+t := by omega
      simp only [List.map_cons, below_cons_of_ge (Nat.le_of_not_gt h), below_cons_of_ge h', ih]

theorem inversions_shift (xs : List Nat) (t : Nat) :
    inversions (xs.map (·+t)) = inversions xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, inversions, below_shift, List.length_map, ih]

theorem triples_shift (xs : List Nat) (t : Nat) :
    triples321 (xs.map (·+t)) = triples321 xs := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [List.map_cons, triples321, below_shift, inversions_shift, ih]

theorem witness_extension (n r : Nat) (xs : List Nat)
    (hp : xs.Perm (List.range n)) (ht : triples321 xs = r) :
    ∃ ys : List Nat, ys.Perm (List.range (n+4)) ∧ triples321 ys = r+4 := by
  let ds := [3,2,1,0]
  let ys := xs ++ ds.map (·+n)
  refine ⟨ys, ?_, ?_⟩
  · have hd : ds.Perm (List.range 4) := by decide
    have he := hp.append (hd.map (·+n))
    have heq : List.range n ++ (List.range 4).map (·+n) = List.range (n+4) := by
      rw [List.range_eq_range' (n:=n), List.range_eq_range' (n:=n+4)]
      have hmap : (List.range 4).map (·+n) = List.range' n 4 := by
        rw [List.range'_eq_map_range]
        simp [Nat.add_comm]
      rw [hmap]
      simpa using (List.range'_append (s:=0) (m:=n) (n:=4) (step:=1))
    simpa [ys,heq] using he
  · have hc : ∀ x ∈ xs, ∀ y ∈ ds.map (·+n), x ≤ y := by
      intro x hx y hy
      have hx' : x < n := List.mem_range.mp (hp.mem_iff.mp hx)
      obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hy
      omega
    dsimp [ys]
    rw [direct_sum_triples _ _ hc, triples_shift, ht]
    rfl

-- Full literal existence of the small-side witness, not merely an integer inequality.
theorem witness_all_r (r : Nat) (hr : 7 ≤ r) :
    ∃ xs : List Nat, xs.Perm (List.range (r-1)) ∧ triples321 xs = r := by
  induction r using Nat.strongRecOn with
  | ind r ih =>
    by_cases h11 : r < 11
    · have cases : r=7 ∨ r=8 ∨ r=9 ∨ r=10 := by omega
      rcases cases with h|h|h|h
      · subst r; exact ⟨[3,4,2,1,0,5], by decide, by decide⟩
      · subst r; exact ⟨[2,4,5,3,1,0,6], by decide, by decide⟩
      · subst r; exact ⟨[3,5,4,1,2,0,6,7], by decide, by decide⟩
      · subst r; exact ⟨[4,3,2,1,0,5,6,7,8], by decide, by decide⟩
    · have hsmall : r-4 < r := by omega
      have h7 : 7 ≤ r-4 := by omega
      obtain ⟨xs,hp,ht⟩ := ih (r-4) hsmall h7
      obtain ⟨ys,hy,hy'⟩ := witness_extension (r-4-1) (r-4) xs hp ht
      have hlen : r-4-1+4 = r-1 := by omega
      have hr' : r-4+4 = r := by omega
      rw [hlen] at hy
      rw [hr'] at hy'
      exact ⟨ys,hy,hy'⟩


-- Signed sum of all length-k bit vectors. Its cancellation is the rank-one
-- single-interval boundary cancellation used in the Laurent bound.
def signs : Nat → List Int
  | 0 => [1]
  | n+1 => signs n ++ (signs n).map Neg.neg

theorem sum_neg (xs : List Int) : (xs.map Neg.neg).sum = -xs.sum := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [ih]; omega

theorem signed_boundary_zero (n : Nat) : (signs (n+1)).sum = 0 := by
  simp [signs, List.sum_append, sum_neg]
  omega

-- Exact arithmetic on counts independently generated by the C++ recurrence.
-- These theorems check the arithmetic, not the C++ enumerator itself.
def factorial : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*factorial n

def choose (n k : Nat) : Nat :=
  if k ≤ n then factorial n / (factorial k * factorial (n-k)) else 0

def generalizedChoose (a : Int) (k : Nat) : Int :=
  if a ≥ 0 then Int.ofNat (choose a.toNat k)
  else (if k%2=0 then 1 else -1) * Int.ofNat (choose ((-a).toNat + k - 1) k)

def counts7 : List Nat := [0, 0, 0, 0, 0, 4, 32, 320, 2544, 17357, 107194, 616449, 3357324, 17513013, 88211386, 431654797, 2061823804, 9649284793, 44378608890, 201071580333, 899293238364, 3976973488739, 17414618917290, 75596105867595, 325646307292636, 1393246785700607]
def counts8 : List Nat := [0, 0, 0, 0, 0, 0, 24, 260, 2389, 18096, 120197, 730182, 4158993, 22555348, 117666162, 594734142, 2928042741, 14099059425, 66613246311, 309610759498, 1418664576445, 6419748595126, 28732550148622, 127348286412346, 559551599501744, 2439581886004399]

def transformed25 : Int :=
  ((List.range 26).map (fun n =>
    Int.ofNat counts8[n]! * generalizedChoose (7 - 2*Int.ofNat n) (25-n))).sum

def normNumer (r n : Nat) (a : Nat) : Nat :=
  a * factorial (n+2*r+1) * factorial (n-r)

def normDenom (r n : Nat) : Nat := factorial (2*n-r)

def normalizedList (r : Nat) (xs : List Nat) : List Int :=
  ((List.range (2*r+2)).map (fun j =>
    Int.ofNat (normNumer r (r+j) xs[r+j]! / normDenom r (r+j))))

def difference (xs : List Int) : List Int := List.zipWith (fun a b => b-a) xs xs.tail

def diffIter : Nat → List Int → List Int
  | 0, xs => xs
  | n+1, xs => diffIter n (difference xs)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem degree_certificate : transformed25 = -2 := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem exact_integer_normalizations :
    ((List.range 16).all (fun j => normNumer 7 (7+j) counts7[7+j]! % normDenom 7 (7+j) == 0)) = true ∧
    ((List.range 18).all (fun j => normNumer 8 (8+j) counts8[8+j]! % normDenom 8 (8+j) == 0)) = true := by decide

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
theorem factorial_finite_differences :
    diffIter 15 (normalizedList 7 counts7) = [-845552707743744000] ∧
    diffIter 17 (normalizedList 8 counts8) = [-12371677337878290432000] := by decide

#print axioms triples_insert_max
#print axioms inversion_insert_max
#print axioms suffix_unchanged
#print axioms suffix_inversions_longer
#print axioms direct_sum_triples
#print axioms witness_all_r
#print axioms signed_boundary_zero
#print axioms degree_certificate
#print axioms exact_integer_normalizations
#print axioms factorial_finite_differences
end MaximumInsertion26
