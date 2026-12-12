import Std

namespace BeattyTree102

def Window (a : Nat → Nat) (r n : Nat) : Nat :=
  match r with
  | 0 => 0
  | k+1 => Window a k n + a (n-k)

theorem window_telescopes (a : Nat → Nat) (r n : Nat) :
    Window a r (n+1) + a (n+1-r) = Window a r n + a (n+1) := by
  induction r with
  | zero => simp [Window]
  | succ k ih =>
    simp only [Window]
    have he : n + 1 - (k + 1) = n - k := by omega
    rw [he]
    omega

theorem window_increasing_from_equation (a : Nat → Nat) (r n : Nat)
    (ha : ∀ i j, i ≤ j → a i ≤ a j)
    (hs : ∀ i, 0 < i → a (Window a r i) = i)
    (hn : 0 < n) : Window a r n < Window a r (n+1) := by
  by_cases h : Window a r n < Window a r (n+1)
  · exact h
  · have hle : Window a r (n+1) ≤ Window a r n := by omega
    have hmono := ha _ _ hle
    rw [hs (n+1) (by omega), hs n hn] at hmono
    omega

theorem bounded_run (a : Nat → Nat) (r n : Nat)
    (hr : 2 ≤ r) (ha : ∀ i j, i ≤ j → a i ≤ a j)
    (hs : ∀ i, 0 < i → a (Window a r i) = i)
    (hn : 0 < n) : a n < a (n+r) := by
  let k := n+r-1
  have hnr : 0 < k := by dsimp [k]; omega
  have hinc := window_increasing_from_equation a r k ha hs hnr
  have htel := window_telescopes a r k
  have h1 : k+1 = n+r := by dsimp [k]; omega
  have h2 : k+1-r = n := by dsimp [k]; omega
  rw [h1] at hinc
  rw [h2, h1] at htel
  omega

theorem window_saturates (a : Nat → Nat) (ha : a 0 = 0) (n k : Nat) :
    Window a (n+k) n = Window a n n := by
  induction k with
  | zero => simp
  | succ k ih =>
    change Window a (n+k) n + a (n-(n+k)) = Window a n n
    have he : n - (n+k) = 0 := by omega
    rw [ih, he, ha]
    omega

theorem window_ge_slack (s : Nat → Nat) (h3 : s 3 = 5)
    (hinc : ∀ n, 3 ≤ n → s n < s (n+1)) (n : Nat) (hn : 3 ≤ n) :
    n+2 ≤ s n := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases h : n = 2
    · have he : n+1 = 3 := by omega
      rw [he, h3]
      omega
    · have hn' : 3 ≤ n := by omega
      have h := ih hn'
      have hi := hinc n hn'
      omega

theorem endpoint_step_nonempty (r p b q t : Nat)
    (hpb : p ≤ b) (hbq : b < q) (hqt : q < t)
    (hd : q ≤ p+r) :
    b < q ∧ q ≤ min (t-1) (b+r) := by omega

theorem endpoint_step_preserves (r b q t z : Nat)
    (hbq : b < q) (hlo : q ≤ z) (hhi : z ≤ min (t-1) (b+r)) :
    b < z ∧ z-b ≤ r ∧ q ≤ z ∧ z < t := by omega

theorem endpoint_step_branches (r b p q t : Nat)
    (hp : p ≤ b) (hq : q+1 ≤ p+r) (ht : q+2 ≤ t) :
    q+1 ≤ min (t-1) (b+r) := by omega

theorem endpoint_equivalence (a B : Nat → Nat)
    (hb : ∀ t n, 0 < n → (a t = n ↔ B (n-1) < t ∧ t ≤ B n))
    (S : Nat → Nat) :
    (∀ n, 0 < n → a (S n) = n) ↔
    (∀ n, 0 < n → B (n-1) < S n ∧ S n ≤ B n) := by
  constructor
  · intro h n hn
    exact (hb (S n) n hn).mp (h n hn)
  · intro h n hn
    exact (hb (S n) n hn).mpr (h n hn)

theorem branching_never_stops (r : Nat) (D : Nat → Nat) (N : Nat)
    (hr : 2 ≤ r) (hD : ∀ n, 1 ≤ D n ∧ D n ≤ r)
    (hno : ∀ n, N ≤ n → D n < r → D (n+1) < 2) :
    (∀ n, N ≤ n → D n = r) ∨ ∃ M, N ≤ M ∧ ∀ n, M ≤ n → D n = 1 := by
  by_cases h : ∀ n, N ≤ n → D n = r
  · exact Or.inl h
  · have hex : ∃ n, N ≤ n ∧ D n ≠ r := by
      by_cases hh : ∃ n, N ≤ n ∧ D n ≠ r
      · exact hh
      · exfalso
        apply h
        intro n hn
        by_cases he : D n = r
        · exact he
        · exact False.elim (hh ⟨n, hn, he⟩)
    obtain ⟨n, hn, hneq⟩ := hex
    have hd := hD n
    have hnext := hno n hn (by omega)
    refine Or.inr ⟨n+1, by omega, ?_⟩
    intro k hk
    induction k with
    | zero => omega
    | succ k ih =>
      by_cases he : k = n
      · have hb := hD (k+1)
        rw [he] at *
        omega
      · have hk' : n+1 ≤ k := by omega
        have heq := ih hk'
        have hne := hno k (by omega) (by omega)
        have hb := hD (k+1)
        omega

#print axioms window_telescopes
#print axioms window_increasing_from_equation
#print axioms bounded_run
#print axioms window_saturates
#print axioms window_ge_slack
#print axioms endpoint_step_nonempty
#print axioms endpoint_step_preserves
#print axioms endpoint_step_branches
#print axioms endpoint_equivalence
#print axioms branching_never_stops

end BeattyTree102
