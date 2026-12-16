import Std

namespace HighGirthCubic98

def sumN (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_le_one {f : Nat → Nat} {n : Nat}
    (h : ∀ i, i < n → f i ≤ 1) : sumN f n ≤ n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    have hp := ih (fun i hi => h i (by omega))
    have hn := h n (by omega)
    simp [sumN]
    omega

theorem sumN_eq_each {f : Nat → Nat} {n : Nat}
    (h : ∀ i, i < n → f i ≤ 1) (hs : n ≤ sumN f n) :
    ∀ i, i < n → f i = 1 := by
  induction n with
  | zero => omega
  | succ n ih =>
    have hp : ∀ i, i < n → f i ≤ 1 := fun i hi => h i (by omega)
    have hb := sumN_le_one hp
    have hn := h n (by omega)
    simp [sumN] at hs
    intro i hi
    by_cases he : i = n
    · subst i; omega
    · exact ih hp (by omega) i (by omega)

theorem sumN_pairs (f : Nat → Nat) (n : Nat) :
    sumN f (2*n) = sumN (fun i => f (2*i) + f (2*i+1)) n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [show 2*(n+1) = (2*n+1)+1 by omega]
    simp only [sumN]
    omega

theorem sumN_shift (f : Nat → Nat) (n : Nat) :
    sumN f (n+1) = f 0 + sumN (fun i => f (i+1)) n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih =>
    simp only [sumN] at ih ⊢
    omega

theorem odd_cycle_bound {x : Nat → Nat} {k : Nat}
    (adj : ∀ i, i < 2*k → x i + x (i+1) ≤ 1)
    (wrap : x 0 + x (2*k) ≤ 1) : sumN x (2*k+1) ≤ k := by
  by_cases hz : x (2*k) = 0
  · have hb := sumN_le_one (f := fun i => x (2*i) + x (2*i+1))
        (n := k) (fun i hi => adj (2*i) (by omega))
    rw [sumN, hz, Nat.add_zero, sumN_pairs]
    exact hb
  · have h0 : x 0 = 0 := by omega
    rw [sumN_shift, h0, Nat.zero_add, sumN_pairs]
    apply sumN_le_one
    intro i hi
    have h := adj (2*i+1) (by omega)
    simpa [Nat.add_assoc] using h

theorem left_pairs {x : Nat → Nat} {k : Nat}
    (adj : ∀ i, i < 2*k → x i + x (i+1) ≤ 1)
    (end0 : x (2*k) = 0) (opt : k ≤ sumN x (2*k+1)) :
    ∀ i, i < k → x (2*i) + x (2*i+1) = 1 := by
  rw [sumN, end0, Nat.add_zero, sumN_pairs] at opt
  exact sumN_eq_each (fun i hi => adj (2*i) (by omega)) opt

theorem right_pairs {x : Nat → Nat} {k : Nat}
    (adj : ∀ i, i < 2*k → x i + x (i+1) ≤ 1)
    (first0 : x 0 = 0) (opt : k ≤ sumN x (2*k+1)) :
    ∀ i, i < k → x (2*i+1) + x (2*i+2) = 1 := by
  rw [sumN_shift, first0, Nat.zero_add, sumN_pairs] at opt
  have h := sumN_eq_each (f := fun i => x (2*i+1) + x (2*i+2))
    (n := k) (fun i hi => adj (2*i+1) (by omega))
  apply h
  simpa [Nat.add_assoc] using opt

theorem decreasing_chain {f : Nat → Nat} {n : Nat}
    (step : ∀ i, i+1 < n → f (i+1) ≤ f i) {a b : Nat}
    (hab : a ≤ b) (hb : b < n) : f b ≤ f a := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases he : a = b+1
    · subst a; exact Nat.le_refl _
    · exact Nat.le_trans (step b hb) (ih (by omega) (by omega))

theorem increasing_chain {f : Nat → Nat} {n : Nat}
    (step : ∀ i, i+1 < n → f i ≤ f (i+1)) {a b : Nat}
    (hab : a ≤ b) (hb : b < n) : f a ≤ f b := by
  induction b with
  | zero =>
    have ha : a = 0 := by omega
    subst a
    exact Nat.le_refl _
  | succ b ih =>
    by_cases he : a = b+1
    · subst a; exact Nat.le_refl _
    · exact Nat.le_trans (ih (by omega) (by omega)) (step b hb)

theorem left_decreasing {x : Nat → Nat} {k : Nat}
    (adj : ∀ i, i < 2*k → x i + x (i+1) ≤ 1)
    (pairs : ∀ i, i < k → x (2*i) + x (2*i+1) = 1) :
    ∀ i, i+1 < k → x (2*(i+1)) ≤ x (2*i) := by
  intro i hi
  have hp := pairs i (by omega)
  have he := adj (2*i+1) (by omega)
  rw [show 2*(i+1) = 2*i+1+1 by omega]
  omega

theorem right_increasing {x : Nat → Nat} {k : Nat}
    (adj : ∀ i, i < 2*k → x i + x (i+1) ≤ 1)
    (pairs : ∀ i, i < k → x (2*i+1) + x (2*i+2) = 1) :
    ∀ i, i+1 < k → x (2*i+2) ≤ x (2*(i+1)+2) := by
  intro i hi
  have hp := pairs (i+1) hi
  have he := adj (2*i+2) (by omega)
  rw [show 2*(i+1)+1 = 2*i+2+1 by omega] at hp
  omega

-- The three chords from the gap endpoints to opposite selected positions,
-- and between two central even positions, leave only the odd parity optimum.
theorem odd_cap_unique {x : Nat → Nat} {k l a b r : Nat}
    (hla : l < a) (hab : a < b) (hbr : b ≤ r) (hrk : r < k)
    (adj : ∀ i, i < 2*k → x i + x (i+1) ≤ 1)
    (wrap : x 0 + x (2*k) ≤ 1)
    (chordL : x (2*k) + x (2*l+1) ≤ 1)
    (chordR : x 0 + x (2*r+1) ≤ 1)
    (chordMid : x (2*a) + x (2*b) ≤ 1)
    (opt : k ≤ sumN x (2*k+1)) :
    x (2*k) = 0 ∧ ∀ i, i < k → x (2*i) = 0 ∧ x (2*i+1) = 1 := by
  have end0 : x (2*k) = 0 := by
    by_cases hn : x (2*k) = 0
    · exact hn
    exfalso
    have first0 : x 0 = 0 := by omega
    have pairs := right_pairs adj first0 opt
    have hl := pairs l (by omega)
    have hit : x (2*l+2) = 1 := by omega
    have step := right_increasing adj pairs
    have ha := increasing_chain (f := fun j => x (2*j+2)) (n := k)
        step (a := l) (b := a-1) (by omega) (by omega)
    have hb := increasing_chain (f := fun j => x (2*j+2)) (n := k)
        step (a := l) (b := b-1) (by omega) (by omega)
    change x (2*l+2) ≤ x (2*(a-1)+2) at ha
    change x (2*l+2) ≤ x (2*(b-1)+2) at hb
    rw [show 2*(a-1)+2 = 2*a by omega] at ha
    rw [show 2*(b-1)+2 = 2*b by omega] at hb
    omega
  have pairs := left_pairs adj end0 opt
  have step := left_decreasing adj pairs
  have first0 : x 0 = 0 := by
    by_cases hn : x 0 = 0
    · exact hn
    exfalso
    have hp := pairs r hrk
    have hit : x (2*r) = 1 := by omega
    have ha := decreasing_chain (f := fun j => x (2*j)) (n := k)
        step (a := a) (b := r) (by omega) hrk
    have hb := decreasing_chain (f := fun j => x (2*j)) (n := k)
        step (a := b) (b := r) hbr hrk
    change x (2*r) ≤ x (2*a) at ha
    change x (2*r) ≤ x (2*b) at hb
    omega
  refine ⟨end0, ?_⟩
  intro i hi
  have h := decreasing_chain (f := fun j => x (2*j)) (n := k)
      step (a := 0) (b := i) (by omega) hi
  have hp := pairs i hi
  simp at h
  omega

-- Two distinct cycle blocks are charged for each chosen connector.
theorem connector_loss {k u p q : Nat} (hk : k ≥ 1) (hu : u ≤ 1)
    (hp : p ≤ k) (hq : q ≤ k)
    (lp : u = 1 → p < k) (lq : u = 1 → q < k) :
    p+q+u ≤ 2*k ∧ (p+q+u = 2*k → u = 0 ∧ p = k ∧ q = k) := by
  by_cases h : u = 1
  · have h1 := lp h; have h2 := lq h; omega
  · omega

-- Local cycle switch: two alternate paths each of length at least ell-1
-- cannot make a cycle of length at most ell after the two replacement edges.
theorem two_edge_switch_long {ell p q : Nat} (h : 2 ≤ ell)
    (hp : ell-1 ≤ p) (hq : ell-1 ≤ q) : ell < p+q+2 := by omega

#print axioms sumN_le_one
#print axioms sumN_eq_each
#print axioms sumN_pairs
#print axioms sumN_shift
#print axioms odd_cycle_bound
#print axioms left_pairs
#print axioms right_pairs
#print axioms decreasing_chain
#print axioms increasing_chain
#print axioms left_decreasing
#print axioms right_increasing
#print axioms odd_cap_unique
#print axioms connector_loss
#print axioms two_edge_switch_long
end HighGirthCubic98
