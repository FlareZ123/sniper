import Std

namespace PeriodBridge112

universe u v
variable {G : Type u} {Q : Type v}

def Sum (add : G → G → G) (A B : G → Prop) (x : G) : Prop :=
  ∃ a b, A a ∧ B b ∧ add a b = x

def Period (add : G → G → G) (A : G → Prop) (t : G) : Prop :=
  ∀ x, A (add t x) ↔ A x

-- A period of one Minkowski summand persists in their sum.
theorem sum_period_left (add : G → G → G) (neg : G → G)
    (assoc : ∀ a b c, add (add a b) c = add a (add b c))
    (invShift : ∀ t x, add t (add (neg t) x) = x)
    (injShift : ∀ t x y, add t x = add t y → x = y)
    (A B : G → Prop) (t : G) (h : Period add A t) : Period add (Sum add A B) t := by
  intro x
  constructor
  · rintro ⟨a,b,ha,hb,hs⟩
    refine ⟨add (neg t) a,b, ?_,hb, ?_⟩
    · exact (h _).mp (by rwa [invShift])
    · apply injShift t
      rw [← assoc, invShift, hs]
  · rintro ⟨a,b,ha,hb,hs⟩
    refine ⟨add t a,b,(h a).mpr ha,hb,?_⟩
    rw [assoc,hs]

def Image (π : G → Q) (A : G → Prop) (y : Q) : Prop :=
  ∃ x, A x ∧ π x = y

theorem fiber_membership (π : G → Q) (A : G → Prop)
    (sat : ∀ a b, π a = π b → A a → A b) (x : G) :
    A x ↔ Image π A (π x) := by
  constructor
  · intro hx; exact ⟨x,hx,rfl⟩
  · rintro ⟨a,ha,he⟩; exact sat a x he ha

-- Quotient-kernel translation preserves membership; hence entire fibers are present.
theorem kernel_saturation (add : G → G → G) (π : G → Q) (zero : Q) (A : G → Prop)
    (transitive : ∀ a b, π a = π b → ∃ k, π k = zero ∧ add k a = b)
    (hk : ∀ k, π k = zero → Period add A k) :
    ∀ a b, π a = π b → A a → A b := by
  intro a b hab ha
  obtain ⟨k,hk0,hk1⟩ := transitive a b hab
  rw [← hk1]
  exact (hk k hk0 a).mpr ha

-- Periods in the quotient of a kernel-saturated set lift exactly.
theorem quotient_period_lift (addG : G → G → G) (addQ : Q → Q → Q)
    (π : G → Q) (map_add : ∀ a b, π (addG a b) = addQ (π a) (π b))
    (A : G → Prop) (sat : ∀ a b, π a = π b → A a → A b)
    (t : G) (h : Period addQ (Image π A) (π t)) : Period addG A t := by
  intro x
  calc
    A (addG t x) ↔ Image π A (π (addG t x)) := fiber_membership π A sat _
    _ ↔ Image π A (addQ (π t) (π x)) := by rw [map_add]
    _ ↔ Image π A (π x) := h (π x)
    _ ↔ A x := (fiber_membership π A sat x).symm

#print axioms sum_period_left
#print axioms fiber_membership
#print axioms kernel_saturation
#print axioms quotient_period_lift
end PeriodBridge112
