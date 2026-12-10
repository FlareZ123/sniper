import Std

namespace AdjustedIntervals17

abbrev Event := Nat × Nat

def interval (j d k : Nat) : Nat :=
  if j ≤ k ∧ k < j + d then 1 else 0

def adjusted (j d k : Nat) : Nat := interval (j + d % 2) (d - d % 2) k
def oddStart (j d k : Nat) : Nat :=
  if d % 2 = 1 ∧ k = j then 1 else 0

theorem event_split (j d k : Nat) :
    interval j d k = adjusted j d k + oddStart j d k := by
  unfold interval adjusted oddStart interval
  split <;> split <;> split <;> omega

def cover : List Event → Nat → Nat
  | [], _ => 0
  | (j,d) :: xs, k => interval j d k + cover xs k

def adjustedCover : List Event → Nat → Nat
  | [], _ => 0
  | (j,d) :: xs, k => adjusted j d k + adjustedCover xs k

def oddStarts : List Event → Nat → Nat
  | [], _ => 0
  | (j,d) :: xs, k => oddStart j d k + oddStarts xs k

theorem cover_split (xs : List Event) (k : Nat) :
    cover xs k = adjustedCover xs k + oddStarts xs k := by
  induction xs with
  | nil => rfl
  | cons ev xs ih =>
    obtain ⟨j,d⟩ := ev
    simp only [cover, adjustedCover, oddStarts]
    rw [event_split, ih]
    omega

theorem adjusted_residual (xs : List Event) (q o : Nat → Nat)
    (hc : ∀ k, cover xs k = q k) (ho : ∀ k, oddStarts xs k = o k) :
    ∀ k, adjustedCover xs k = q k - o k := by
  intro k
  have hs := cover_split xs k
  rw [hc k, ho k] at hs
  omega

theorem small_adjusted_empty (j d k : Nat) (hd : d ≤ 1) :
    adjusted j d k = 0 := by
  unfold adjusted interval
  split <;> omega

theorem large_adjusted_positive (d : Nat) (hd : 2 ≤ d) :
    2 ≤ d - d % 2 ∧ (d - d % 2) % 2 = 0 := by omega

theorem interval_self (j d : Nat) (hd : 0 < d) : interval j d j = 1 := by
  simp [interval, hd]

theorem interval_before (j d k : Nat) (hk : k < j) : interval j d k = 0 := by
  simp [interval, Nat.not_le.mpr hk]

theorem cover_before (xs : List Event) (k : Nat)
    (h : ∀ x ∈ xs, k < x.1) : cover xs k = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    obtain ⟨j,d⟩ := x
    have hj := h (j,d) (by simp)
    have ht : ∀ x ∈ xs, k < x.1 := by
      intro x hx
      exact h x (by simp [hx])
    simp [cover, interval_before _ _ _ hj, ih ht]

theorem head_positive (j d : Nat) (xs : List Event) (hd : 0 < d) :
    0 < cover ((j,d) :: xs) j := by
  simp only [cover, interval_self j d hd]
  omega

-- The fixed ordered list of positive lengths and the cover determine all starts
-- once starts are in nondecreasing order. Ties cause no problem.
theorem sorted_cover_unique (xs ys : List Event)
    (hsx : xs.Pairwise (fun a b => a.1 ≤ b.1))
    (hsy : ys.Pairwise (fun a b => a.1 ≤ b.1))
    (hpx : ∀ x ∈ xs, 0 < x.2)
    (hpy : ∀ y ∈ ys, 0 < y.2)
    (hlen : xs.map Prod.snd = ys.map Prod.snd)
    (hc : ∀ k, cover xs k = cover ys k) : xs = ys := by
  induction xs generalizing ys with
  | nil => cases ys <;> simp_all
  | cons x xs ih =>
    obtain ⟨a, d⟩ := x
    cases ys with
    | nil => simp at hlen
    | cons y ys =>
      obtain ⟨b, f⟩ := y
      simp only [List.map_cons, List.cons.injEq] at hlen
      have hd : 0 < d := hpx (a,d) (by simp)
      have hf : 0 < f := hpy (b,f) (by simp)
      have hsx' := List.pairwise_cons.mp hsx
      have hsy' := List.pairwise_cons.mp hsy
      have hab : a = b := by
        by_cases hab : a < b
        · have hz : cover ((b,f)::ys) a = 0 := by
            apply cover_before
            intro y hy
            rcases List.mem_cons.mp hy with hy | hy
            · subst y; exact hab
            · exact Nat.lt_of_lt_of_le hab (hsy'.1 y hy)
          have hp := head_positive a d xs hd
          rw [hc a, hz] at hp
          omega
        · by_cases hba : b < a
          · have hz : cover ((a,d)::xs) b = 0 := by
              apply cover_before
              intro x hx
              rcases List.mem_cons.mp hx with hx | hx
              · subst x; exact hba
              · exact Nat.lt_of_lt_of_le hba (hsx'.1 x hx)
            have hp := head_positive b f ys hf
            rw [← hc b, hz] at hp
            omega
          · omega
      subst b
      have hdf := hlen.1
      subst f
      congr 1
      apply ih ys hsx'.2 hsy'.2
      · intro x hx; exact hpx x (by simp [hx])
      · intro y hy; exact hpy y (by simp [hy])
      · exact hlen.2
      · intro k
        have he := hc k
        simp only [cover] at he
        omega

-- Common nonzero internal interval in a permanently closed prefix: if both
-- residual covers agree there, and both intervals stay in the prefix, they agree everywhere.
theorem prefix_interval_eq (a d b f C : Nat)
    (hd : 0 < d) (hf : 0 < f)
    (ha : a + d ≤ C) (hb : b + f ≤ C)
    (h : ∀ k, k < C → interval a d k = interval b f k) :
    a = b ∧ d = f := by
  have hc : ∀ k, interval a d k = interval b f k := by
    intro k
    by_cases hk : k < C
    · exact h k hk
    · unfold interval
      split <;> split <;> omega
  have hstart : a = b := by
    have h1 := hc a
    have h2 := hc b
    rw [interval_self a d hd] at h1
    rw [interval_self b f hf] at h2
    unfold interval at h1 h2
    split at h1 <;> split at h2 <;> omega
  subst b
  have h1 := hc (a+d-1)
  have h2 := hc (a+f-1)
  unfold interval at h1 h2
  split at h1 <;> split at h1 <;> split at h2 <;> split at h2 <;> omega

theorem shifted_interval_delta (a b k : Nat) (h : a < b) :
    interval a (b-a) k + (if k = b then 1 else 0) =
    interval (a+1) (b-a) k + (if k = a then 1 else 0) := by
  unfold interval
  split <;> split <;> split <;> split <;> omega

#print axioms event_split
#print axioms cover_split
#print axioms adjusted_residual
#print axioms small_adjusted_empty
#print axioms large_adjusted_positive
#print axioms sorted_cover_unique
#print axioms prefix_interval_eq
#print axioms shifted_interval_delta

end AdjustedIntervals17
