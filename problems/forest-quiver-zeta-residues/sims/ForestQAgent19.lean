import Std

namespace ForestQuiver

def profile (n a j : Nat) : Nat := min n (a - n*j)

theorem profile_mono {n a b : Nat} (h : a ≤ b) (j : Nat) :
    profile n a j ≤ profile n b j := by
  unfold profile
  have hh := Nat.sub_le_sub_right h (n*j)
  omega

theorem profile_order {n a b : Nat} (hn : 0 < n) :
    (∀ j, profile n a j ≤ profile n b j) ↔ a ≤ b := by
  constructor
  · intro h
    by_cases hab : a ≤ b
    · exact hab
    · have hb : n * (b / n) + b % n = b := Nat.div_add_mod b n
      have hr : b % n < n := Nat.mod_lt _ hn
      have h' := h (b / n)
      unfold profile at h'
      have he : b - n * (b / n) = b % n := by omega
      rw [he, Nat.min_eq_right (Nat.le_of_lt hr)] at h'
      have ha : b % n < a - n * (b / n) := by omega
      omega
  · intro h j
    exact profile_mono h j

theorem profile_shift (n a j : Nat) :
    profile n a (j+1) = profile n (a-n) j := by
  unfold profile
  rw [Nat.mul_add, Nat.mul_one, Nat.sub_sub]
  rw [Nat.add_comm (n*j) n]

theorem edge_iff {n a b : Nat} (hn : 0 < n) (ha : n ≤ a) :
    (∀ j, profile n b j ≤ profile n a (j+1)) ↔ b+n ≤ a := by
  simp only [profile_shift, profile_order hn]
  omega

-- The energy-zero property is exactly that a non-full level forces
-- the next level to be zero. The following recurrence then determines the profile.
theorem profile_recur (n a j : Nat) :
    profile n a (j+1) = profile n (a - n) j := profile_shift n a j

theorem profile_head (n a : Nat) : profile n a 0 = min n a := by
  simp [profile]

theorem profile_full_head {n a : Nat} : profile n a 0 = n ↔ n ≤ a := by
  rw [profile_head]
  omega

-- Forest charging: weights of the children bound the corresponding edges.
-- An arbitrary root can be omitted from this list, exposing its own weight.
theorem charge_list (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.2 ≤ p.1) :
    (xs.map Prod.snd).sum ≤ (xs.map Prod.fst).sum := by
  induction xs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hps : ∀ p ∈ ps, p.2 ≤ p.1 := by
      intro q hq
      exact h q (by simp [hq])
    have hh := ih hps
    simp only [List.map_cons, List.sum_cons]
    omega

theorem root_excess (r : Nat) (xs : List (Nat × Nat))
    (h : ∀ p ∈ xs, p.2 ≤ p.1) :
    r ≤ r + (xs.map Prod.fst).sum - (xs.map Prod.snd).sum := by
  have := charge_list xs h
  omega

#print axioms profile_order
#print axioms profile_shift
#print axioms edge_iff
#print axioms root_excess

end ForestQuiver

namespace ForestQuiver

-- A finite reverse schedule is recorded as a list, padded by zeros.
def level (xs : List Nat) (j : Nat) : Nat := xs[j]?.getD 0

def compact (n : Nat) (xs : List Nat) : Prop :=
  (∀ a ∈ xs, a ≤ n) ∧ (∀ j, level xs j < n → level xs (j+1) = 0)

@[simp] theorem level_nil (j : Nat) : level [] j = 0 := by simp [level]
@[simp] theorem level_cons_zero (x : Nat) (xs : List Nat) : level (x::xs) 0 = x := by simp [level]
@[simp] theorem level_cons_succ (x : Nat) (xs : List Nat) (j : Nat) :
    level (x::xs) (j+1) = level xs j := by simp [level]

theorem compact_tail {n x : Nat} {xs : List Nat} (h : compact n (x::xs)) : compact n xs := by
  constructor
  · intro a ha
    exact h.1 a (by simp [ha])
  · intro j hj
    simpa using h.2 (j+1) (by simpa using hj)

theorem compact_zero {n : Nat} {xs : List Nat} (hn : 0 < n)
    (h : compact n xs) (hz : level xs 0 = 0) : xs.sum = 0 := by
  induction xs with
  | nil => simp
  | cons x ys ih =>
    have hx : x = 0 := by simpa using hz
    have ht := compact_tail h
    have ht0 : level ys 0 = 0 := by
      simpa using h.2 0 (by simpa [hx] using hn)
    simp [hx, ih ht ht0]

-- The exact zero-energy bijection, not just the forward construction.
theorem compact_is_profile {n : Nat} {xs : List Nat} (hn : 0 < n)
    (h : compact n xs) : ∀ j, level xs j = profile n xs.sum j := by
  induction xs with
  | nil => intro j; simp [profile]
  | cons x ys ih =>
    have hx := h.1 x (by simp)
    have ht := compact_tail h
    have hp := ih ht
    by_cases hfull : x = n
    · intro j
      cases j with
      | zero =>
        simp [profile, hfull]
      | succ j =>
        rw [level_cons_succ, hp j, profile_shift]
        congr 1
        simp [hfull]
    · have hlt : x < n := by omega
      have hz : level ys 0 = 0 := by simpa using h.2 0 (by simpa using hlt)
      have hs := compact_zero hn ht hz
      intro j
      cases j with
      | zero => simp [profile, hs, Nat.min_eq_right hx]
      | succ j =>
        rw [level_cons_succ, hp j, profile_shift]
        simp [hs, Nat.sub_eq_zero_of_le hx]

