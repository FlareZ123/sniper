import Lean

namespace AxisScalarTransport8

def PairEq (a b c d : Nat) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

def gradePair (f : Nat → Nat) (i : Nat) (mixed : Bool) : Nat × Nat :=
  (f i, f (i + if mixed then 1 else 0))

def pairMatches (f : Nat → Nat) (i j : Nat) (s t : Bool) : Prop :=
  PairEq (gradePair f i s).1 (gradePair f i s).2
    (gradePair f j t).1 (gradePair f j t).2

-- At a length-increasing coordinate switch, a scalar minimum cannot become
-- mixed: multiplication by the mixed primary-axis vector is invertible.
theorem separated_step (f : Nat → Nat) (j : Nat) (s t : Bool)
    (hne : f j ≠ f (j+1)) (h : pairMatches f j (j+1) s t)
    (upgrade : t = true → s = true) :
    s = true ∧ t = true ∧ f j = f (j+2) := by
  cases t with
  | false =>
    cases s <;> simp [pairMatches, gradePair, PairEq] at h <;> omega
  | true =>
    have hs : s = true := upgrade rfl
    subst s
    simp [pairMatches, gradePair, PairEq, Nat.add_assoc] at h
    rcases h with h | h
    · exact False.elim (hne h.1)
    · exact ⟨rfl, rfl, h⟩

-- Every prefix of a one-step length jump is itself a one-step length jump.
-- The analytic word argument supplies the per-prefix assumptions below.
theorem separated_prefix (f : Nat → Nat) (left right : Nat → Bool) (n : Nat)
    (hne : f 1 ≠ f 2)
    (hmatch : ∀ j, j < n → pairMatches f (j+1) (j+2) (left j) (right j))
    (hup : ∀ j, j < n → right j = true → left j = true) :
    ∀ j, j < n → left j = true ∧ right j = true ∧
       f (j+1) = f (j+3) ∧ f (j+2) ≠ f (j+3) := by
  intro j
  induction j with
  | zero =>
    intro hj
    have h := separated_step f 1 (left 0) (right 0) hne
      (hmatch 0 hj) (hup 0 hj)
    exact ⟨h.1, h.2.1, h.2.2, fun he => hne (h.2.2.trans he.symm)⟩
  | succ j ih =>
    intro hj
    have hp := ih (by omega)
    have h := separated_step f (j+2) (left (j+1)) (right (j+1))
      hp.2.2.2 (hmatch (j+1) hj) (hup (j+1) hj)
    exact ⟨h.1, h.2.1, h.2.2, fun he => hp.2.2.2 (h.2.2.trans he.symm)⟩

-- A scalar/mixed change at fixed length forces adjacent residue equality.
theorem same_length_shape (f : Nat → Nat) (i : Nat) (s t : Bool)
    (hne : f i ≠ f (i+1)) (h : pairMatches f i i s t) : s = t := by
  cases s <;> cases t <;> simp_all [pairMatches, gradePair, PairEq]

-- Adjacent actual mixed traces cannot be equal, since the nonprincipal
-- adjacency labels are distinct (the shared middle term cancels).
theorem adjacent_trace (f : Nat → Int) (i : Nat)
    (distinct : f i ≠ f (i+2)) :
    f i + f (i+1) ≠ f (i+1) + f (i+2) := by omega

-- When a prime's first two labels agree, the first departure gives an
-- invariant cut in top grade: both residues below it are the common one.
theorem departure_top_cut (f : Nat → Nat) (c t i j : Nat) (s u : Bool)
    (_ht : 0 < t) (low : ∀ k, 0 < k → k < t → f k = c)
    (departure : f t ≠ c) (hi : 0 < i) (_hj : 0 < j)
    (hbelow : i + (if s then 1 else 0) < t)
    (hat : j + (if u then 1 else 0) = t) :
    ¬ pairMatches f i j s u := by
  have h1 : f i = c := low i hi (by omega)
  have h2 : f (i + if s then 1 else 0) = c := low _ (by cases s <;> simp <;> omega) hbelow
  intro h
  unfold pairMatches PairEq gradePair at h
  rcases h with h | h
  · have eq : f (j + if u then 1 else 0) = c := h.2.symm.trans h2
    exact departure (hat ▸ eq)
  · have eq : f (j + if u then 1 else 0) = c := h.1.symm.trans h1
    exact departure (hat ▸ eq)

-- A bounded unsigned digit divisible by an odd prime must vanish.
theorem small_divisible_digit (p x : Nat) (hp : 3 ≤ p) (hx : x ≤ 2)
    (hd : p ∣ x) : x = 0 := by
  by_cases hn : x = 0
  · exact hn
  ·
    have h := Nat.le_of_dvd (Nat.pos_of_ne_zero hn) hd
    omega

-- Discrete ordered transport: if cuts are processed in nonincreasing order,
-- a state above the first cut remains above the last one.
theorem descending_chain (state cut : Nat → Nat) (n floor : Nat)
    (base : state 0 ≥ cut 0)
    (ordered : ∀ i, i < n → cut (i+1) ≤ cut i)
    (invariant : ∀ i, i ≤ n → state i ≥ cut i → state (i+1) ≥ cut i)
    (bottom : floor ≤ cut n) : floor ≤ state (n+1) := by
  have h : ∀ i, i ≤ n → state i ≥ cut i := by
    intro i
    induction i with
    | zero => intro _; exact base
    | succ i ih =>
      intro hi
      have hp := ih (by omega)
      have hnext := invariant i (by omega) hp
      have hc := ordered i (by omega)
      omega
  have hlast := invariant n (Nat.le_refl n) (h n (Nat.le_refl n))
  omega

#print axioms separated_step
#print axioms separated_prefix
#print axioms same_length_shape
#print axioms adjacent_trace
#print axioms departure_top_cut
#print axioms small_divisible_digit
#print axioms descending_chain

end AxisScalarTransport8
