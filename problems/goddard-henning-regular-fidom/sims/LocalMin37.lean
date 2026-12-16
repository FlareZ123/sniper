import Std
namespace LocalMin37
universe u
variable {V : Type u}
def Independent (E : V → V → Prop) (S : V → Prop) : Prop :=
  ∀ x y, S x → S y → ¬ E x y

def LocalMin (E : V → V → Prop) (rank : V → Nat) (x : V) : Prop :=
  ∀ y, E x y → rank x < rank y

def Earliest (E : V → V → Prop) (rank : V → Nat) (v x : V) : Prop :=
  E v x ∧ ∀ z, E v z → z ≠ x → rank x < rank z

def Success (E : V → V → Prop) (rank : V → Nat) (v x : V) : Prop :=
  Earliest E rank v x ∧ ∀ z, E x z → ¬ E v z → rank x < rank z

theorem local_min_independent (E : V → V → Prop)
    (symm : ∀ x y, E x y → E y x) (rank : V → Nat) :
    Independent E (LocalMin E rank) := by
  intro x y hx hy hxy
  exact Nat.lt_asymm (hx y hxy) (hy x (symm x y hxy))

theorem success_local_min (E : V → V → Prop) (loopless : ∀ x, ¬ E x x)
    (rank : V → Nat) (v x : V) (h : Success E rank v x) : LocalMin E rank x := by
  intro z hxz
  classical
  by_cases hvz : E v z
  · have hne : z ≠ x := by
      intro heq
      subst z
      exact loopless x hxz
    exact h.1.2 z hvz hne
  · exact h.2 z hxz hvz

theorem success_events_disjoint (E : V → V → Prop) (rank : V → Nat)
    (v x y : V) (hne : x ≠ y) (hx : Success E rank v x)
    (hy : Success E rank v y) : False := by
  exact Nat.lt_asymm (hx.1.2 y hy.1.1 (Ne.symm hne)) (hy.1.2 x hx.1.1 hne)

theorem extension_excludes (E : V → V → Prop) (rank : V → Nat)
    (M : V → Prop) (hInd : Independent E M)
    (hExt : ∀ x, LocalMin E rank x → M x) (v x : V)
    (h : Success E rank v x) (loopless : ∀ x, ¬ E x x) : ¬ M v := by
  intro hv
  exact hInd v x hv (hExt x (success_local_min E loopless rank v x h)) h.1.1

-- The strict-gap event: a blocker precedes the earliest neighbor x,
-- while a second neighbor y is a local minimum.
theorem strict_event_disjoint (E : V → V → Prop) (rank : V → Nat)
    (v x y b : V) (hEarliest : Earliest E rank v x)
    (hBlock : E x b) (hOutside : ¬ E v b) (hBefore : rank b < rank x)
    (hVy : E v y) (hYmin : LocalMin E rank y) :
    (∃ z, E v z ∧ LocalMin E rank z) ∧ ¬ ∃ z, Success E rank v z := by
  refine ⟨⟨y,hVy,hYmin⟩, ?_⟩
  rintro ⟨z,hz⟩
  classical
  by_cases heq : z = x
  · subst z
    exact Nat.lt_asymm hBefore (hz.2 b hBlock hOutside)
  · exact Nat.lt_asymm (hEarliest.2 z hz.1.1 heq) (hz.1.2 x hEarliest.1 (Ne.symm heq))

#print axioms local_min_independent
#print axioms success_local_min
#print axioms success_events_disjoint
#print axioms extension_excludes
#print axioms strict_event_disjoint
end LocalMin37
