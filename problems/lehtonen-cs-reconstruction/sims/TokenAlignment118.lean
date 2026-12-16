import Std

/-! Agent 118: local semantic and arithmetic verification for residue-class
    reconstruction. The global permutation-pattern argument, realization of
    general singleton placements, and finite small-alphabet certificates are
    separate from these theorems. No extra axioms or native_decide. -/
namespace TokenAlignment118

variable {A : Type} [DecidableEq A]

abbrev Profile (A : Type) := A → Nat

def move (t : Nat) (m : Profile A) (a b : A) : Profile A :=
  fun x => if x = a then m x - t else if x = b then m x + t else m x

def weighted (t : Nat) (a b : A) (w : List A) : Profile A :=
  fun x => (List.replicate (t+1) a ++ [b] ++ w).count x

-- Literal count semantics of moving the extra t copies of the mark.
theorem weighted_swap (t : Nat) (a b : A) (w : List A) (h : a ≠ b) :
    move t (weighted t a b w) a b = weighted t b a w := by
  funext x
  by_cases ha : x = a
  · subst x
    simp [move, weighted, h, Ne.symm h, List.count_append, List.count_replicate]
    omega
  by_cases hb : x = b
  · subst x
    simp [move, weighted, h, Ne.symm h, List.count_append, List.count_replicate]
    omega
  · simp [move, weighted, ha, hb, Ne.symm ha, Ne.symm hb,
      List.count_append, List.count_replicate]

-- Neither an unrelated singleton nor an unrelated non-singleton is changed.
theorem unrelated (t : Nat) (m : Profile A) (a b x : A)
    (ha : x ≠ a) (hb : x ≠ b) : move t m a b x = m x := by
  simp [move, ha, hb]

theorem donor_singleton (t : Nat) (m : Profile A) (a b : A)
    (h : t+1 ≤ m a) : move t m a b a = 1 ↔ m a = t+1 := by
  simp [move]
  omega

theorem receiver_repeated (t : Nat) (m : Profile A) (a b : A)
    (h : a ≠ b) (ht : 1 ≤ t) (hb : 1 ≤ m b) :
    2 ≤ move t m a b b := by
  simp [move, Ne.symm h]
  omega

-- The three edges around a triangle of token configurations.
theorem triangle_second (t : Nat) (m : Profile A) (a b c : A)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) (ha : t ≤ m a) :
    move t (move t m a b) c a = move t m c b := by
  funext x
  by_cases xa : x = a
  · subst x
    simp [move, hab, hac, Ne.symm hac]
    omega
  by_cases xb : x = b
  · subst x
    simp [move, hab, hac, hbc, Ne.symm hab, Ne.symm hbc]
  by_cases xc : x = c
  · subst x
    simp [move, hac, hbc, Ne.symm hac, Ne.symm hbc]
  · simp [move, xa, xb, xc]

theorem triangle_third (t : Nat) (m : Profile A) (b c : A)
    (hbc : b ≠ c) (hc : t ≤ m c) :
    move t (move t m c b) b c = m := by
  funext x
  by_cases xb : x = b
  · subst x
    simp [move, hbc]
  by_cases xc : x = c
  · subst x
    simp [move, Ne.symm hbc]
    omega
  · simp [move, xb, xc]

def nextMark (t : Nat) (m : Profile A) (a : A) : Option A :=
  if m a = t+1 then some a else none

def admissible (t : Nat) (m : Profile A) (star : Option A) (a b : A) : Prop :=
  a ≠ b ∧ t+1 ≤ m a ∧
  ((star = some b ∧ m b = 1) ∨ (star = none ∧ 2 ≤ m b))

-- The local rules are required ONLY on Valid states. In the analytic proof,
-- Valid means that the fixed W-singleton assignment and the virtual star
-- realize the exact multiplicity profile. The three intermediate validity
-- assumptions are explicit, not inferred from arbitrary functions on profiles.
structure Rules {B : Type} (t : Nat) (Valid : Profile A → Option A → Prop)
    (F G : Profile A → Option A → B) : Prop where
  fg : ∀ m star a b, Valid m star → admissible t m star a b →
    F m star = G (move t m a b) (nextMark t m a)
  gf : ∀ m star a b, Valid m star → admissible t m star a b →
    G m star = F (move t m a b) (nextMark t m a)
  same : ∀ m a, Valid m none → t+2 ≤ m a → F m none = G m none

