import Std

namespace GlobalMetric93

/-- Integer-scaled bounded pseudometric; the analytic argument uses real costs. -/
def Pseudo {V : Type} (d : V → V → Nat) : Prop :=
  (∀ x, d x x = 0) ∧ (∀ x y, d x y = d y x) ∧
  (∀ x y z, d x z ≤ d x y + d y z)

def localCost {V : Type} [DecidableEq V]
    (a : V → V → Nat) (M : Nat) (x y : V) (atom : Bool) : Nat :=
  if x = y then 0 else if atom then a x y else M

/-- The only required consistency is that two diagonal/atomic legs give an
    atomic (or diagonal) outer pair. In the measure proof it holds a.e. for
    each triple measure because the possible atom pairs are countable. -/
theorem atomic_triangle {V : Type} [DecidableEq V]
    (a : V → V → Nat) (M : Nat) (h : Pseudo a)
    (hcap : ∀ x y, a x y ≤ M) (x y z : V)
    (a12 a23 a13 : Bool)
    (hcomp : (x = y ∨ a12 = true) → (y = z ∨ a23 = true) →
      (x = z ∨ a13 = true)) :
    localCost a M x z a13 ≤ localCost a M x y a12 + localCost a M y z a23 := by
  have ht := h.2.2 x y z
  have hc := hcap x z
  by_cases hxz : x = z
  · simp [localCost, hxz]
  by_cases hxy : x = y
  · subst y
    cases a23 <;> cases a13 <;> simp [localCost, hxz] at * <;> omega
  by_cases hyz : y = z
  · subst z
    cases a12 <;> cases a13 <;> simp [localCost, hxy] at * <;> omega
  cases a12 <;> cases a23 <;> cases a13 <;>
    simp [localCost, hxy, hyz, hxz] at * <;> omega

/-- Keep the original metric on a core and set all other distinct-pair
    distances to the global cap. This supplies a Borel representative when
    the core is countable, even if the original metric was not Borel. -/
def coreExtend {V : Type} [DecidableEq V]
    (a : V → V → Nat) (M : Nat) (core : V → Bool) (x y : V) : Nat :=
  localCost a M x y (core x && core y)

theorem coreExtend_pseudo {V : Type} [DecidableEq V]
    (a : V → V → Nat) (M : Nat) (core : V → Bool)
    (ha : Pseudo a) (hc : ∀ x y, a x y ≤ M) : Pseudo (coreExtend a M core) := by
  refine ⟨?_, ?_, ?_⟩
  · intro x; simp [coreExtend, localCost]
  · intro x y
    by_cases hxy : x = y
    · subst y; rfl
    · have hyx : y ≠ x := Ne.symm hxy
      simp only [coreExtend, localCost, hxy, hyx, ite_false]
      rw [Bool.and_comm (core x) (core y), ha.2.1 x y]
  · intro x y z
    apply atomic_triangle a M ha hc
    intro h12 h23
    by_cases h : x = z
    · exact Or.inl h
    right
    rcases h12 with hxy | hxy
    · subst y
      rcases h23 with hyz | hyz
      · contradiction
      · exact hyz
    · rcases h23 with hyz | hyz
      · subst z; exact hxy
      · simp_all

/-- Half the unit gap is necessary when a diffuse unit-cost functional is
    zero on every point atom. The statement is in an integer scale. -/
theorem half_gap (M pointBound error : Nat)
    (hAtoms : pointBound ≤ error) (hDiffuse : M ≤ pointBound + error) :
    M ≤ 2 * error := by omega

def EventuallyLe (f : Nat → Int) (a : Int) : Prop :=
  ∃ N, ∀ n, N ≤ n → f n ≤ a

/-- Exact tail-order lemma used by the limsup triangle argument. -/
theorem eventual_add {f g h : Nat → Int} {a b : Int}
    (hle : ∀ n, h n ≤ f n + g n)
    (hf : EventuallyLe f a) (hg : EventuallyLe g b) : EventuallyLe h (a+b) := by
  obtain ⟨N, hN⟩ := hf
  obtain ⟨K, hK⟩ := hg
  refine ⟨max N K, ?_⟩
  intro n hn
  have h₁ := hN n (by omega)
  have h₂ := hK n (by omega)
  have h₃ := hle n
  omega

#print axioms atomic_triangle
#print axioms coreExtend_pseudo
#print axioms half_gap
#print axioms eventual_add
end GlobalMetric93
