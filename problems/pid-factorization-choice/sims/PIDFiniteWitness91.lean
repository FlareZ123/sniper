import Init

set_option autoImplicit false
set_option warningAsError true

namespace PIDFiniteWitness91

/-- A finite list in S determines all its lower bounds. Empty lists are
    allowed: they witness the lower bounds of the empty subset. -/
def FiniteLB {A : Type} (le : A → A → Prop) (S : A → Prop) : Prop :=
  ∃ ws : List A, (∀ x, x ∈ ws → S x) ∧
    ∀ z, (∀ x, x ∈ ws → le z x) → ∀ x, S x → le z x

/-- Finite selection of preimages, by list induction. No choice axiom. -/
theorem finitePreimages {A B : Type} (f : A → B) (S : A → Prop)
    (ys : List B) (h : ∀ y, y ∈ ys → ∃ x, S x ∧ f x = y) :
    ∃ xs : List A, (∀ x, x ∈ xs → S x) ∧ xs.map f = ys := by
  induction ys with
  | nil =>
    exact ⟨[], by simp, rfl⟩
  | cons y ys ih =>
    obtain ⟨x, hx, hxy⟩ := h y (by simp)
    obtain ⟨xs, hs, hmap⟩ := ih (fun z hz => h z (by simp [hz]))
    refine ⟨x :: xs, ?_, ?_⟩
    · intro z hz
      simp only [List.mem_cons] at hz
      rcases hz with hzx | hz
      · rw [hzx]; exact hx
      · exact hs z hz
    · simp [hxy, hmap]

/-- Pull a finite lower-bound witness through the image of a function. -/
theorem imageWitness {A B : Type} (le : B → B → Prop)
    (f : A → B) (S : A → Prop)
    (h : FiniteLB le (fun y => ∃ x, S x ∧ f x = y)) :
    ∃ xs : List A, (∀ x, x ∈ xs → S x) ∧
      ∀ z, (∀ x, x ∈ xs → le z (f x)) → ∀ x, S x → le z (f x) := by
  obtain ⟨ys, hys, hy⟩ := h
  obtain ⟨xs, hxs, hmap⟩ := finitePreimages f S ys hys
  refine ⟨xs, hxs, ?_⟩
  intro z hz x hx
  apply hy z _ (f x) ⟨x, hx, rfl⟩
  intro y hmem
  rw [← hmap] at hmem
  obtain ⟨a, ha, rfl⟩ := List.mem_map.mp hmem
  exact hz a ha

/-- Combine witness lists at finitely many levels. The existential witnesses
    are eliminated one at a time in a proof of an existential proposition. -/
theorem combineLevels {A B : Type} (le : B → B → Prop)
    (level : Nat → A → B) (S : A → Prop) (M : Nat)
    (h : ∀ k, k < M → FiniteLB le (fun y => ∃ x, S x ∧ level k x = y)) :
    ∃ xs : List A, (∀ x, x ∈ xs → S x) ∧
      ∀ k, k < M → ∀ z, (∀ x, x ∈ xs → le z (level k x)) →
        ∀ x, S x → le z (level k x) := by
  induction M with
  | zero =>
    refine ⟨[], by simp, ?_⟩
    intro k hk
    exact False.elim (Nat.not_lt_zero k hk)
  | succ M ih =>
    obtain ⟨xs, hs, hxs⟩ := ih (fun k hk => h k (Nat.lt_succ_of_lt hk))
    obtain ⟨ys, ht, hys⟩ := imageWitness le (level M) S (h M (Nat.lt_succ_self M))
    refine ⟨xs ++ ys, ?_, ?_⟩
    · intro x hx
      rcases List.mem_append.mp hx with hx | hx
      · exact hs x hx
      · exact ht x hx
    · intro k hk z hz x hx
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hk) with hk | rfl
      · exact hxs k hk z (fun y hy => hz y (List.mem_append_left ys hy)) x hx
      · exact hys z (fun y hy => hz y (List.mem_append_right xs hy)) x hx

