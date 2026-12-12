import Std

namespace GaugeHull95

def Recurrent (sz ct : Nat → Nat) (k : Nat) : Prop :=
  ∀ N : Nat, ∃ j : Nat, N ≤ j ∧ sz j ≤ k * ct j

def Vanishes (sz ct : Nat → Nat) : Prop :=
  ∀ k : Nat, 0 < k → ∃ N : Nat, ∀ j : Nat, N ≤ j → k * ct j < sz j

theorem no_recurrent_of_vanishes (sz ct : Nat → Nat) (k : Nat) (hk : 0 < k)
    (hv : Vanishes sz ct) : ¬ Recurrent sz ct k := by
  intro hr
  obtain ⟨N, hN⟩ := hv k hk
  obtain ⟨j, hj, hj'⟩ := hr N
  exact Nat.not_lt_of_ge hj' (hN j hj)

theorem recurrent_finite_pigeonhole (sz : Nat → Nat) (ct : Nat → Nat → Nat)
    (k : Nat) (rs : List Nat)
    (h : ∀ N : Nat, ∃ j : Nat, N ≤ j ∧ ∃ r ∈ rs, sz j ≤ k * ct r j) :
    ∃ r ∈ rs, Recurrent sz (ct r) k := by
  induction rs with
  | nil =>
    obtain ⟨j, _, r, hr, _⟩ := h 0
    simp at hr
  | cons r rs ih =>
    by_cases hr : Recurrent sz (ct r) k
    · exact ⟨r, by simp, hr⟩
    · have hnot : ∃ N : Nat, ∀ j : Nat, N ≤ j → ¬ sz j ≤ k * ct r j := by
        apply Classical.byContradiction
        intro hn
        apply hr
        intro N
        apply Classical.byContradiction
        intro hj
        apply hn
        exact ⟨N, by
          intro j hle hsz
          exact hj ⟨j, hle, hsz⟩⟩
      obtain ⟨N, hN⟩ := hnot
      have ht : ∀ M : Nat, ∃ j : Nat, M ≤ j ∧ ∃ s ∈ rs, sz j ≤ k * ct s j := by
        intro M
        obtain ⟨j, hj, s, hs, hsz⟩ := h (max M N)
        have hsj : s ≠ r := by
          intro heq
          subst s
          exact hN j (Nat.le_trans (Nat.le_max_right M N) hj) hsz
        have hs' : s ∈ rs := by simpa [List.mem_cons, hsj] using hs
        exact ⟨j, Nat.le_trans (Nat.le_max_left M N) hj, s, hs', hsz⟩
      obtain ⟨s, hs, hs'⟩ := ih ht
      exact ⟨s, by simp [hs], hs'⟩

def Good (q : Nat) (R B : Nat → Prop) (r : Nat) : Prop :=
  ∀ b : Nat, B b → R ((b + r) % q)

def Complementary (q : Nat) (B : Nat → Prop) (r : Nat) : Prop :=
  ∃ b : Nat, B b ∧ (b + r) % q = 0

def Rootable (q : Nat) (R B : Nat → Prop) : Prop :=
  ∃ b : Nat, B b ∧ ∃ r : Nat, (b + r) % q = 0 ∧ Good q R B r

def Hull (q : Nat → Nat) (R : Nat → Nat → Prop) (freq : Nat → Nat → Prop) (b : Nat) : Prop :=
  ∀ t r : Nat, freq t r → R t ((b + r) % q t)

theorem hull_contains (q : Nat → Nat) (R : Nat → Nat → Prop)
    (freq : Nat → Nat → Prop) (B : Nat → Prop)
    (h : ∀ t r : Nat, freq t r → Good (q t) (R t) B r) :
    ∀ b : Nat, B b → Hull q R freq b := by
  intro b hb t r hr
  exact h t r hr b hb

theorem hull_roots_every_type (q : Nat → Nat) (R : Nat → Nat → Prop)
    (freq : Nat → Nat → Prop) (B : Nat → Prop)
    (h : ∀ t r : Nat, freq t r → Good (q t) (R t) B r)
    (hc : ∀ t : Nat, ∃ r : Nat, freq t r ∧ Complementary (q t) B r) :
    ∀ t : Nat, Rootable (q t) (R t) (Hull q R freq) := by
  intro t
  obtain ⟨r, hfr, b, hb, hzero⟩ := hc t
  exact ⟨b, hull_contains q R freq B h b hb, r, hzero, fun x hx => hx t r hfr⟩

