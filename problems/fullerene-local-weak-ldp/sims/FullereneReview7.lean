import Std

namespace FullereneReview7

/-- Tail and cofinal predicates, indexed by natural numbers. -/
def Eventually (p : Nat → Prop) : Prop := ∃ n0, ∀ n, n0 ≤ n → p n
def Cofinal (p : Nat → Prop) : Prop := ∀ n0, ∃ n, n0 ≤ n ∧ p n

/-- `none` is positive infinity; a finite cost is rounded down to Nat. -/
def AtLeast (k : Nat) (c : Option Nat) : Prop := ∀ a, c = some a → k ≤ a
def AtMost (k : Nat) (c : Option Nat) : Prop := ∃ a, c = some a ∧ a ≤ k
def Diverges (c : Nat → Option Nat) : Prop := ∀ k, Eventually (fun n => AtLeast k (c n))
def Bounded (c : Nat → Option Nat) : Prop := ∃ k, Eventually (fun n => AtMost k (c n))
/-- A necessary consequence of extended-real convergence. Not a definition of convergence. -/
def ClopenDichotomy (c : Nat → Option Nat) : Prop := Bounded c ∨ Diverges c

theorem not_bounded_of_cofinal_infinite {c : Nat → Option Nat}
    (h : Cofinal (fun n => c n = none)) : ¬ Bounded c := by
  rintro ⟨k, n0, hn⟩
  obtain ⟨n, hnn, he⟩ := h n0
  obtain ⟨a, ha, _⟩ := hn n hnn
  rw [he] at ha
  cases ha

theorem not_diverges_of_cofinal_bounded {c : Nat → Option Nat} {k : Nat}
    (h : Cofinal (fun n => AtMost k (c n))) : ¬ Diverges c := by
  intro hd
  obtain ⟨n0, hn⟩ := hd (k+1)
  obtain ⟨n, hnn, a, ha, hka⟩ := h n0
  have hbad := hn n hnn a ha
  omega

/-- Main two-clopen-event obstruction. `ratio` is floor(log N / v_N),
    `bad` is the rounded nonhexagonal-ball cost, and `rare` a cap or belt cost.
    `K` permits bounded rounding and asymptotic errors. All statements are
    quantified over arbitrary sequences; the proof uses no monotonicity. -/
theorem two_clopen_forces_slow
    (ratio bad : Nat → Nat) (rare : Nat → Option Nat) (K exponent : Nat)
    (close : Eventually (fun n => ratio n ≤ bad n + K ∧ bad n ≤ ratio n + K))
    (absent : Cofinal (fun n => rare n = none))
    (present : Cofinal (fun n => AtMost (exponent * ratio n + K) (rare n)))
    (badConverges : ClopenDichotomy (fun n => some (bad n)))
    (rareConverges : ClopenDichotomy rare) :
    ∀ k, Eventually (fun n => k ≤ ratio n) := by
  obtain ⟨n1, hclose⟩ := close
  rcases badConverges with ⟨B, n2, hb⟩ | hd
  · have hbound : Cofinal (fun n => AtMost (exponent * (B + K) + K) (rare n)) := by
      intro n0
      obtain ⟨n, hn, a, ha, hka⟩ := present (max n0 (max n1 n2))
      have hn0 : n0 ≤ n := Nat.le_trans (Nat.le_max_left ..) hn
      have hn1 : n1 ≤ n := Nat.le_trans (Nat.le_trans (Nat.le_max_left ..) (Nat.le_max_right ..)) hn
      have hn2 : n2 ≤ n := Nat.le_trans (Nat.le_trans (Nat.le_max_right ..) (Nat.le_max_right ..)) hn
      obtain ⟨b, hbe, hbb⟩ := hb n hn2
      have hbB : bad n ≤ B := by
        injection hbe with he
        omega
      have hrB : ratio n ≤ B + K := by
        have := (hclose n hn1).1
        omega
      refine ⟨n, hn0, a, ha, ?_⟩
      exact Nat.le_trans hka (Nat.add_le_add_right (Nat.mul_le_mul_left exponent hrB) K)
    rcases rareConverges with hr | hr
    · exact False.elim (not_bounded_of_cofinal_infinite absent hr)
    · exact False.elim (not_diverges_of_cofinal_bounded hbound hr)
  · intro k
    obtain ⟨n2, hb⟩ := hd (k + K)
    refine ⟨max n1 n2, ?_⟩
    intro n hn
    have hb' := hb n (Nat.le_trans (Nat.le_max_right ..) hn) (bad n) rfl
    have hc' := (hclose n (Nat.le_trans (Nat.le_max_left ..) hn)).2
    omega