-- The complete alternating 3-edge transport, for either a repeated
-- receiver (no star) or a singleton receiver at the star.
theorem triangle_align {B : Type} (t : Nat) (ht : 1 ≤ t)
    (Valid : Profile A → Option A → Prop) (F G : Profile A → Option A → B)
    (rules : Rules t Valid F G)
    (m : Profile A) (star : Option A) (a b c : A)
    (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (ha : m a = t+1) (hc : m c = t+1)
    (hstar : (star = some b ∧ m b = 1) ∨ (star = none ∧ 2 ≤ m b))
    (v0 : Valid m star) (v1 : Valid (move t m a b) (some a))
    (v2 : Valid (move t m c b) (some c)) : F m star = G m star := by
  have e1 := rules.fg m star a b v0 ⟨hab, by omega, hstar⟩
  simp [nextMark, ha] at e1
  have hca : c ≠ a := Ne.symm hac
  have hcb : c ≠ b := Ne.symm hbc
  have h1c : move t m a b c = t+1 := by simp [move, hca, hcb, hc]
  have h1a : move t m a b a = 1 := by simp [move, ha]
  have e2 := rules.gf (move t m a b) (some a) c a v1
    ⟨hca, by omega, Or.inl ⟨rfl, h1a⟩⟩
  rw [triangle_second t m a b c hab hac hbc (by omega)] at e2
  simp [nextMark, h1c] at e2
  have h2b : move t m c b b = m b + t := by simp [move, hbc]
  have h2c : move t m c b c = 1 := by simp [move, hc]
  have hmb : 1 ≤ m b := by rcases hstar with h | h <;> omega
  have e3 := rules.fg (move t m c b) (some c) b c v2
    ⟨hbc, by omega, Or.inl ⟨rfl, h2c⟩⟩
  rw [triangle_third t m b c hbc (by omega)] at e3
  have hmark : nextMark t (move t m c b) b = star := by
    rcases hstar with ⟨hs, hb⟩ | ⟨hs, hb⟩
    · simp [nextMark, h2b, hb, hs, Nat.add_comm]
    · have hne : m b + t ≠ t+1 := by omega
      simp [nextMark, h2b, hne, hs]
  rw [hmark] at e3
  exact e1.trans (e2.trans e3)

-- A heavy donor removes a singleton at the star and the reverse edge
-- restores the exact state. This is a separate, valid two-edge reduction.
theorem heavy_align {B : Type} (t : Nat) (ht : 1 ≤ t)
    (Valid : Profile A → Option A → Prop) (F G : Profile A → Option A → B)
    (rules : Rules t Valid F G) (m : Profile A) (a b : A)
    (hab : a ≠ b) (ha : t+2 ≤ m a) (hb : m b = 1)
    (v0 : Valid m (some b)) (v1 : Valid (move t m a b) none)
    (emptyAligned : F (move t m a b) none = G (move t m a b) none) :
    F m (some b) = G m (some b) := by
  have e1 := rules.fg m (some b) a b v0
    ⟨hab, by omega, Or.inl ⟨rfl,hb⟩⟩
  have hna : m a ≠ t+1 := by omega
  simp [nextMark, hna] at e1
  have hba : b ≠ a := Ne.symm hab
  have h1b : move t m a b b = t+1 := by
    simp [move, hba, hb, Nat.add_comm]
  have h1a : 2 ≤ move t m a b a := by simp [move]; omega
  have e2 := rules.fg (move t m a b) none b a v1
    ⟨hba, by omega, Or.inr ⟨rfl,h1a⟩⟩
  rw [triangle_third t m b a hba (by omega)] at e2
  simp [nextMark, h1b] at e2
  exact e1.trans (emptyAligned.symm.trans e2)

-- If positive residue is r and the count r+t*q is not heavy,
-- it has at most one token, and a token requires residue one.
theorem nonheavy_token (t r q : Nat) (ht : 1 ≤ t) (hr : 1 ≤ r)
    (h : r+t*q ≤ t+1) : q ≤ 1 ∧ (q=1 → r=1) := by
  constructor
  · by_cases hq : q ≤ 1
    · exact hq
    · have hq2 : 2 ≤ q := by omega
      have hmul := Nat.mul_le_mul_left t hq2
      omega
  · intro hq
    simp [hq] at h
    omega

theorem token_iff_maximal (t r q : Nat) (ht : 1 ≤ t) (hr : 1 ≤ r)
    (hr' : r ≤ t) (h : r+t*q ≤ t+1) : q=1 ↔ r+t*q=t+1 := by
  obtain ⟨hq, hqr⟩ := nonheavy_token t r q ht hr h
  constructor
  · intro h1
    simp [h1,hqr h1]
    omega
  · intro he
    by_cases hn : q = 1
    · exact hn
    · have hz : q=0 := by omega
      simp [hz] at he
      omega

-- Token counting over an explicitly enumerated support, in the nonheavy case.
theorem sum_tokens_eq_maxima (t : Nat) (L : List A) (r q : A → Nat)
    (ht : 1 ≤ t) (hr : ∀ a ∈ L, 1 ≤ r a ∧ r a ≤ t)
    (h : ∀ a ∈ L, r a+t*q a ≤ t+1) :
    (L.map q).sum = (L.filter (fun a => r a+t*q a == t+1)).length := by
  induction L with
  | nil => simp
  | cons a L ih =>
    have hr_a := hr a (by simp)
    have h_a := h a (by simp)
    have hr_L : ∀ b ∈ L, 1 ≤ r b ∧ r b ≤ t := fun b hb => hr b (by simp [hb])
    have h_L : ∀ b ∈ L, r b+t*q b ≤ t+1 := fun b hb => h b (by simp [hb])
    have hq := (nonheavy_token t (r a) (q a) ht hr_a.1 h_a).1
    have he := token_iff_maximal t (r a) (q a) ht hr_a.1 hr_a.2 h_a
    have hih := ih hr_L h_L
    by_cases h1 : q a=1
    · have hm := he.mp h1
      have hr1 := (nonheavy_token t (r a) (q a) ht hr_a.1 h_a).2 h1
      simp [List.filter_cons, h1, hr1, Nat.add_comm, hih]
    · have hz : q a=0 := by omega
      have hm : r a+t*q a ≠ t+1 := fun hh => h1 (he.mpr hh)
      have hn : r a ≠ t+1 := by omega
      simp [List.filter_cons, hz, hn, hih]

-- Visibility of each class and the only bad-class arithmetic inequalities
-- when the global threshold n > t*k holds (t >= 2).
theorem q1_bad_below_visibility (t s u R : Nat) (ht : 2 ≤ t)
    (hu : 2 ≤ u) (hR : R+(t-1)*u ≤ t*s) : R+t ≤ t*s := by
  have hm := Nat.mul_le_mul_left (t-1) hu
  omega

theorem q2_bad_below_visibility (t s : Nat) (ht : 2 ≤ t) (hs : 5 ≤ s) :
    s+2*t ≤ t*s := by
  have h1 : 1 ≤ t-1 := by omega
  have hm := Nat.mul_le_mul_left (t-1) hs
  have he : t*s = (t-1)*s+s := by
    have he' : t=t-1+1 := by omega
    calc
      t*s = (t-1+1)*s := by rw [← he']
      _ = (t-1)*s+s := by simp [Nat.add_mul]
  omega

#print axioms weighted_swap
#print axioms triangle_align
#print axioms heavy_align
#print axioms nonheavy_token
#print axioms sum_tokens_eq_maxima
#print axioms q1_bad_below_visibility
#print axioms q2_bad_below_visibility
end TokenAlignment118
