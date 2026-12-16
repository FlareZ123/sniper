import Lean

namespace FourRepeatedProjection110

def PairEq (r : Nat -> Nat) (a b c d : Nat) : Prop :=
  (r a = r c /\ r b = r d) \/ (r a = r d /\ r b = r c)

def cutoffResidue (J i : Nat) : Nat := (min J i) % 2

theorem orient_max (a b c : Nat) : a <= max b c \/ b <= max a c := by
  omega

theorem orient_two (a b : Nat) : a <= b \/ b <= a := by omega

theorem early_residue_pattern :
    cutoffResidue 3 1 = 1 /\ cutoffResidue 3 2 = 0 /\
    cutoffResidue 3 3 = 1 /\ cutoffResidue 3 4 = 1 := by decide

theorem early_low_purity_impossible
    (h : cutoffResidue 3 2 = cutoffResidue 3 3) : False := by
  simp [cutoffResidue] at h

theorem early_middle_mixed_impossible
    (h : PairEq (cutoffResidue 3) 2 3 3 4) : False := by
  simp [PairEq, cutoffResidue] at h

theorem early_high_partner (u : Nat) (hu : 1 <= u /\ u <= 3)
    (h : PairEq (cutoffResidue 3) u 4 2 3) : u = 2 := by
  have hcases : u = 1 \/ u = 2 \/ u = 3 := by omega
  rcases hcases with h1 | h2 | h3
  · subst u; simp [PairEq, cutoffResidue] at h
  · exact h2
  · subst u; simp [PairEq, cutoffResidue] at h

theorem early_duplicate_trace
    (L : Nat -> Int) (distinct : Function.Injective L)
    (u : Nat) (hu : 1 <= u /\ u <= 3)
    (res : PairEq (cutoffResidue 3) u 4 2 3)
    (trace : L u + L 4 = L 2 + L 3) : False := by
  have he : u = 2 := early_high_partner u hu res
  subst u
  have h : L 4 = L 3 := by omega
  have hh := distinct h
  omega

theorem consecutive_trace_distinct
    (L : Nat -> Int) (distinct : Function.Injective L)
    (t : Nat) (h : L t + L (t+1) = L (t+1) + L (t+2)) : False := by
  have he : L t = L (t+2) := by omega
  have hh := distinct he
  omega

theorem middle_one_partner
    (L : Nat -> Int) (distinct : Function.Injective L)
    (u : Nat) (_hu : 1 <= u /\ u <= 2)
    (h : L u + L 2 = L 1 + L 2) : u = 1 := by
  apply distinct
  omega

theorem late_triple_trace
    (L : Nat -> Int) (distinct : Function.Injective L)
    (u : Nat) (_hu : 1 <= u /\ u <= 2)
    (trace : L u + L 3 = L 1 + L 2) : False := by
  have hcases : u = 1 \/ u = 2 := by omega
  rcases hcases with h1 | h2
  · subst u
    have he : L 3 = L 2 := by omega
    have hh := distinct he
    omega
  · subst u
    have he : L 3 = L 1 := by omega
    have hh := distinct he
    omega

-- Terminal arithmetic after the projection theorem and the general gap-two bound.
theorem terminal_pair (a b : Nat) (ha : 1 <= a) (hab : a <= b)
    (hb : b = 8) (proj : a <= 7) (gap : b <= a + 2)
    (gapTwo : b = a + 2 -> a <= 5) : a = 7 := by omega