-- Zero-energy per level is exactly the compact condition for bounded values.
theorem zero_product_iff {n a b : Nat} (ha : a ≤ n) :
    b * (n-a) = 0 ↔ (a < n → b = 0) := by
  rw [Nat.mul_eq_zero]
  omega

-- Each edge cost is bounded by the source/target charging term, locally.
theorem edge_cost_le_source {n x y xprev : Nat} (h : y ≤ xprev) :
    (n-x)*y ≤ (n-x)*xprev := Nat.mul_le_mul_left _ h

theorem edge_cost_le_target {n x y ynext : Nat} (h : ynext ≤ x) :
    (n-x)*y ≤ (n-ynext)*y := Nat.mul_le_mul_right _ (Nat.sub_le_sub_left h _)

#print axioms compact_is_profile
#print axioms zero_product_iff
#print axioms edge_cost_le_source
#print axioms edge_cost_le_target

end ForestQuiver

namespace ForestQuiver

def edgeGap (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun p => p.2-p.1)).sum

def edgeLoss (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun p => if p.1 ≤ p.2 then 1 else 0)).sum

def shiftedGap (xs : List (Nat × Nat)) : Nat :=
  (xs.map (fun p => p.2+1-p.1)).sum

theorem shift_pair_gap (a b : Nat) :
    b+1-a = b-a + (if a ≤ b then 1 else 0) := by
  by_cases h : a ≤ b <;> simp [h] <;> omega

theorem shifted_gap_sum (xs : List (Nat × Nat)) :
    shiftedGap xs = edgeGap xs + edgeLoss xs := by
  induction xs with
  | nil => simp [shiftedGap, edgeGap, edgeLoss]
  | cons p ps ih =>
    simp only [shiftedGap, edgeGap, edgeLoss, List.map_cons, List.sum_cons] at *
    rw [shift_pair_gap, ih]
    omega

theorem vertex_gap_split {a b : Nat} (h : b ≤ a) :
    a-b = (if a=b then 0 else 1) + (a-b-1) := by
  by_cases hh : a=b <;> simp [hh] <;> omega

theorem strict_to_shifted (a b cx cy : Nat) (hc : cy = cx+1) :
    b+1 ≤ a ↔ b+cy ≤ a+cx := by omega

theorem height_shift (cx cy dx dy : Nat) (hc : cy=cx+1) (hd : dy+1 ≤ dx) :
    (cx+1+dx) - (cy+1+dy) = dx-dy-1 := by omega

theorem weighted_exponent (M D A N Ap flagDegree : Nat)
    (hA : A = Ap+N) (hD : D+flagDegree+N=M) :
    D+A+flagDegree=M+Ap := by omega

-- A balanced partition of n parts has r copies of d+1, then d.
def balancedPart (d r i : Nat) : Nat := d + if i<r then 1 else 0

-- A unique unit-defect partition at mass n*k has one k+1, one k-1.
def defectPart (n k i : Nat) : Nat :=
  if i=0 then k+1 else if i+1=n then k-1 else k

theorem active_to_inactive {n k d r : Nat} (hn : 2 ≤ n)
    (hk : 2 ≤ k) (hr : r<n) :
    (∀ i, i<n → balancedPart d r i + 1 ≤ defectPart n k i) ↔ d+2 ≤ k := by
  constructor
  · intro h
    have hl := h (n-1) (by omega)
    have hp : ¬ n-1<r := by omega
    have hne : ¬ n-1=0 := by omega
    have he : n-1+1=n := by omega
    simp [balancedPart, defectPart, hp, hne, he] at hl
    omega
  · intro h i hi
    by_cases hi0 : i=0
    · subst i
      simp [balancedPart, defectPart]
      split <;> omega
    · by_cases hil : i+1=n
      · have hir : ¬ i<r := by omega
        simp [balancedPart, defectPart, hi0, hil, hir]
        omega
      · simp [balancedPart, defectPart, hi0, hil]
        split <;> omega

theorem inactive_to_active {n k d r : Nat} (hn : 2 ≤ n)
    (hk : 2 ≤ k) (hr : r<n) :
    (∀ i, i<n → defectPart n k i+1 ≤ balancedPart d r i) ↔
      k+2 ≤ d+(if 0<r then 1 else 0) := by
  constructor
  · intro h
    simpa [defectPart, balancedPart] using h 0 (by omega)
  · intro h i hi
    by_cases hi0 : i=0
    · subst i
      simpa [defectPart, balancedPart] using h
    · have hd : k+1 ≤ d := by
        by_cases hz : 0<r <;> simp [hz] at h <;> omega
      by_cases hil : i+1=n <;> simp [defectPart, balancedPart, hi0, hil] <;> split <;> omega

theorem active_to_active {n k l : Nat} (hn : 2 ≤ n) (hk : 2 ≤ k) (hl : 2 ≤ l) :
    (∀ i, i<n → defectPart n l i+1 ≤ defectPart n k i) ↔ l+1 ≤ k := by
  constructor
  · intro h
    have hh := h 0 (by omega)
    simp [defectPart] at hh
    omega
  · intro h i hi
    unfold defectPart
    split <;> try omega
    split <;> omega

#print axioms shifted_gap_sum
#print axioms vertex_gap_split
#print axioms strict_to_shifted
#print axioms height_shift
#print axioms weighted_exponent
#print axioms active_to_inactive
#print axioms inactive_to_active
#print axioms active_to_active

end ForestQuiver
