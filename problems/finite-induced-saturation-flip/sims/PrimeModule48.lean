import Std

universe u v

namespace PrimeModule48

def Module {V : Type u} (adj : V → V → Prop) (M : V → Prop) : Prop :=
  ∀ ⦃x y z⦄, M x → M y → ¬ M z →
    (adj z x ↔ adj z y) ∧ (adj x z ↔ adj y z)

def Prime {H : Type u} (adj : H → H → Prop) : Prop :=
  ∀ S : H → Prop, Module adj S →
    (∃ a b, a ≠ b ∧ S a ∧ S b) → ∀ x, S x

def Copy {H : Type u} {V : Type v}
    (adjH : H → H → Prop) (adjV : V → V → Prop) (f : H → V) : Prop :=
  Function.Injective f ∧ ∀ a b, adjH a b ↔ adjV (f a) (f b)

def Flip {V : Type u} [DecidableEq V] (adj : V → V → Prop) (u v : V) (x y : V) : Prop :=
  if (x = u ∧ y = v) ∨ (x = v ∧ y = u) then ¬ adj x y else adj x y

def HFree {H : Type u} {V : Type v}
    (adjH : H → H → Prop) (adjV : V → V → Prop) : Prop :=
  ¬ ∃ f : H → V, Copy adjH adjV f

def ToggleSaturated {H : Type u} {V : Type v} [DecidableEq V]
    (adjH : H → H → Prop) (adjV : V → V → Prop) : Prop :=
  ∀ u v, u ≠ v →
    ∃ f : H → V, Function.Injective f ∧
      (∀ a b, adjH a b ↔ Flip adjV u v (f a) (f b)) ∧
      ∃ a b, f a = u ∧ f b = v

def HFreeOn {H : Type u} {V : Type v}
    (adjH : H → H → Prop) (adjV : V → V → Prop) (M : V → Prop) : Prop :=
  ¬ ∃ f : H → V, Copy adjH adjV f ∧ ∀ a, M (f a)

def ToggleSaturatedOn {H : Type u} {V : Type v} [DecidableEq V]
    (adjH : H → H → Prop) (adjV : V → V → Prop) (M : V → Prop) : Prop :=
  ∀ u v, M u → M v → u ≠ v →
    ∃ f : H → V, Function.Injective f ∧
      (∀ a b, adjH a b ↔ Flip adjV u v (f a) (f b)) ∧
      (∃ a b, f a = u ∧ f b = v) ∧ (∀ h, M (f h))


theorem flip_eq_of_outside {V : Type u} [DecidableEq V] (adj : V → V → Prop) (M : V → Prop)
    {u v x z : V} (hu : M u) (hv : M v) (hz : ¬ M z) :
    Flip adj u v z x ↔ adj z x := by
  unfold Flip
  have hnot : ¬ ((z = u ∧ x = v) ∨ (z = v ∧ x = u)) := by
    rintro (⟨hzu, _⟩ | ⟨hzv, _⟩)
    · subst z; exact hz hu
    · subst z; exact hz hv
  simp [hnot]

theorem flip_eq_of_inside_outside {V : Type u} [DecidableEq V] (adj : V → V → Prop) (M : V → Prop)
    {u v x z : V} (hu : M u) (hv : M v) (hz : ¬ M z) :
    Flip adj u v x z ↔ adj x z := by
  unfold Flip
  have hnot : ¬ ((x = u ∧ z = v) ∨ (x = v ∧ z = u)) := by
    rintro (⟨hzu, _⟩ | ⟨hzv, _⟩)
    · subst z; exact hz hv
    · subst z; exact hz hu
  simp [hnot]

theorem prime_contains_all_of_two {H : Type u} (adjH : H → H → Prop)
    (hprime : Prime adjH) {V : Type v} (adjV : V → V → Prop)
    (M : V → Prop) (hmodule : Module adjV M) (f : H → V)
    (hcopy : Function.Injective f ∧ ∀ a b, adjH a b ↔ adjV (f a) (f b))
    {a b : H} (hab : a ≠ b) (ha : M (f a)) (hb : M (f b)) :
    ∀ x, M (f x) := by
  apply hprime (fun x => M (f x))
  · intro x y z hx hy hz
    have hm := hmodule hx hy hz
    constructor
    · constructor
      · intro h
        exact (hcopy.2 z y).2 (hm.1.mp ((hcopy.2 z x).1 h))
      · intro h
        exact (hcopy.2 z x).2 (hm.1.mpr ((hcopy.2 z y).1 h))
    · constructor
      · intro h
        exact (hcopy.2 y z).2 (hm.2.mp ((hcopy.2 x z).1 h))
      · intro h
        exact (hcopy.2 x z).2 (hm.2.mpr ((hcopy.2 y z).1 h))
  · exact ⟨a, b, hab, ha, hb⟩

/-- A proper module of an H-induced-saturated graph is itself H-induced-saturated
    whenever H is prime. The theorem is stated on the module's induced vertex set. -/
theorem module_inherits_saturation {H : Type u} {V : Type v} [DecidableEq V]
    (adjH : H → H → Prop) (adjV : V → V → Prop)
    (hprime : Prime adjH) (hfree : HFree adjH adjV)
    (hsat : ToggleSaturated adjH adjV) (M : V → Prop)
    (hmodule : Module adjV M) :
    HFreeOn adjH adjV M ∧ ToggleSaturatedOn adjH adjV M := by
  constructor
  · intro hcopy
    exact hfree ⟨hcopy.choose, hcopy.choose_spec.1⟩
  · intro u v hu hv huv
    obtain ⟨f, hinj, hcopy, endpoints⟩ := hsat u v huv
    obtain ⟨a, b, hfa, hfb⟩ := endpoints
    have hab : a ≠ b := by
      intro h
      apply huv
      calc
        u = f a := hfa.symm
        _ = f b := congrArg f h
        _ = v := hfb
    have hmoduleFlip : Module (Flip adjV u v) M := by
      intro x y z hx hy hz
      have hm := hmodule hx hy hz
      have hzx := flip_eq_of_outside adjV M hu hv (x := x) hz
      have hxz := flip_eq_of_inside_outside adjV M hu hv (x := x) hz
      have hzy := flip_eq_of_outside adjV M hu hv (x := y) hz
      have hyz := flip_eq_of_inside_outside adjV M hu hv (x := y) hz
      exact ⟨(hzx.trans hm.1).trans hzy.symm, (hxz.trans hm.2).trans hyz.symm⟩
    have hall := prime_contains_all_of_two adjH hprime (Flip adjV u v) M hmoduleFlip f
      ⟨hinj, hcopy⟩ hab (by simpa [hfa] using hu) (by simpa [hfb] using hv)
    exact ⟨f, hinj, hcopy, ⟨a, b, hfa, hfb⟩, hall⟩

end PrimeModule48
