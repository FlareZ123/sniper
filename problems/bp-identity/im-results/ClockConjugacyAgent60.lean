import Std

/-!
Generic clock transport for the Agent60 BP-Identity perfect-gap construction.

This file is deliberately independent of the eight-state table. The principal
theorems are `closed_skew_conjugacy`, `odd_cover_identity`,
`odd_cover_involution`, and `odd_cover_no_fixed`. They cover arbitrary types,
arbitrary periods, and all initial phases. The hypotheses on a section say
only what one traversal does at its base and that all states have a phase
representation. They do not assume the desired global conclusion.

For the exact clock cover, index sections by a clock cycle together with its
dummy-register assignment, and let the section argument be the payload.
`two_odd_periods` supplies the arithmetic needed when the cycle lengths are
u and v, both odd, and the block-parallel full-step length is u*v.
-/

namespace Agent60.ClockConjugacy

universe u v w z

def iterate {X : Type u} (f : X → X) : Nat → X → X
  | 0, x => x
  | n + 1, x => f (iterate f n x)

theorem iterate_zero {X : Type u} (f : X → X) (x : X) :
    iterate f 0 x = x := rfl

theorem iterate_succ {X : Type u} (f : X → X) (n : Nat) (x : X) :
    iterate f (n + 1) x = f (iterate f n x) := rfl

theorem iterate_add {X : Type u} (f : X → X) (n m : Nat) (x : X) :
    iterate f (n + m) x = iterate f n (iterate f m x) := by
  induction n with
  | zero => simp only [Nat.zero_add, iterate_zero]
  | succ n ih =>
      rw [Nat.succ_add, iterate_succ, ih, iterate_succ]

theorem iterate_commute {X : Type u} (f : X → X) (n m : Nat) (x : X) :
    iterate f n (iterate f m x) = iterate f m (iterate f n x) := by
  rw [← iterate_add, Nat.add_comm n m, iterate_add]

theorem iterate_injective {X : Type u} (f : X → X)
    (hf : Function.Injective f) (n : Nat) :
    Function.Injective (iterate f n) := by
  induction n with
  | zero =>
      intro x y h
      exact h
  | succ n ih =>
      intro x y h
      exact ih (hf h)

theorem iterate_blocks {X : Type u} (f : X → X)
    (n d : Nat) (x : X) :
    iterate f (n * d) x = iterate (iterate f d) n x := by
  induction n with
  | zero => simp only [Nat.zero_mul, iterate_zero]
  | succ n ih =>
      rw [Nat.succ_mul, Nat.add_comm (n * d) d, iterate_add, ih]
      rfl

theorem iterate_intertwines {X : Type u} {A : Type v}
    (f : X → X) (g : A → A) (e : A → X)
    (h : ∀ a, f (e a) = e (g a)) (n : Nat) (a : A) :
    iterate f n (e a) = e (iterate g n a) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [iterate_succ, ih, h, iterate_succ]

theorem involution_even {A : Type v} (g : A → A)
    (hg : ∀ a, g (g a) = a) (n : Nat) (a : A) :
    iterate g (2 * n) a = a := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
      rw [Nat.mul_succ, iterate_add, ih]
      exact hg a

theorem involution_odd {A : Type v} (g : A → A)
    (hg : ∀ a, g (g a) = a) (n : Nat) (a : A) :
    iterate g (2 * n + 1) a = g a := by
  rw [iterate_succ, involution_even g hg n a]

/-- One return at a section determines every odd number of returns there. -/
theorem odd_return {X : Type u} {A : Type v}
    (f : X → X) (g : A → A) (e : A → X) (d k : Nat)
    (hreturn : ∀ a, iterate f d (e a) = e (g a))
    (hg : ∀ a, g (g a) = a) (a : A) :
    iterate f ((2 * k + 1) * d) (e a) = e (g a) := by
  calc
    iterate f ((2 * k + 1) * d) (e a)
        = iterate (iterate f d) (2 * k + 1) (e a) :=
          iterate_blocks f (2 * k + 1) d (e a)
    _ = e (iterate g (2 * k + 1) a) :=
          iterate_intertwines (iterate f d) g e hreturn (2 * k + 1) a
    _ = e (g a) := congrArg e (involution_odd g hg k a)

/-- The return law transports to every initial phase, including phases
    inside the word. No initialization of an auxiliary state is assumed. -/
theorem phase_odd_return {X : Type u} {A : Type v}
    (f : X → X) (g : A → A) (e : A → X) (d k j : Nat)
    (hreturn : ∀ a, iterate f d (e a) = e (g a))
    (hg : ∀ a, g (g a) = a) (a : A) :
    iterate f ((2 * k + 1) * d) (iterate f j (e a)) =
      iterate f j (e (g a)) := by
  calc
    iterate f ((2 * k + 1) * d) (iterate f j (e a))
        = iterate f j (iterate f ((2 * k + 1) * d) (e a)) :=
          iterate_commute f ((2 * k + 1) * d) j (e a)
    _ = iterate f j (e (g a)) :=
          congrArg (iterate f j) (odd_return f g e d k hreturn hg a)

