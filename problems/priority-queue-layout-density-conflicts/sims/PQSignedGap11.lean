import Std
set_option warningAsError true

namespace PQSignedGap11

structure HEdge where
  low : Nat
  high : Nat
  lowColor : Fin 3
  highColor : Fin 3
  increasing : low < high
  proper : lowColor ≠ highColor

def Outside (es : List HEdge) (g : Nat) : Prop :=
  ∀ e ∈ es, g < e.low ∨ e.high < g

def Mono (es : List HEdge) (g : Nat) (p : Fin 3) : Prop :=
  ∀ e ∈ es, (e.low < g → e.lowColor = p) ∧
            (g < e.high → e.highColor = p)

/-- Two distinct complementary gaps contain at least one full edge interval
between them. Their monochromatic neighborhoods must have different colors. -/
theorem separated_mono_ne {es : List HEdge} {g g' : Nat} {p q : Fin 3}
    (hm : Mono es g p) (hm' : Mono es g' q)
    (hb : ∃ e ∈ es, g < e.low ∧ e.high < g') : p ≠ q := by
  obtain ⟨e, he, hl, hh⟩ := hb
  have h1 := (hm e he).2 (Nat.lt_trans hl e.increasing)
  have h2 := (hm' e he).1 (Nat.lt_trans e.increasing hh)
  intro hpq
  exact e.proper (h2.trans (hpq.symm.trans h1.symm))

/-- Every interval lies between two simultaneously monochromatic gaps.
Thus only the two extreme complementary gaps can have this property. -/
theorem two_mono_extreme {es : List HEdge} {g g' : Nat} {p q : Fin 3}
    (hg : g < g') (ho : Outside es g) (ho' : Outside es g')
    (hm : Mono es g p) (hm' : Mono es g' q)
    (hb : ∃ e ∈ es, g < e.low ∧ e.high < g') :
    ∀ e ∈ es, g < e.low ∧ e.high < g' := by
  have hneq := separated_mono_ne hm hm' hb
  intro e he
  constructor
  · rcases ho e he with hl | hh
    · exact hl
    · have h1 := (hm e he).1 (Nat.lt_trans e.increasing hh)
      have h2 := (hm' e he).1 (Nat.lt_trans (Nat.lt_trans e.increasing hh) hg)
      exact False.elim (hneq (h1.symm.trans h2))
  · rcases ho' e he with hl | hh
    · have h1 := (hm e he).2 (Nat.lt_trans (Nat.lt_trans hg hl) e.increasing)
      have h2 := (hm' e he).2 (Nat.lt_trans hl e.increasing)
      exact False.elim (hneq (h1.symm.trans h2))
    · exact hh

/-- Three distinct gaps with intervening intervals cannot all be mono. -/
theorem three_mono_impossible {es : List HEdge} {g₁ g₂ g₃ : Nat} {p q : Fin 3}
    (h12 : g₁ < g₂) (ho1 : Outside es g₁) (ho2 : Outside es g₂)
    (hm1 : Mono es g₁ p) (hm2 : Mono es g₂ q)
    (hb12 : ∃ e ∈ es, g₁ < e.low ∧ e.high < g₂)
    (hb23 : ∃ e ∈ es, g₂ < e.low ∧ e.high < g₃) : False := by
  obtain ⟨e, he, hl, _⟩ := hb23
  have hh := (two_mono_extreme h12 ho1 ho2 hm1 hm2 hb12 e he).2
  exact (Nat.not_lt_of_ge (Nat.le_of_lt (Nat.lt_trans hl e.increasing))) hh

/-- If two vertices with identical nonempty relevant neighborhoods receive
  different colors, all their common neighbors have the unique third color. -/
theorem mixed_same_neighbor {p q u v : Fin 3}
    (hpq : p ≠ q) (hup : u ≠ p) (huq : u ≠ q)
    (hvp : v ≠ p) (hvq : v ≠ q) : u = v := by
  apply Fin.ext
  have hp : p.val < 3 := p.isLt
  have hq : q.val < 3 := q.isLt
  have hu : u.val < 3 := u.isLt
  have hv : v.val < 3 := v.isLt
  have np : p.val ≠ q.val := fun h => hpq (Fin.ext h)
  have nup : u.val ≠ p.val := fun h => hup (Fin.ext h)
  have nuq : u.val ≠ q.val := fun h => huq (Fin.ext h)
  have nvp : v.val ≠ p.val := fun h => hvp (Fin.ext h)
  have nvq : v.val ≠ q.val := fun h => hvq (Fin.ext h)
  omega

/-- Pointwise inclusion-exclusion: one all-cell event and a family of mono
 events with at most two present, where the extreme-pair event is exactly
 the case of two present. Int avoids truncated subtraction. -/
theorem signed_union (a m e : Int)
    (ha : a = 0 ∨ a = 1) (hm : m = 0 ∨ m = 1 ∨ m = 2)
    (he : e = if m = 2 then 1 else 0) :
    a + m - a*m - e + a*e = if a = 1 ∨ m > 0 then 1 else 0 := by
  rcases ha with ha | ha <;> rcases hm with hm | hm | hm <;>
    subst a <;> subst m <;> simp_all

/-- The first bad prefix, if it exists, is unique. -/
theorem first_bad_unique {P : Nat → Prop} {a b : Nat}
    (ha : ¬ P a) (hb : ¬ P b)
    (ha' : ∀ i < a, P i) (hb' : ∀ i < b, P i) : a = b := by
  rcases Nat.lt_trichotomy a b with h | h | h
  · exact False.elim (ha (hb' a h))
  · exact h
  · exact False.elim (hb (ha' b h))

#print axioms separated_mono_ne
#print axioms two_mono_extreme
#print axioms three_mono_impossible
#print axioms mixed_same_neighbor
#print axioms signed_union
#print axioms first_bad_unique

end PQSignedGap11
