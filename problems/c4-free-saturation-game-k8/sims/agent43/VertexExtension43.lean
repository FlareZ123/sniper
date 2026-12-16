import Std

namespace P3744Agent43

universe u
variable {V : Type u}

-- A graph is represented by its undirected loop-free adjacency relation.
def Symmetric (A : V → V → Prop) : Prop := ∀ a b, A a b → A b a
def Loopless (A : V → V → Prop) : Prop := ∀ a, ¬ A a a

-- All six inequalities are explicit: this is a non-induced ordinary C4.
def LiteralFree (A : V → V → Prop) : Prop :=
  ∀ a b c d, a ≠ b → a ≠ c → a ≠ d → b ≠ c → b ≠ d → c ≠ d →
    A a b → A b c → A c d → A d a → False

def UniqueCommon (A : V → V → Prop) : Prop :=
  ∀ a c b d, a ≠ c → A a b → A c b → A a d → A c d → b = d

theorem literal_iff_common (A : V → V → Prop) (hs : Symmetric A) (hl : Loopless A) :
    LiteralFree A ↔ UniqueCommon A := by
  constructor
  · intro h a c b d hac hab hcb had hcd
    by_cases hbd : b = d
    · exact hbd
    ·
      have habne : a ≠ b := by intro e; subst b; exact hl a hab
      have hadne : a ≠ d := by intro e; subst d; exact hl a had
      have hbcne : b ≠ c := by intro e; subst b; exact hl c hcb
      have hcdne : c ≠ d := by intro e; subst d; exact hl c hcd
      exact False.elim (h a b c d habne hac hadne hbcne hbd hcdne hab (hs c b hcb) hcd (hs a d had))
  · intro h a b c d _ hac _ _ hbd _ hab hbc hcd hda
    exact hbd (h a c b d hac hab (hs b c hbc) (hs d a hda) hcd)

-- Add a fresh vertex (none) whose neighborhood in the old vertex set is S.
def extend (A : V → V → Prop) (S : V → Prop) : Option V → Option V → Prop
  | none, none => False
  | none, some b => S b
  | some a, none => S a
  | some a, some b => A a b

def Admissible (A : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ a b, a ≠ b → S a → S b → ∀ w, A a w → A b w → False

theorem extend_symmetric (A : V → V → Prop) (S : V → Prop) (hs : Symmetric A) :
    Symmetric (extend A S) := by
  intro a b h
  cases a <;> cases b <;> simp [extend] at *
  all_goals first | exact h | exact hs _ _ h

theorem extend_loopless (A : V → V → Prop) (S : V → Prop) (hl : Loopless A) :
    Loopless (extend A S) := by
  intro a
  cases a <;> simp [extend]
  exact hl _

theorem common_extension (A : V → V → Prop) (S : V → Prop) (hs : Symmetric A) :
    UniqueCommon (extend A S) ↔ UniqueCommon A ∧ Admissible A S := by
  constructor
  · intro h
    constructor
    · intro a c b d hac hab hcb had hcd
      have he := h (some a) (some c) (some b) (some d) (by simpa) hab hcb had hcd
      exact Option.some.inj he
    · intro a b hab ha hb w haw hbw
      have he := h (some a) (some b) none (some w) (by simpa) ha hb haw hbw
      cases he
  · rintro ⟨h, hS⟩ a c b d hac hab hcb had hcd
    cases a <;> cases c <;> cases b <;> cases d <;> simp [extend] at *
    all_goals grind [Admissible, UniqueCommon, Symmetric]

theorem literal_extension (A : V → V → Prop) (S : V → Prop)
    (hs : Symmetric A) (hl : Loopless A) :
    LiteralFree (extend A S) ↔ LiteralFree A ∧ Admissible A S := by
  rw [literal_iff_common _ (extend_symmetric A S hs) (extend_loopless A S hl),
    literal_iff_common A hs hl, common_extension A S hs]

#print axioms literal_iff_common
#print axioms common_extension
#print axioms literal_extension

end P3744Agent43