/-- Finite lower-bound witnesses lift from Boolean levels to bounded-height
    nonnegative simple functions. Levels are indexed from 0, so level k is
    the Boolean cell on which a function is at least k+1. The input A may
    be any type carrying these comparison data; it is not assumed finite. -/
theorem boundedLevelWitness {A B : Type} (ale : A → A → Prop)
    (ble : B → B → Prop) (bot : B) (level : Nat → A → B)
    (bottom : ∀ b, ble bot b)
    (trans : ∀ a b c, ble a b → ble b c → ble a c)
    (order : ∀ a b, ale a b ↔ ∀ k, ble (level k a) (level k b))
    (S : A → Prop) (g0 : A) (hg0 : S g0) (M : Nat)
    (bound : ∀ k, M ≤ k → level k g0 = bot)
    (finite : ∀ T : B → Prop, FiniteLB ble T) :
    ∃ ws : List A, ws ≠ [] ∧ (∀ x, x ∈ ws → S x) ∧
      ∀ z, (∀ x, x ∈ ws → ale z x) → ∀ x, S x → ale z x := by
  obtain ⟨xs, hs, hxs⟩ := combineLevels ble level S M
    (fun k _ => finite (fun y => ∃ x, S x ∧ level k x = y))
  refine ⟨g0 :: xs, by simp, ?_, ?_⟩
  · intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hg0
    · exact hs x hx
  · intro z hz x hx
    apply (order z x).2
    intro k
    rcases Nat.lt_or_ge k M with hk | hk
    · exact hxs k hk (level k z)
        (fun y hy => (order z y).1 (hz y (by simp [hy])) k) x hx
    · have hzg : ble (level k z) (level k g0) :=
        (order z g0).1 (hz g0 (by simp)) k
      rw [bound k hk] at hzg
      exact trans _ _ _ hzg (bottom _)

/-- Any finite lower-bound witness plus an actual finite meet gives the
    greatest lower bound of the entire subset. -/
theorem promoteMeet {A : Type} (le : A → A → Prop) (S : A → Prop)
    (ws : List A) (hin : ∀ x, x ∈ ws → S x)
    (hcover : ∀ z, (∀ x, x ∈ ws → le z x) → ∀ x, S x → le z x)
    (m : A) (lower : ∀ x, x ∈ ws → le m x)
    (greatest : ∀ z, (∀ x, x ∈ ws → le z x) → le z m) :
    (∀ x, S x → le m x) ∧ (∀ z, (∀ x, S x → le z x) → le z m) := by
  refine ⟨hcover m lower, ?_⟩
  intro z hz
  exact greatest z (fun x hx => hz x (hin x hx))

/-- If every nonempty finite list has its infimum, the bounded-level witness
    theorem produces the global infimum attained by a nonempty finite list. -/
theorem boundedLevelMeet {A B : Type} (ale : A → A → Prop)
    (ble : B → B → Prop) (bot : B) (level : Nat → A → B)
    (bottom : ∀ b, ble bot b)
    (trans : ∀ a b c, ble a b → ble b c → ble a c)
    (order : ∀ a b, ale a b ↔ ∀ k, ble (level k a) (level k b))
    (S : A → Prop) (g0 : A) (hg0 : S g0) (M : Nat)
    (bound : ∀ k, M ≤ k → level k g0 = bot)
    (finite : ∀ T : B → Prop, FiniteLB ble T)
    (finiteMeet : ∀ ws : List A, ws ≠ [] →
      ∃ m, (∀ x, x ∈ ws → ale m x) ∧
        (∀ z, (∀ x, x ∈ ws → ale z x) → ale z m)) :
    ∃ (ws : List A) (m : A), ws ≠ [] ∧ (∀ x, x ∈ ws → S x) ∧
      (∀ x, x ∈ ws → ale m x) ∧
      (∀ z, (∀ x, x ∈ ws → ale z x) → ale z m) ∧
      (∀ x, S x → ale m x) ∧ (∀ z, (∀ x, S x → ale z x) → ale z m) := by
  obtain ⟨ws, hn, hin, hc⟩ := boundedLevelWitness ale ble bot level
    bottom trans order S g0 hg0 M bound finite
  obtain ⟨m, hm, hmax⟩ := finiteMeet ws hn
  obtain ⟨hl, hg⟩ := promoteMeet ale S ws hin hc m hm hmax
  exact ⟨ws, m, hn, hin, hm, hmax, hl, hg⟩

