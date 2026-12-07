import Std

namespace MarkedBlockWord

abbrev Counts := Nat → Nat
abbrev Word := List (Nat × Counts)

def zero : Counts := fun _ => 0
def off (Ch : Nat → Counts) (t : Nat) (R I : Counts) : Counts :=
  fun x => Ch t x - R x + I x
def incoming (R : Counts) (a : Nat) : Counts :=
  fun x => R x - (if x = a then 1 else 0)

/-- The outgoing clique multiset is determined by the current tree type,
    known incoming grafts, and the anonymous card's off-path children. -/
theorem group_unique {Ch : Nat → Counts} {t : Nat} {R S I : Counts}
    (hr : ∀ x, R x ≤ Ch t x) (hs : ∀ x, S x ≤ Ch t x)
    (h : off Ch t R I = off Ch t S I) : R = S := by
  funext x
  have hx := congrFun h x
  have h1 := hr x
  have h2 := hs x
  simp only [off] at hx
  omega

/-- A proper child subtree cannot have the type of its own parent.
    The continuing child is exactly the missing type in the next card
    multiset, even if the transferred group has repetitions. -/
theorem unique_deficit {R C : Counts} {a x : Nat}
    (ha : 0 < R a) (hc : C a = 0) :
    incoming R a x + C x < R x ↔ x = a := by
  by_cases h : x = a
  · subst x
    simp [incoming, hc]
    omega
  · simp [incoming, h]

/-- A valid word has a positive continuation multiplicity and uses only
    child-subtree types of the current type. -/
def valid (Ch : Nat → Counts) (t : Nat) : Word → Prop
  | [] => True
  | (a,R) :: w => (∀ x, R x ≤ Ch t x) ∧ 0 < R a ∧ valid Ch a w

def profiles (Ch : Nat → Counts) (t : Nat) (I : Counts) : Word → List Counts
  | [] => [off Ch t zero I]
  | (a,R) :: w => off Ch t R I :: profiles Ch a (incoming R a) w

def headGroup : Word → Counts
  | [] => zero
  | (_,R) :: _ => R

def first (Ch : Nat → Counts) (t : Nat) (I : Counts) (w : Word) : Counts :=
  off Ch t (headGroup w) I

theorem profile_head (Ch : Nat → Counts) (t : Nat) (I : Counts) (w : Word) :
    (profiles Ch t I w).head? = some (first Ch t I w) := by
  cases w with
  | nil => rfl
  | cons p w => cases p; rfl

theorem profiles_nonempty (Ch : Nat → Counts) (t : Nat) (I : Counts) (w : Word) :
    profiles Ch t I w ≠ [] := by
  cases w with
  | nil => simp [profiles]
  | cons p w => cases p; simp [profiles]

theorem first_deficit {Ch : Nat → Counts} (hself : ∀ t, Ch t t = 0)
    {a : Nat} {R : Counts} (ha : 0 < R a) (w : Word) (x : Nat) :
    first Ch a (incoming R a) w x < R x ↔ x = a := by
  let C : Counts := fun y => Ch a y - headGroup w y
  have hc : C a = 0 := by simp [C, hself]
  have h := @unique_deficit R C a x ha hc
  simpa [first, off, C, Nat.add_comm] using h

/-- Complete count-level uniqueness of the anonymous-card decoder. -/
theorem decoder_unique {Ch : Nat → Counts} (hself : ∀ t, Ch t t = 0)
    {t : Nat} {I : Counts} {w w' : Word}
    (h : valid Ch t w) (h' : valid Ch t w')
    (heq : profiles Ch t I w = profiles Ch t I w') : w = w' := by
  induction w generalizing t I w' with
  | nil =>
    cases w' with
    | nil => rfl
    | cons p w' =>
      rcases p with ⟨b,S⟩
      simp only [profiles, List.cons.injEq] at heq
      exact False.elim (profiles_nonempty Ch b (incoming S b) w' heq.2.symm)
  | cons p w ih =>
    rcases p with ⟨a,R⟩
    cases w' with
    | nil =>
      simp only [profiles, List.cons.injEq] at heq
      exact False.elim (profiles_nonempty Ch a (incoming R a) w heq.2)
    | cons p' w' =>
      rcases p' with ⟨b,S⟩
      simp only [valid] at h h'
      simp only [profiles, List.cons.injEq] at heq
      obtain ⟨hr,ha,hv⟩ := h
      obtain ⟨hs,hb,hv'⟩ := h'
      have hR : R = S := group_unique hr hs heq.1
      subst S
      have hh := congrArg List.head? heq.2
      simp only [profile_head, Option.some.injEq] at hh
      have h1 := (first_deficit hself ha w a).2 rfl
      rw [hh] at h1
      have hab := (first_deficit hself hb w' a).1 h1
      subst b
      have hw := ih hv hv' heq.2
      simp [hw]

/-- Positive type multiplicity allows exact group-count recovery from
    the corresponding child-word count. -/
theorem group_count_unique {s m m' : Nat} (hs : 0 < s)
    (h : m * s = m' * s) : m = m' := by
  exact Nat.eq_of_mul_eq_mul_right hs h

#print axioms group_unique
#print axioms unique_deficit
#print axioms profile_head
#print axioms profiles_nonempty
#print axioms first_deficit
#print axioms decoder_unique
#print axioms group_count_unique

end MarkedBlockWord