theorem phase_odd_involution {X : Type u} {A : Type v}
    (f : X → X) (g : A → A) (e : A → X) (d k j : Nat)
    (hreturn : ∀ a, iterate f d (e a) = e (g a))
    (hg : ∀ a, g (g a) = a) (a : A) :
    iterate f ((2 * k + 1) * d)
      (iterate f ((2 * k + 1) * d) (iterate f j (e a))) =
        iterate f j (e a) := by
  calc
    iterate f ((2 * k + 1) * d)
        (iterate f ((2 * k + 1) * d) (iterate f j (e a)))
        = iterate f ((2 * k + 1) * d) (iterate f j (e (g a))) :=
          congrArg (iterate f ((2 * k + 1) * d))
            (phase_odd_return f g e d k j hreturn hg a)
    _ = iterate f j (e (g (g a))) :=
          phase_odd_return f g e d k j hreturn hg (g a)
    _ = iterate f j (e a) :=
          congrArg (fun b => iterate f j (e b)) (hg a)

theorem phase_odd_no_fixed {X : Type u} {A : Type v}
    (f : X → X) (g : A → A) (e : A → X) (d k j : Nat)
    (hf : Function.Injective f) (he : Function.Injective e)
    (hreturn : ∀ a, iterate f d (e a) = e (g a))
    (hg : ∀ a, g (g a) = a) (hfree : ∀ a, g a ≠ a) (a : A) :
    iterate f ((2 * k + 1) * d) (iterate f j (e a)) ≠
      iterate f j (e a) := by
  intro hfixed
  have hphase : iterate f j (e (g a)) = iterate f j (e a) :=
    (phase_odd_return f g e d k j hreturn hg a).symm.trans hfixed
  exact hfree a (he (iterate_injective f hf j hphase))

/-! A section cover can contain any number of cycles and auxiliary labels.
    Each section may have a different period, provided the common full-step
    length contains an odd number of traversals of that section's cycle. -/

theorem odd_cover_identity {X : Type u} {A : Type v} {I : Type w}
    (f : X → X) (g : A → A) (e : I → A → X)
    (d k : I → Nat) (L : Nat)
    (hreturn : ∀ i a, iterate f (d i) (e i a) = e i (g a))
    (hlength : ∀ i, L = (2 * k i + 1) * d i)
    (hcover : ∀ x, ∃ i j a, x = iterate f j (e i a))
    (hid : ∀ a, g a = a) (x : X) :
    iterate f L x = x := by
  obtain ⟨i, j, a, rfl⟩ := hcover x
  have hg : ∀ b, g (g b) = b := by
    intro b
    rw [hid (g b), hid b]
  rw [hlength i, phase_odd_return f g (e i) (d i) (k i) j
    (hreturn i) hg a, hid a]

theorem odd_cover_involution {X : Type u} {A : Type v} {I : Type w}
    (f : X → X) (g : A → A) (e : I → A → X)
    (d k : I → Nat) (L : Nat)
    (hreturn : ∀ i a, iterate f (d i) (e i a) = e i (g a))
    (hlength : ∀ i, L = (2 * k i + 1) * d i)
    (hcover : ∀ x, ∃ i j a, x = iterate f j (e i a))
    (hg : ∀ a, g (g a) = a) (x : X) :
    iterate f L (iterate f L x) = x := by
  obtain ⟨i, j, a, rfl⟩ := hcover x
  rw [hlength i]
  exact phase_odd_involution f g (e i) (d i) (k i) j
    (hreturn i) hg a

theorem odd_cover_no_fixed {X : Type u} {A : Type v} {I : Type w}
    (f : X → X) (g : A → A) (e : I → A → X)
    (d k : I → Nat) (L : Nat)
    (hf : Function.Injective f) (he : ∀ i, Function.Injective (e i))
    (hreturn : ∀ i a, iterate f (d i) (e i a) = e i (g a))
    (hlength : ∀ i, L = (2 * k i + 1) * d i)
    (hcover : ∀ x, ∃ i j a, x = iterate f j (e i a))
    (hg : ∀ a, g (g a) = a) (hfree : ∀ a, g a ≠ a) (x : X) :
    iterate f L x ≠ x := by
  obtain ⟨i, j, a, rfl⟩ := hcover x
  rw [hlength i]
  exact phase_odd_no_fixed f g (e i) (d i) (k i) j hf (he i)
    (hreturn i) hg hfree a

/-- Algebraic exact-cover specialization: an odd product makes an odd
    number of turns on either kind of clock cycle. Coprimality is needed by
    the separate binary-code packing construction, not by this lemma. -/
theorem two_odd_periods {I : Type w} (u v ku kv : Nat)
    (hu : u = 2 * ku + 1) (hv : v = 2 * kv + 1)
    (kind : I → Bool) :
    ∀ i, u * v =
      (2 * (match kind i with | false => kv | true => ku) + 1) *
        (match kind i with | false => u | true => v) := by
  intro i
  cases h : kind i with
  | false =>
      simp only [h]
      rw [← hv, Nat.mul_comm u v]
  | true =>
      simp only [h]
      rw [← hu]