/-- The nonzero elements of an ideal are closed under finite realized meets
    of their values if they are closed under binary realized meets. This
    abstracts the rational-scalar cancellation argument in the manuscript. -/
theorem finiteIdealMeet {R V : Type} (le : V → V → Prop)
    (v : R → V) (good : R → Prop)
    (combine : ∀ x y, good x → good y → ∃ d, good d ∧
      ∀ z, le z (v d) ↔ le z (v x) ∧ le z (v y))
    (ws : List R) (hne : ws ≠ []) (hin : ∀ x, x ∈ ws → good x) :
    ∃ d, good d ∧ ∀ z, le z (v d) ↔ ∀ x, x ∈ ws → le z (v x) := by
  induction ws with
  | nil => exact False.elim (hne rfl)
  | cons x xs ih =>
    have hx : good x := hin x (by simp)
    cases xs with
    | nil =>
      refine ⟨x, hx, ?_⟩
      intro z
      simp
    | cons y ys =>
      obtain ⟨e, he, hmeet⟩ := ih (by simp) (fun u hu => hin u (by simp [hu]))
      obtain ⟨d, hd, hdv⟩ := combine x e hx he
      refine ⟨d, hd, ?_⟩
      intro z
      rw [hdv, hmeet]
      constructor
      · intro h u hu
        simp only [List.mem_cons] at hu
        rcases hu with rfl | hu
        · exact h.1
        · exact h.2 u (by simp [hu])
      · intro h
        exact ⟨h x (by simp), fun u hu => h u (by simp [hu])⟩

/-- Principal nonzero ideal conclusion from finite lower-bound witnesses
    and binary realization. The entire statement is about arbitrary types,
    so no finite-domain enumeration is concealed in the formalization. -/
theorem principalNonzeroIdeal {R V : Type} (le : V → V → Prop)
    (v : R → V) (nz I : R → Prop) (dvd : R → R → Prop)
    (refl : ∀ z, le z z)
    (valueDvd : ∀ x y, nz x → nz y → (dvd x y ↔ le (v x) (v y)))
    (closed : ∀ x y, I x → dvd x y → I y)
    (combine : ∀ x y, (I x ∧ nz x) → (I y ∧ nz y) →
      ∃ d, (I d ∧ nz d) ∧ ∀ z, le z (v d) ↔ le z (v x) ∧ le z (v y))
    (x0 : R) (hx0 : I x0 ∧ nz x0)
    (finite : FiniteLB le (fun y => ∃ x, (I x ∧ nz x) ∧ v x = y)) :
    ∃ d, I d ∧ nz d ∧ ∀ y, nz y → (I y ↔ dvd d y) := by
  obtain ⟨xs, hs, hcov⟩ := imageWitness le v (fun x => I x ∧ nz x) finite
  have hin : ∀ x, x ∈ x0 :: xs → I x ∧ nz x := by
    intro x hx
    simp only [List.mem_cons] at hx
    rcases hx with rfl | hx
    · exact hx0
    · exact hs x hx
  obtain ⟨d, hd, hmeet⟩ := finiteIdealMeet le v (fun x => I x ∧ nz x)
    combine (x0 :: xs) (by simp) hin
  refine ⟨d, hd.1, hd.2, ?_⟩
  intro y hy
  constructor
  · intro hIy
    apply (valueDvd d y hd.2 hy).2
    apply hcov (v d) _ y ⟨hIy, hy⟩
    intro x hx
    exact (hmeet (v d)).1 (refl _) x (by simp [hx])
  · intro hdy
    exact closed d y hd.1 hdy

#print axioms finitePreimages
#print axioms imageWitness
#print axioms combineLevels
#print axioms boundedLevelWitness
#print axioms promoteMeet
#print axioms boundedLevelMeet
#print axioms finiteIdealMeet
#print axioms principalNonzeroIdeal

end PIDFiniteWitness91
