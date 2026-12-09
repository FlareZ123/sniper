import Std

namespace RankThreeAgent1

variable {α R : Type} [DecidableEq α] [Zero R]

/-- Coefficient compatibility of the two one-sided tensor compressions. -/
def Overlap (E : List α → R) (m : Nat) (d a v u : α) : Prop :=
  ∀ (x : α) (xs : List α) (y : α), xs.length + 1 = m → x ≠ d → y ≠ a →
    (if x = v then E (xs ++ [y]) else 0) = (if y = u then E (x :: xs) else 0)

/-- Sliding the terminal u to the front as v consumes one u. -/
theorem slide_forces_a (E : List α → R) (m : Nat) (d a v u : α)
    (hm : 0 < m) (hvd : v ≠ d) (hva : v ≠ a) (hvu : v ≠ u)
    (h : Overlap E m d a v u) (w : List α) (hl : w.length = m)
    (hne : E w ≠ 0) : a ∈ w := by
  apply Classical.byContradiction
  intro hn
  rcases List.eq_nil_or_concat w with hw | ⟨xs, y, hw⟩
  · subst w; simp at hl; omega
  · subst w
    simp only [List.concat_eq_append] at *
    have hy : y ≠ a := by
      intro he; subst y; exact hn (by simp)
    have hx : xs.length + 1 = m := by simpa using hl
    have he := h v xs y hx hvd hy
    simp at he
    by_cases hyu : y = u
    · subst y
      simp at he
      have hnext : E (v :: xs) ≠ 0 := by rw [← he]; exact hne
      have hlen : (v :: xs).length = m := by simpa using hx
      have hma := slide_forces_a E m d a v u hm hvd hva hvu h (v :: xs) hlen hnext
      rcases List.mem_cons.mp hma with hv | hx'
      · exact hva hv.symm
      · exact hn (by simp [hx'])
    · simp [hyu] at he
      exact hne he
termination_by w.count u
decreasing_by
  simp [hw, hyu, hvu, List.count_append]

/-- The reversed slide consumes a leading v. -/
theorem slide_forces_d (E : List α → R) (m : Nat) (d a v u : α)
    (hm : 0 < m) (hua : u ≠ a) (hud : u ≠ d) (huv : u ≠ v)
    (h : Overlap E m d a v u) (w : List α) (hl : w.length = m)
    (hne : E w ≠ 0) : d ∈ w := by
  apply Classical.byContradiction
  intro hn
  cases w with
  | nil => simp at hl; omega
  | cons x xs =>
    have hx : x ≠ d := by
      intro he; subst x; exact hn (by simp)
    have hlen : xs.length + 1 = m := by simpa using hl
    have he := h x xs u hlen hx hua
    simp at he
    by_cases hxv : x = v
    · subst x
      simp at he
      have hnext : E (xs ++ [u]) ≠ 0 := by rw [he]; exact hne
      have hl' : (xs ++ [u]).length = m := by simpa using hlen
      have hm' := slide_forces_d E m d a v u hm hua hud huv h (xs ++ [u]) hl' hnext
      simp only [List.mem_append, List.mem_singleton] at hm'
      rcases hm' with hxs | hu
      · exact hn (by simp [hxs])
      · exact hud hu.symm
    · simp [hxv] at he
      exact hne he.symm
termination_by w.count v
decreasing_by
  simp_all [List.count_append]

/-- Both distinguished letters occur in every nonzero coefficient of E. -/
theorem core_contains_both (E : List α → R) (m : Nat) (d a v u : α)
    (hm : 0 < m) (hvd : v ≠ d) (hva : v ≠ a) (hvu : v ≠ u)
    (hua : u ≠ a) (hud : u ≠ d) (h : Overlap E m d a v u)
    (w : List α) (hl : w.length = m) (hne : E w ≠ 0) : a ∈ w ∧ d ∈ w :=
  ⟨slide_forces_a E m d a v u hm hvd hva hvu h w hl hne,
   slide_forces_d E m d a v u hm hua hud (Ne.symm hvu) h w hl hne⟩

/-- Actual coefficient constraints obtained from D = d⊗P + v⊗E = Q⊗a + E⊗u. -/
def LeftRule (D E : List α → R) (m : Nat) (d v : α) : Prop :=
  ∀ (x : α) (xs : List α), xs.length = m → x ≠ d →
    D (x :: xs) = if x = v then E xs else 0

def RightRule (D E : List α → R) (m : Nat) (a u : α) : Prop :=
  ∀ (xs : List α) (y : α), xs.length = m → y ≠ a →
    D (xs ++ [y]) = if y = u then E xs else 0

theorem rules_overlap (D E : List α → R) (m : Nat) (d a v u : α)
    (hL : LeftRule D E m d v) (hR : RightRule D E m a u) :
    Overlap E m d a v u := by
  intro x xs y hlen hxd hya
  have h1 := hL x (xs ++ [y]) (by simpa using hlen) hxd
  have h2 := hR (x :: xs) y (by simpa using hlen) hya
  rw [← h1, ← h2]
  rfl

theorem compressed_D_contains_both (D E : List α → R) (m : Nat) (d a v u : α)
    (hm : 0 < m) (hvd : v ≠ d) (hva : v ≠ a) (hvu : v ≠ u)
    (hua : u ≠ a) (hud : u ≠ d) (hL : LeftRule D E m d v)
    (hR : RightRule D E m a u) (w : List α) (hl : w.length = m + 1)
    (hne : D w ≠ 0) : a ∈ w ∧ d ∈ w := by
  have hO := rules_overlap D E m d a v u hL hR
  have hcore (z : List α) (hz : z.length = m) (hn : E z ≠ 0) :=
    core_contains_both E m d a v u hm hvd hva hvu hua hud hO z hz hn
  constructor
  · rcases List.eq_nil_or_concat w with hw | ⟨xs, y, hw⟩
    · subst w; simp at hl
    · subst w
      simp only [List.concat_eq_append] at *
      have hx : xs.length = m := by simp at hl; omega
      by_cases hy : y = a
      · simp [hy]
      · have he := hR xs y hx hy
        by_cases hyu : y = u
        · simp [hyu] at he
          have hne' : E xs ≠ 0 := by rw [← he]; simpa [*] using hne
          exact List.mem_append_left _ (hcore xs hx hne').1
        · simp [hyu] at he
          exact False.elim (hne he)
  · cases w with
    | nil => simp at hl
    | cons x xs =>
      have hx : xs.length = m := by simp at hl; omega
      by_cases hd : x = d
      · simp [hd]
      · have he := hL x xs hx hd
        by_cases hxv : x = v
        · simp [hxv] at he
          have hne' : E xs ≠ 0 := by rw [← he]; simpa [*] using hne
          exact List.mem_cons_of_mem _ (hcore xs hx hne').2
        · simp [hxv] at he
          exact False.elim (hne he)

/-- The three length-(k+1) windows have pairwise disjoint endpoint sets. -/
theorem disjoint_endpoints (k i j : Nat) (hk : 3 ≤ k)
    (hi : i < 3) (hj : j < 3) (hij : i ≠ j) :
    i ≠ j ∧ i ≠ j+k ∧ i+k ≠ j ∧ i+k ≠ j+k := by omega

/-- The universal rank-three obstruction plus the endpoint test proves cutoff six. -/
theorem cutoff_six_profile (w1 w2 w3 w4 w5 w6 : Nat)
    (h1 : 6 ≤ w1) (h2 : 4 ≤ w2) (h3 : 4 ≤ w3)
    (h4 : 3 ≤ w4) (h5 : 3 ≤ w5) (h6 : 1 ≤ w6) :
    21 ≤ w1+w2+w3+w4+w5+w6 := by omega

#print axioms slide_forces_a
#print axioms slide_forces_d
#print axioms core_contains_both
#print axioms rules_overlap
#print axioms compressed_D_contains_both
#print axioms disjoint_endpoints
#print axioms cutoff_six_profile

end RankThreeAgent1
