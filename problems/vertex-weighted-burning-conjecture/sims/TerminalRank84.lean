import Std

namespace TerminalRank84

-- A threshold layer starts at t and ends just before u.  Its safe cut
-- is the first cut if singleton, otherwise the second cut.
def safe (t u : Nat) : Nat := min (t+1) (u-1)

theorem safe_range (t u : Nat) (h : t < u) :
    t ≤ safe t u ∧ safe t u < u ∧ safe t u ≤ t+1 := by
  unfold safe
  omega

-- The rank of the first pivot edge is exactly j->j+1 in a minimal-rank
-- failing frontier.  The second edge forces the pivot adjacent to the
-- first cut of the next layer, including the omitted terminal-edge case.
theorem pivot_near_threshold (L : Nat → Nat) (N j p q h t : Nat)
    (hp : p < h) (hq : h ≤ q) (hqN : q ≤ N)
    (mono : ∀ i j, i ≤ j → L i ≤ L j)
    (hRankP : L p = j) (hRankQ : L q = j+1)
    (threshold : ∀ i ≤ N, j+1 ≤ L i ↔ t ≤ i)
    (edgeA : L (h-1)+1 ≤ L q)
    (edgeB : h+1 ≤ N → L (p+1)+1 ≤ L (h+1)) :
    h ≤ t ∧ t ≤ h+1 := by
  have ha : ¬ t ≤ h-1 := by
    intro H
    have H' := (threshold (h-1) (by omega)).mpr H
    omega
  have htq := (threshold q hqN).mp (by omega)
  constructor
  · omega
  · by_cases H : h+1 ≤ N
    · have hLp := mono p (p+1) (by omega)
      have hb := edgeB H
      exact (threshold (h+1) H).mp (by omega)
    · omega

-- Each largest-radius transition between consecutive rank layers supplies
-- one arc contained between the two safe cuts, regardless of pivot choice.
theorem safe_cut_gap (c : Nat → Int) (t u v p q h : Nat) (b : Int)
    (htu : t < u) (huv : u < v)
    (hp1 : t ≤ p) (hp2 : p < u) (hq1 : u ≤ q) (hq2 : q < v)
    (hph : p < h) (hhq : h ≤ q) (hhu : h ≤ u) (huh : u ≤ h+1)
    (mono : ∀ i j, i ≤ j → c i ≤ c j)
    (arcA : b+1 ≤ c q-c (h-1))
    (arcB : b+1 ≤ c (h+1)-c (p+1)) :
    b+1 ≤ c (safe u v)-c (safe t u) := by
  have hs := safe_range t u htu
  have hs' := safe_range u v huv
  by_cases H : h < u
  · have H1 := mono (safe t u) (p+1) (by omega)
    have H2 := mono (h+1) (safe u v) (by omega)
    omega
  · by_cases V : u+1 < v
    · have eq : safe u v = u+1 := by unfold safe; omega
      have H1 := mono (safe t u) (p+1) (by omega)
      have H2 := mono (h+1) (safe u v) (by omega)
      omega
    · have H1 := mono (safe t u) (h-1) (by omega)
      have H2 := mono q (safe u v) (by omega)
      omega

-- The preceding proof also yields the exact selected interval; if the
-- second edge would hit the terminal end, it is never selected.
theorem safe_cut_gap_guarded (c : Nat → Int) (t u v p q h N : Nat) (b : Int)
    (htu : t < u) (huv : u < v) (hvN : v ≤ N+1)
    (hp1 : t ≤ p) (hp2 : p < u) (hq1 : u ≤ q) (hq2 : q < v)
    (hph : p < h) (hhq : h ≤ q) (hhu : h ≤ u) (huh : u ≤ h+1)
    (mono : ∀ i j, i ≤ j → c i ≤ c j)
    (arcA : b+1 ≤ c q-c (h-1))
    (arcB : h+1 ≤ N → b+1 ≤ c (h+1)-c (p+1)) :
    b+1 ≤ c (safe u v)-c (safe t u) := by
  have hs := safe_range t u htu
  have hs' := safe_range u v huv
  by_cases H : h < u
  · have H1 := mono (safe t u) (p+1) (by omega)
    have H2 := mono (h+1) (safe u v) (by omega)
    have H3 := arcB (by omega)
    omega
  · by_cases V : u+1 < v
    · have eq : safe u v = u+1 := by unfold safe; omega
      have H1 := mono (safe t u) (p+1) (by omega)
      have H2 := mono (h+1) (safe u v) (by omega)
      have H3 := arcB (by omega)
      omega
    · have H1 := mono (safe t u) (h-1) (by omega)
      have H2 := mono q (safe u v) (by omega)
      omega

theorem telescoping (c : Nat → Int) (E : Nat → Nat) (k : Nat) (b : Int)
    (gaps : ∀ j < k, b+1 ≤ c (E (j+1))-c (E j)) :
    (k:Int)*(b+1) ≤ c (E k)-c (E 0) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have h1 := ih (fun j hj => gaps j (by omega))
    have h2 := gaps k (by omega)
    rw [Int.natCast_succ, Int.add_mul]
    simp only [Int.one_mul]
    omega

-- The rank dichotomy: k+1 disjoint radius arcs each of weight >=a+1,
-- or a minimal-rank chain of k largest arcs. Either gives the bound.
theorem rank_bound (k a b M : Nat)
    (h : k*(b+1) ≤ M ∨ (k+1)*(a+1) ≤ M) :
    min (k*(b+1)) ((k+1)*(a+1)) ≤ M := by omega

theorem near_uniform_exact (k a b M : Nat)
    (h : min (k*(b+1)) ((k+1)*(a+1)) ≤ M)
    (near : k*(b+1) ≤ (k+1)*(a+1)) : k*(b+1) ≤ M := by omega

#print axioms safe_range
#print axioms pivot_near_threshold
#print axioms safe_cut_gap_guarded
#print axioms telescoping
#print axioms rank_bound
#print axioms near_uniform_exact

end TerminalRank84