/-- Any cofinal sequence containing both support and nonsupport indices cannot
    have a nontrivial-speed LDP, even if the original speeds oscillate. -/
theorem residue_support_forces_slow
    (size ratio bad : Nat → Nat) (rare : Nat → Option Nat) (K exponent : Nat)
    (close : Eventually (fun n => ratio n ≤ bad n + K ∧ bad n ≤ ratio n + K))
    (multiples : Cofinal (fun n => size n % 10 = 0))
    (nonmultiples : Cofinal (fun n => size n % 10 ≠ 0))
    (support : Eventually (fun n =>
      (size n % 10 = 0 → AtMost (exponent * ratio n + K) (rare n)) ∧
      (size n % 10 ≠ 0 → rare n = none)))
    (badConverges : ClopenDichotomy (fun n => some (bad n)))
    (rareConverges : ClopenDichotomy rare) :
    ∀ k, Eventually (fun n => k ≤ ratio n) := by
  obtain ⟨n0, hs⟩ := support
  apply two_clopen_forces_slow ratio bad rare K exponent close _ _ badConverges rareConverges
  · intro m
    obtain ⟨n, hn, hmod⟩ := nonmultiples (max n0 m)
    exact ⟨n, Nat.le_trans (Nat.le_max_right ..) hn, (hs n (Nat.le_trans (Nat.le_max_left ..) hn)).2 hmod⟩
  · intro m
    obtain ⟨n, hn, hmod⟩ := multiples (max n0 m)
    exact ⟨n, Nat.le_trans (Nat.le_max_right ..) hn, (hs n (Nat.le_trans (Nat.le_max_left ..) hn)).1 hmod⟩

/-- Full feasible even orders, omitting the immaterial finite exceptions. -/
theorem even_orders_both_residues :
    Cofinal (fun n => (2 * (n + 12)) % 10 = 0) ∧
    Cofinal (fun n => (2 * (n + 12)) % 10 ≠ 0) := by
  constructor
  · intro n0
    refine ⟨5 * (n0 + 1) + 3, ?_, ?_⟩ <;> omega
  · intro n0
    refine ⟨5 * (n0 + 1) + 4, ?_, ?_⟩ <;> omega

theorem full_even_orders_forces_slow
    (ratio bad : Nat → Nat) (rare : Nat → Option Nat) (K exponent : Nat)
    (close : Eventually (fun n => ratio n ≤ bad n + K ∧ bad n ≤ ratio n + K))
    (support : Eventually (fun n =>
      ((2 * (n + 12)) % 10 = 0 → AtMost (exponent * ratio n + K) (rare n)) ∧
      ((2 * (n + 12)) % 10 ≠ 0 → rare n = none)))
    (badConverges : ClopenDichotomy (fun n => some (bad n)))
    (rareConverges : ClopenDichotomy rare) :
    ∀ k, Eventually (fun n => k ≤ ratio n) :=
  residue_support_forces_slow (fun n => 2 * (n + 12)) ratio bad rare K exponent close
    even_orders_both_residues.1 even_orders_both_residues.2 support badConverges rareConverges

#print axioms not_bounded_of_cofinal_infinite
#print axioms not_diverges_of_cofinal_bounded
#print axioms two_clopen_forces_slow
#print axioms residue_support_forces_slow
#print axioms even_orders_both_residues
#print axioms full_even_orders_forces_slow

end FullereneReview7
