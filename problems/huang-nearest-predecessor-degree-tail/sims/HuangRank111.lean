import Std

namespace HuangRank111

/-- The rank of a fixed item counts earlier values below it in each prefix.
    Indexing of the sampled positions is one-based. -/
def countPrefix (p : Nat → Bool) : Nat → Nat
  | 0 => 0
  | n+1 => countPrefix p n + if p (n+1) then 1 else 0

def rankAt (u : Nat → Nat) (i n : Nat) : Nat :=
  1 + countPrefix (fun j => decide (u j < u i)) n

theorem countPrefix_mono (p : Nat → Bool) {m n : Nat} (h : m ≤ n) :
    countPrefix p m ≤ countPrefix p n := by
  induction n with
  | zero =>
    have hm : m = 0 := by omega
    subst m
    exact Nat.le_refl _
  | succ n ih =>
    by_cases hm : m = n+1
    · subst m; exact Nat.le_refl _
    · have h' : m ≤ n := by omega
      have hh := ih h'
      simp only [countPrefix]
      omega

theorem rank_mono (u : Nat → Nat) (i : Nat) {m n : Nat} (h : m ≤ n) :
    rankAt u i m ≤ rankAt u i n := by
  unfold rankAt
  have hh := countPrefix_mono (fun j => decide (u j < u i)) h
  omega

theorem rank_step (u : Nat → Nat) (i n : Nat) :
    rankAt u i (n+1) ≤ rankAt u i n + 1 := by
  unfold rankAt
  simp only [countPrefix]
  split <;> omega

/-- An item within the top K at deadline d, but outside at n,
    has an exit strictly after its deadline. -/
theorem crossing_exists (r : Nat → Nat) (K d n : Nat)
    (_hm : ∀ a b, a ≤ b → r a ≤ r b)
    (hd : d ≤ n) (hr : r d ≤ K) (hn : K < r n) :
    ∃ j, d < j ∧ j ≤ n ∧ r (j-1) ≤ K ∧ K < r j := by
  induction n with
  | zero =>
    have he : d = 0 := by omega
    subst d
    omega
  | succ n ih =>
    by_cases h : r n ≤ K
    · have hd' : d < n+1 := by
        by_cases he : d = n+1
        · rw [he] at hr; omega
        · omega
      exact ⟨n+1, hd', Nat.le_refl _, by simpa using h, hn⟩
    · have hd' : d ≤ n := by
        by_cases he : d = n+1
        · rw [he] at hr; omega
        · omega
      obtain ⟨j,h1,h2,h3,h4⟩ := ih hd' (by omega)
      exact ⟨j,h1,by omega,h3,h4⟩

/-- Exact, unbounded equivalence behind the eviction/terminal decomposition. -/
theorem rank_deadline_iff_exit_or_terminal (r : Nat → Nat) (K d n : Nat)
    (hm : ∀ a b, a ≤ b → r a ≤ r b) :
    (d ≤ n ∧ r d ≤ K ∧ K ≤ r n) ↔
    ((d ≤ n ∧ r n = K) ∨ ∃ j, d < j ∧ j ≤ n ∧ r (j-1) ≤ K ∧ K < r j) := by
  constructor
  · rintro ⟨hd, hr, hn⟩
    by_cases h : r n = K
    · exact Or.inl ⟨hd,h⟩
    · exact Or.inr (crossing_exists r K d n hm hd hr (by omega))
  · intro h
    rcases h with ⟨hd,he⟩ | ⟨j,h1,h2,h3,h4⟩
    · have h := hm d n hd
      exact ⟨hd, by omega, by omega⟩
    · have h5 := hm d (j-1) (by omega)
      have h6 := hm j n h2
      exact ⟨by omega,by omega,by omega⟩

theorem unique_exit (r : Nat → Nat) (K j l : Nat)
    (hm : ∀ a b, a ≤ b → r a ≤ r b)
    (hj0 : r (j-1) ≤ K) (hj1 : K < r j)
    (hl0 : r (l-1) ≤ K) (hl1 : K < r l) : j = l := by
  by_cases he : j = l
  · exact he
  · rcases Nat.lt_or_gt_of_ne he with h | h
    · have hh := hm j (l-1) (by omega)
      omega
    · have hh := hm l (j-1) (by omega)
      omega

theorem exit_disjoint_terminal (r : Nat → Nat) (K j n : Nat)
    (hm : ∀ a b, a ≤ b → r a ≤ r b)
    (hj : j ≤ n) (he : K < r j) : r n ≠ K := by
  have hh := hm j n hj
  omega