-- Seven consecutive grade-pairs are joined by step-two transports and a seed.
theorem seven_pair_transport {alpha : Type} (P : Nat -> alpha)
    (step : forall t, 1 <= t -> t <= 5 -> P t = P (t+2))
    (seed : P 4 = P 5) : forall t, 1 <= t -> t <= 7 -> P t = P 4 := by
  intro t hlo hhi
  have ht : t = 1 \/ t = 2 \/ t = 3 \/ t = 4 \/ t = 5 \/ t = 6 \/ t = 7 := by omega
  rcases ht with h | h | h | h | h | h | h <;> subst t
  · exact (step 1 (by decide) (by decide)).trans ((step 3 (by decide) (by decide)).trans seed.symm)
  · exact step 2 (by decide) (by decide)
  · exact (step 3 (by decide) (by decide)).trans seed.symm
  · rfl
  · exact seed.symm
  · exact (step 4 (by decide) (by decide)).symm
  · exact (step 5 (by decide) (by decide)).symm.trans seed.symm

def PairKey (r : Nat -> Nat) (t : Nat) : Nat × Nat :=
  (min (r t) (r (t+1)), max (r t) (r (t+1)))

theorem adjacent_key (r : Nat -> Nat) (t : Nat)
    (h : PairKey r t = PairKey r (t+1)) : r t = r (t+2) := by
  have hm := congrArg Prod.fst h
  have hM := congrArg Prod.snd h
  simp only [PairKey] at hm hM
  have hs : min (r t) (r (t+1)) + max (r t) (r (t+1)) = r t + r (t+1) := by omega
  have hs2 : min (r (t+1)) (r (t+2)) + max (r (t+1)) (r (t+2)) = r (t+1) + r (t+2) := by omega
  have hn : t+1+1 = t+2 := by omega
  rw [hn] at hm hM
  omega

theorem parity_seven (r : Nat -> Nat)
    (step : forall t, 1 <= t -> t <= 5 -> PairKey r t = PairKey r (t+2))
    (seed : PairKey r 4 = PairKey r 5) : forall t, 1 <= t -> t <= 8 ->
      r t = if t % 2 = 1 then r 1 else r 2 := by
  have h := seven_pair_transport (PairKey r) step seed
  have a : forall t, 1 <= t -> t <= 6 -> r t = r (t+2) := by
    intro t h1 h6
    exact adjacent_key r t ((h t h1 (by omega)).trans (h (t+1) (by omega) (by omega)).symm)
  have a1 := a 1 (by decide) (by decide)
  have a2 := a 2 (by decide) (by decide)
  have a3 := a 3 (by decide) (by decide)
  have a4 := a 4 (by decide) (by decide)
  have a5 := a 5 (by decide) (by decide)
  have a6 := a 6 (by decide) (by decide)
  change r 1 = r 3 at a1
  change r 2 = r 4 at a2
  change r 3 = r 5 at a3
  change r 4 = r 6 at a4
  change r 5 = r 7 at a5
  change r 6 = r 8 at a6
  intro t lo hi
  have ht : t = 1 \/ t = 2 \/ t = 3 \/ t = 4 \/ t = 5 \/ t = 6 \/ t = 7 \/ t = 8 := by omega
  rcases ht with h | h | h | h | h | h | h | h <;> subst t <;> simp <;> omega

-- All targets with two or more unit coordinates are reached in at most six letters.
theorem two_units_short (u : Nat) (h : 2 <= u) (h4 : u <= 4) : u + 2 * (4-u) <= 6 := by omega

-- Exact-rank witnesses in two coordinates also shorten the seven-letter word.
theorem exactly_one_exact (e : Nat) (he : e <= 4) (short : 7 <= e + 2 * (4-e))
    (lower : e + 2 * (4-e) <= 7) : e = 1 := by omega

#print axioms orient_max
#print axioms orient_two
#print axioms early_residue_pattern
#print axioms early_low_purity_impossible
#print axioms early_middle_mixed_impossible
#print axioms early_high_partner
#print axioms early_duplicate_trace
#print axioms consecutive_trace_distinct
#print axioms middle_one_partner
#print axioms late_triple_trace
#print axioms terminal_pair
#print axioms seven_pair_transport
#print axioms adjacent_key
#print axioms parity_seven
#print axioms two_units_short
#print axioms exactly_one_exact

end FourRepeatedProjection110