theorem hull_preserves_unbounded (q : Nat → Nat) (R : Nat → Nat → Prop)
    (freq : Nat → Nat → Prop) (B : Nat → Prop)
    (h : ∀ t r : Nat, freq t r → Good (q t) (R t) B r)
    (hu : ∀ N : Nat, ∃ b : Nat, N ≤ b ∧ B b) :
    ∀ N : Nat, ∃ b : Nat, N ≤ b ∧ Hull q R freq b := by
  intro N
  obtain ⟨b, hN, hb⟩ := hu N
  exact ⟨b, hN, hull_contains q R freq B h b hb⟩

-- Goodness follows from a vanishing bound on every bad residue's count.
theorem recurrent_good (q : Nat) (R B : Nat → Prop) (sz : Nat → Nat)
    (ct : Nat → Nat → Nat) (r k : Nat) (hk : 0 < k)
    (hbad : ¬ Good q R B r → Vanishes sz (ct r))
    (hr : Recurrent sz (ct r) k) : Good q R B r := by
  apply Classical.byContradiction
  intro h
  exact no_recurrent_of_vanishes sz (ct r) k hk (hbad h) hr

-- All representations of a free zero-residue position use a complementary
-- residue. Reduction of c modulo q does not change this assertion.
theorem free_sum_uses_complement (q b c x n : Nat) (B C : Nat → Prop)
    (hb : B b) (hc : C c) (hadd : b + c = x) (hzero : x % q = 0) (hn : x < n) :
    b < n ∧ c < n ∧ C c ∧ Complementary q B (c % q) := by
  refine ⟨by omega, by omega, hc, b, hb, ?_⟩
  rw [Nat.add_mod_mod, hadd]
  exact hzero

-- Pigeonhole in a finite residue list: if every count is small, their
-- total is small. This is the quantitative complement-size bridge.
def total (ct : Nat → Nat) : List Nat → Nat
  | [] => 0
  | r :: rs => ct r + total ct rs

theorem total_le_length_mul (ct : Nat → Nat) (rs : List Nat) (k : Nat)
    (h : ∀ r ∈ rs, ct r ≤ k) : total ct rs ≤ rs.length * k := by
  induction rs with
  | nil => simp [total]
  | cons r rs ih =>
    have hr := h r (by simp)
    have ht := ih (fun s hs => h s (by simp [hs]))
    simp [total, Nat.succ_mul]
    omega

theorem large_total_has_large_cell (ct : Nat → Nat) (rs : List Nat) (k : Nat)
    (h : rs.length * k < total ct rs) : ∃ r ∈ rs, k < ct r := by
  apply Classical.byContradiction
  intro hh
  have hb : ∀ r ∈ rs, ct r ≤ k := by
    intro r hr
    apply Classical.byContradiction
    intro hkr
    exact hh ⟨r, hr, by omega⟩
  exact Nat.not_lt_of_ge (total_le_length_mul ct rs k hb) h

-- If a ratio is bounded by eps against all later gauges, the monotone
-- numerator can be compared against an arbitrary rational lower bound
-- approaching the tail infimum. This is the algebra used for nonmonotone
-- gauge reduction; the real infimum existence is handled in the manuscript.
theorem tail_count_le (A : Nat → Nat) (f : Nat → Rat) (n : Nat) (eps : Rat)
    (hA : ∀ i j : Nat, i ≤ j → A i ≤ A j)
    (hf : ∀ m : Nat, n ≤ m → (A m : Rat) ≤ eps * f m) :
    ∀ m : Nat, n ≤ m → (A n : Rat) ≤ eps * f m := by
  intro m hm
  have h := hA n m hm
  have h' : (A n : Rat) ≤ (A m : Rat) := by exact_mod_cast h
  exact Rat.le_trans h' (hf m hm)

-- Uniform quantitative lower count from cyclic hardness with one sparse
-- factor, with explicit budget and threshold hypotheses.  Here freeError
-- and wrap are actual discrepancy counts already established by compression.
theorem sparse_other_not_small (U V delta eta freeError wrap : Nat)
    (hU : U ≤ delta)
    (hhard : U ≤ delta → V ≤ delta → eta < freeError + wrap)
    (herr : freeError + wrap ≤ eta) : delta < V := by
  apply Classical.byContradiction
  intro h
  exact Nat.not_lt_of_ge herr (hhard hU (by omega))

#print axioms no_recurrent_of_vanishes
#print axioms recurrent_finite_pigeonhole
#print axioms hull_contains
#print axioms hull_roots_every_type
#print axioms hull_preserves_unbounded
#print axioms recurrent_good
#print axioms free_sum_uses_complement
#print axioms total_le_length_mul
#print axioms large_total_has_large_cell
#print axioms tail_count_le
#print axioms sparse_other_not_small

end GaugeHull95
