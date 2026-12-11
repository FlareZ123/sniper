import Lean

namespace FourRepeatedGradeSix110

-- The three paired-primary cutoffs cannot all be different if the late
-- cutoffs (4 through 7) coincide and the only early value is 3.
theorem paired_cutoff_pigeonhole (a b c : Nat)
    (ha : 3 <= a) (hb : 3 <= b) (hc : 3 <= c)
    (hab : 4 <= a -> 4 <= b -> a = b)
    (hac : 4 <= a -> 4 <= c -> a = c)
    (hbc : 4 <= b -> 4 <= c -> b = c) : a = b \/ a = c \/ b = c := by
  by_cases a3 : a = 3
  · by_cases b3 : b = 3
    · exact Or.inl (a3.trans b3.symm)
    · by_cases c3 : c = 3
      · exact Or.inr (Or.inl (a3.trans c3.symm))
      · exact Or.inr (Or.inr (hbc (by omega) (by omega)))
  · by_cases b3 : b = 3
    · by_cases c3 : c = 3
      · exact Or.inr (Or.inr (b3.trans c3.symm))
      · exact Or.inr (Or.inl (hac (by omega) (by omega)))
    · exact Or.inl (hab (by omega) (by omega))

-- Four repeated coordinates, at most six projection, and a strengthened
-- gap-two bound leave exactly the consecutive mixed (6,7) terminal pair.
theorem terminal_seven_pair (a b : Nat) (ha : 1 <= a) (hb : b = 7)
    (hab : a <= b) (proj : a <= 6) (gap : b <= a+2)
    (gapTwo : b = a+2 -> a <= 4) : a = 6 := by omega

theorem exact_count_at_six (e : Nat) (he : e <= 4)
    (short : 6 <= e+2*(4-e)) (lower : e+2*(4-e) <= 6) : e=2 := by omega

theorem general_extremal_gap_count (m r : Nat) (hm : 4 <= m)
    (hr : r <= m-2) : 2*r < 2*m-3 := by omega

theorem general_star_count (m : Nat) (hm : 4 <= m) : 2*(m-1) > 2*m-3 := by omega

theorem general_triangle_count (m : Nat) (hm : 4 <= m) : 3+2*(m-3)=2*m-3 := by omega

theorem two_singles_terminal_count (m e : Nat) (hm : 4 <= m) (he : e <= m)
    (a : 2*m-2 <= e+2*(m-e)) (b : e+2*(m-e) <= 2*m-2) : e=2 := by omega

theorem second_largest_two (a b c : Nat) :
    (a <= max b c /\ b <= max a c) \/
    (a <= max b c /\ c <= max a b) \/
    (b <= max a c /\ c <= max a b) := by omega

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

-- The six pairs are joined by step-two transport and either relevant seed.
theorem six_pair_transport {alpha : Type} (P : Nat -> alpha)
    (step : forall t, 1 <= t -> t <= 4 -> P t = P (t+2))
    (seed : P 3 = P 4 \/ P 4 = P 5) : forall t, 1 <= t -> t <= 6 -> P t = P 3 := by
  have h34 : P 3 = P 4 := by
    rcases seed with hs | hs
    · exact hs
    · exact (step 3 (by decide) (by decide)).trans hs.symm
  intro t lo hi
  have ht : t=1 \/ t=2 \/ t=3 \/ t=4 \/ t=5 \/ t=6 := by omega
  rcases ht with h | h | h | h | h | h <;> subst t
  · exact step 1 (by decide) (by decide)
  · exact (step 2 (by decide) (by decide)).trans h34.symm
  · rfl
  · exact h34.symm
  · exact (step 3 (by decide) (by decide)).symm
  · exact (step 4 (by decide) (by decide)).symm.trans h34.symm

theorem parity_six (r : Nat -> Nat)
    (step : forall t, 1 <= t -> t <= 4 -> PairKey r t = PairKey r (t+2))
    (seed : PairKey r 3 = PairKey r 4 \/ PairKey r 4 = PairKey r 5) :
    forall t, 1 <= t -> t <= 7 -> r t = if t % 2 = 1 then r 1 else r 2 := by
  have h := six_pair_transport (PairKey r) step seed
  have a : forall t, 1 <= t -> t <= 5 -> r t = r (t+2) := by
    intro t h1 h5
    exact adjacent_key r t ((h t h1 (by omega)).trans (h (t+1) (by omega) (by omega)).symm)
  have a1 := a 1 (by decide) (by decide)
  have a2 := a 2 (by decide) (by decide)
  have a3 := a 3 (by decide) (by decide)
  have a4 := a 4 (by decide) (by decide)
  have a5 := a 5 (by decide) (by decide)
  change r 1 = r 3 at a1
  change r 2 = r 4 at a2
  change r 3 = r 5 at a3
  change r 4 = r 6 at a4
  change r 5 = r 7 at a5
  intro t lo hi
  have ht : t=1 \/ t=2 \/ t=3 \/ t=4 \/ t=5 \/ t=6 \/ t=7 := by omega
  rcases ht with h | h | h | h | h | h | h <;> subst t <;> simp <;> omega

-- Any intersecting family of two-element subsets of four vertices is a
-- star or a triangle (a singleton edge is a star). Exact finite check.
def edges : List Nat := [3,5,9,6,10,12]
def intersecting (mask : Nat) : Bool :=
  (List.range 6).all fun i => (List.range 6).all fun j =>
    !(mask.testBit i && mask.testBit j) || (edges[i]! &&& edges[j]!) != 0

def star (mask : Nat) : Bool :=
  (List.range 4).any fun v => (List.range 6).all fun i =>
    !mask.testBit i || (edges[i]!).testBit v

def triangle (mask : Nat) : Bool :=
  (List.range 4).any fun v => (List.range 6).all fun i =>
    !mask.testBit i || !(edges[i]!).testBit v

theorem intersecting_star_triangle :
    (List.range 64).all (fun mask => !intersecting mask || star mask || triangle mask) = true := by decide

#print axioms paired_cutoff_pigeonhole
#print axioms terminal_seven_pair
#print axioms exact_count_at_six
#print axioms general_extremal_gap_count
#print axioms general_star_count
#print axioms general_triangle_count
#print axioms two_singles_terminal_count
#print axioms second_largest_two
#print axioms adjacent_key
#print axioms six_pair_transport
#print axioms parity_six
#print axioms intersecting_star_triangle

end FourRepeatedGradeSix110
