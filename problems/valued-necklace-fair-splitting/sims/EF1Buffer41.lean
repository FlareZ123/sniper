import Lean

namespace EF1Buffer41

/-- A new greedy-round violation is an old violation, and its load gap
    did not increase. `mj'` is the maximum of the old maximum and the
    new bead; the weaker two lower bounds suffice. -/
theorem greedy_persistent (wi wj mj bi bj mj' : Rat)
    (hbi : 0 ≤ bi) (hmaxold : mj ≤ mj') (hmaxnew : bj ≤ mj')
    (hanti : wi < wj → bj ≤ bi)
    (hnew : wi+bi < wj+bj-mj') :
    wi < wj-mj ∧ wj+bj-(wi+bi) ≤ wj-wi := by
  have hw : wi < wj := by grind
  have hb : bj ≤ bi := hanti hw
  grind

/-- Anti-sorted whole-block assignment never increases range past the
    maximum of the previous and block ranges. Pairwise formulation. -/
theorem antitone_range (u v a b B : Rat)
    (hold : -B ≤ u-v ∧ u-v ≤ B)
    (hblock : -B ≤ a-b ∧ a-b ≤ B)
    (hanti : u < v → b ≤ a) (hanti' : v < u → a ≤ b) :
    -B ≤ (u+a)-(v+b) ∧ (u+a)-(v+b) ≤ B := by
  by_cases h : u < v
  · have hb := hanti h
    grind
  · by_cases hv : v < u
    · have hb := hanti' hv
      grind
    · have he : u = v := by grind
      grind

/-- A poorest recipient receiving a bead at least the old gap removes
    every violation against that recipient, whatever the donor gets. -/
theorem large_round_kills (wi wj bi bj mj' G : Rat)
    (hgap : wj-wi ≤ G) (hlarge : G ≤ bi) (hm : bj ≤ mj') :
    wj+bj-mj' ≤ wi+bi := by grind

/-- Swapping a high bead a for a low bead b does not increase the
    donor's trimmed value. r is the maximum among its other beads,
    or 0 if there are none. -/
theorem donor_trim (w a b r : Rat) (hab : b ≤ a) :
    w-(a-b)-max b r ≤ w-max a r := by
  simp only [Rat.max_def]
  split <;> split <;> grind

/-- A recipient at the current minimum becomes safe after it receives
    bead a in exchange for b. -/
theorem recipient_trim (m a b m' : Rat)
    (hb : 0 ≤ b) (hm : a ≤ m') : m+(a-b)-m' ≤ m := by grind

/-- Neither modified bundle goes below the previous minimum; a donor
    that violates EF1 against a poorest recipient has enough gap. -/
theorem swap_minimum (m w M a b : Rat)
    (hviol : m < w-M) (ha : a ≤ M) (hb : 0 ≤ b) (hab : b ≤ a) :
    m ≤ m+(a-b) ∧ m < w-(a-b) := by grind

/-- A safe bundle stays safe when its trimmed value decreases and the
    global minimum increases. -/
theorem safety_monotone (w M w' M' m m' : Rat)
    (hs : w-M ≤ m) (ht : w'-M' ≤ w-M) (hmin : m ≤ m') :
    w'-M' ≤ m' := by grind

/-- Cumulative donor loss for a donation history. No receipt is
    possible while a bundle remains unsafe. -/
theorem donor_progress (f : Nat → Rat) (D : Rat)
    (hstep : ∀ n, f (n+1) ≤ f n-D) :
    ∀ n : Nat, f n ≤ f 0-(n : Rat)*D := by
  intro n
  induction n with
  | zero => grind
  | succ n ih =>
    have h := hstep n
    grind

/-- n donations, each at least D > 0, cannot use up a budget K*D
    unless n ≤ K. Real proof uses the identical ordered-field inequality. -/
theorem donor_budget (start current lo D : Rat) (K n : Nat)
    (hD : 0 < D) (hstart : start ≤ lo+(K : Rat)*D)
    (hlow : lo ≤ current) (hloss : current ≤ start-(n : Rat)*D) : n ≤ K := by
  apply Nat.le_of_not_gt
  intro hn
  have hn' : (K : Rat) < (n : Rat) := Rat.natCast_lt_natCast.mpr hn
  have hp := Rat.mul_lt_mul_of_pos_right hn' hD
  grind

#print axioms greedy_persistent
#print axioms antitone_range
#print axioms large_round_kills
#print axioms donor_trim
#print axioms recipient_trim
#print axioms swap_minimum
#print axioms safety_monotone
#print axioms donor_progress
#print axioms donor_budget
end EF1Buffer41