/-! A literal skew product and its return-map conjugacy. The intertwining
    identity is the conjugacy equation without writing an inverse. The
    transport maps are bijective when the gates are bijective. -/

def skew {C : Type u} {A : Type v}
    (clock : C → C) (gate : C → A → A) (x : C × A) : C × A :=
  (clock x.1, gate x.1 x.2)

def transport {C : Type u} {A : Type v}
    (clock : C → C) (gate : C → A → A) : Nat → C → A → A
  | 0, _, a => a
  | n + 1, c, a => gate (iterate clock n c) (transport clock gate n c a)

theorem skew_iterate {C : Type u} {A : Type v}
    (clock : C → C) (gate : C → A → A) (n : Nat) (c : C) (a : A) :
    iterate (skew clock gate) n (c, a) =
      (iterate clock n c, transport clock gate n c a) := by
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [iterate_succ, ih]
      rfl

theorem skew_injective {C : Type u} {A : Type v}
    (clock : C → C) (gate : C → A → A)
    (hclock : Function.Injective clock)
    (hgate : ∀ c, Function.Injective (gate c)) :
    Function.Injective (skew clock gate) := by
  intro x y h
  cases x with
  | mk c a =>
      cases y with
      | mk d b =>
          have hc : c = d := hclock (congrArg Prod.fst h)
          cases hc
          have ha : a = b := hgate c (congrArg Prod.snd h)
          cases ha
          rfl

theorem transport_injective {C : Type u} {A : Type v}
    (clock : C → C) (gate : C → A → A)
    (hgate : ∀ c, Function.Injective (gate c)) (n : Nat) (c : C) :
    Function.Injective (transport clock gate n c) := by
  induction n with
  | zero =>
      intro a b h
      exact h
  | succ n ih =>
      intro a b h
      exact ih (hgate (iterate clock n c) h)

theorem transport_surjective {C : Type u} {A : Type v}
    (clock : C → C) (gate : C → A → A)
    (hgate : ∀ c, Function.Surjective (gate c)) (n : Nat) (c : C) :
    Function.Surjective (transport clock gate n c) := by
  induction n with
  | zero =>
      intro a
      exact ⟨a, rfl⟩
  | succ n ih =>
      intro a
      obtain ⟨b, hb⟩ := hgate (iterate clock n c) a
      obtain ⟨y, hy⟩ := ih b
      refine ⟨y, ?_⟩
      change gate (iterate clock n c) (transport clock gate n c y) = a
      rw [hy, hb]

theorem closed_clock_every_phase {C : Type u}
    (clock : C → C) (d j : Nat) (c : C)
    (hclosed : iterate clock d c = c) :
    iterate clock d (iterate clock j c) = iterate clock j c := by
  rw [iterate_commute, hclosed]

/-- If T_j transports from phase 0 to phase j, and M_j is one complete
    traversal from phase j, this states M_j T_j = T_j M_0. Together with
    the preceding bijectivity lemmas it gives M_j = T_j M_0 T_j^{-1}.
    The proof has no special treatment of phase 0 or inactive clock codes. -/
theorem closed_skew_conjugacy {C : Type u} {A : Type v}
    (clock : C → C) (gate : C → A → A) (d j : Nat) (c : C)
    (hclosed : iterate clock d c = c) (a : A) :
    transport clock gate d (iterate clock j c) (transport clock gate j c a) =
      transport clock gate j c (transport clock gate d c a) := by
  have h := iterate_commute (skew clock gate) d j (c, a)
  simpa only [skew_iterate, hclosed, Prod.snd] using congrArg Prod.snd h

/-- A cover of clock phases lifts to a cover of every clock/payload state.
    Surjectivity of the gates supplies the initial payload, so no clean
    workspace or designated payload state is being assumed. -/
theorem skew_section_cover {C : Type u} {A : Type v} {I : Type w}
    (clock : C → C) (gate : C → A → A) (base : I → C)
    (hgate : ∀ c, Function.Surjective (gate c))
    (hclockcover : ∀ c, ∃ i j, c = iterate clock j (base i)) :
    ∀ x : C × A, ∃ i j a,
      x = iterate (skew clock gate) j (base i, a) := by
  intro x
  cases x with
  | mk c a =>
      obtain ⟨i, j, hc⟩ := hclockcover c
      obtain ⟨b, hb⟩ := transport_surjective clock gate hgate j (base i) a
      refine ⟨i, j, b, ?_⟩
      rw [skew_iterate, ← hc, hb]

end Agent60.ClockConjugacy

#print axioms Agent60.ClockConjugacy.closed_skew_conjugacy
#print axioms Agent60.ClockConjugacy.skew_section_cover
#print axioms Agent60.ClockConjugacy.odd_cover_identity
#print axioms Agent60.ClockConjugacy.odd_cover_involution
#print axioms Agent60.ClockConjugacy.odd_cover_no_fixed
#print axioms Agent60.ClockConjugacy.two_odd_periods