theorem crossing_evicts_rank_K (u : Nat → Nat) (i K j : Nat)
    (hj : 0 < j) (h0 : rankAt u i (j-1) ≤ K) (h1 : K < rankAt u i j) :
    rankAt u i (j-1) = K ∧ rankAt u i j = K+1 := by
  have hh := rank_step u i (j-1)
  have he : j-1+1=j := by omega
  rw [he] at hh
  omega

/-- Counting below thresholds: pointwise inclusion implies count inclusion. -/
theorem countPrefix_subset (p q : Nat → Bool) (n : Nat)
    (h : ∀ j, p j = true → q j = true) : countPrefix p n ≤ countPrefix q n := by
  induction n with
  | zero => exact Nat.le_refl _
  | succ n ih =>
    simp only [countPrefix]
    by_cases hp : p (n+1) = true
    · have hq := h _ hp
      simp [hp,hq]
      omega
    · simp [hp]
      split <;> omega

/-- Strict count inclusion when at least one sampled position belongs only
    to the larger predicate. -/
theorem countPrefix_strict (p q : Nat → Bool) (n i : Nat)
    (h : ∀ j, p j = true → q j = true)
    (hi : 0 < i) (hin : i ≤ n) (hp : p i = false) (hq : q i = true) :
    countPrefix p n < countPrefix q n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : i = n+1
    · subst i
      have hh := countPrefix_subset p q n h
      simp [countPrefix,hp,hq]
      omega
    · have hi' : i ≤ n := by omega
      have hh := ih hi'
      simp only [countPrefix]
      by_cases hp' : p (n+1) = true
      · have hq' := h _ hp'
        simp [hp',hq']
        omega
      · simp [hp']
        split <;> omega

/-- Conditional on K-1 sampled times below the root time t, the global
    rank condition rank >= K exactly means the candidate is later than t. -/
theorem cutoff_rank_iff (u : Nat → Nat) (t i n K : Nat)
    (hi : 0 < i) (hin : i ≤ n) (hne : u i ≠ t)
    (hc : countPrefix (fun j => decide (u j < t)) n + 1 = K) :
    K ≤ rankAt u i n ↔ t < u i := by
  constructor
  · intro hr
    by_cases hn : t < u i
    · exact hn
    have hl : u i < t := by omega
    have hs : ∀ j, decide (u j < u i) = true → decide (u j < t) = true := by
      intro j hj
      simp only [decide_eq_true_eq] at hj ⊢
      omega
    have hh := countPrefix_strict (fun j => decide (u j < u i))
      (fun j => decide (u j < t)) n i hs hi hin (by simp) (by simp [hl])
    unfold rankAt at hr
    omega
  · intro hl
    have hs : ∀ j, decide (u j < t) = true → decide (u j < u i) = true := by
      intro j hj
      simp only [decide_eq_true_eq] at hj ⊢
      omega
    have hh := countPrefix_subset (fun j => decide (u j < t))
      (fun j => decide (u j < u i)) n hs
    unfold rankAt
    omega

/-- Full logical bridge, for any cutoff satisfying the source's prefix condition. -/
theorem incoming_iff_reward (u : Nat → Nat) (t i d n K : Nat)
    (hi : 0 < i) (hin : i ≤ n) (hne : u i ≠ t)
    (hc : countPrefix (fun j => decide (u j < t)) n + 1 = K) :
    (d ≤ n ∧ rankAt u i d ≤ K ∧ t < u i) ↔
    ((d ≤ n ∧ rankAt u i n = K) ∨ ∃ j, d < j ∧ j ≤ n ∧
        rankAt u i (j-1) ≤ K ∧ K < rankAt u i j) := by
  rw [← cutoff_rank_iff u t i n K hi hin hne hc]
  exact rank_deadline_iff_exit_or_terminal (rankAt u i) K d n
    (fun _ _ h => rank_mono u i h)

end HuangRank111
#print axioms HuangRank111.rank_mono
#print axioms HuangRank111.rank_step
#print axioms HuangRank111.rank_deadline_iff_exit_or_terminal
#print axioms HuangRank111.unique_exit
#print axioms HuangRank111.exit_disjoint_terminal
#print axioms HuangRank111.crossing_evicts_rank_K
#print axioms HuangRank111.cutoff_rank_iff
#print axioms HuangRank111.incoming_iff_reward
