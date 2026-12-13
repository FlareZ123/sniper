import Std

namespace ClawGeneral80

-- A partial colouring is valid when every active vertex has an active
-- opposite-colour neighbour, and every required vertex has a same-colour one.
def Valid {V : Type} (adj : V → V → Prop) (required active : V → Prop)
    (colour : V → Bool) : Prop :=
  ∀ v, active v →
    (∃ w, active w ∧ adj v w ∧ colour w ≠ colour v) ∧
    (required v → ∃ w, active w ∧ adj v w ∧ colour w = colour v)

structure Triangle {V : Type} (adj : V → V → Prop) where
  a : V
  b : V
  c : V
  ab : a ≠ b
  ac : a ≠ c
  bc : b ≠ c
  eab : adj a b
  eba : adj b a
  eac : adj a c
  eca : adj c a
  ebc : adj b c
  ecb : adj c b

def Triangle.mem {V : Type} {adj : V → V → Prop} (T : Triangle adj) (v : V) : Prop :=
  v = T.a ∨ v = T.b ∨ v = T.c

def paint {V : Type} [DecidableEq V] {adj : V → V → Prop}
    (T : Triangle adj) (s : Bool) (old : V → Bool) (v : V) : Bool :=
  if v = T.a then s else if v = T.b ∨ v = T.c then !s else old v

def more {V : Type} {adj : V → V → Prop}
    (active : V → Prop) (T : Triangle adj) (v : V) : Prop := active v ∨ T.mem v

theorem paint_a {V : Type} [DecidableEq V] {adj : V → V → Prop} (T : Triangle adj)
    (s : Bool) (old : V → Bool) : paint T s old T.a = s := by simp [paint]
theorem paint_b {V : Type} [DecidableEq V] {adj : V → V → Prop} (T : Triangle adj)
    (s : Bool) (old : V → Bool) : paint T s old T.b = !s := by simp [paint, Ne.symm T.ab]
theorem paint_c {V : Type} [DecidableEq V] {adj : V → V → Prop} (T : Triangle adj)
    (s : Bool) (old : V → Bool) : paint T s old T.c = !s := by simp [paint, Ne.symm T.ac]

theorem paint_old {V : Type} [DecidableEq V] {adj : V → V → Prop} (T : Triangle adj)
    (s : Bool) (old : V → Bool) {v : V} (h : ¬ T.mem v) : paint T s old v = old v := by
  simp [Triangle.mem] at h
  simp [paint, h.1, h.2.1, h.2.2]

theorem bool_flip_ne (s : Bool) : (!s) ≠ s := by cases s <;> decide

theorem extend_triangle {V : Type} [DecidableEq V] {adj : V → V → Prop}
    {required active : V → Prop} {old : V → Bool}
    (T : Triangle adj) (good : Valid adj required active old)
    (fresh : ∀ v, active v → ¬ T.mem v)
    (s : Bool)
    (minority : required T.a → ∃ x, active x ∧ adj T.a x ∧ old x = s) :
    Valid adj required (more active T) (paint T s old) := by
  intro v hv
  rcases hv with hv | hv
  · obtain ⟨⟨w, hw, he, hc⟩, hs⟩ := good v hv
    constructor
    · exact ⟨w, Or.inl hw, he, by simpa [paint_old T s old (fresh v hv), paint_old T s old (fresh w hw)] using hc⟩
    · intro hr
      obtain ⟨u, hu, heu, hcu⟩ := hs hr
      exact ⟨u, Or.inl hu, heu, by simpa [paint_old T s old (fresh v hv), paint_old T s old (fresh u hu)] using hcu⟩
  · rcases hv with ha | hb | hc
    · subst v
      constructor
      · exact ⟨T.b, Or.inr (Or.inr (Or.inl rfl)), T.eab, by rw [paint_a, paint_b]; exact bool_flip_ne s⟩
      · intro hr
        obtain ⟨x, hx, ex, cx⟩ := minority hr
        exact ⟨x, Or.inl hx, ex, by rw [paint_a, paint_old T s old (fresh x hx), cx]⟩
    · subst v
      constructor
      · exact ⟨T.a, Or.inr (Or.inl rfl), T.eba, by rw [paint_a, paint_b]; exact Ne.symm (bool_flip_ne s)⟩
      · intro _
        exact ⟨T.c, Or.inr (Or.inr (Or.inr rfl)), T.ebc, by rw [paint_b, paint_c]⟩
    · subst v
      constructor
      · exact ⟨T.a, Or.inr (Or.inl rfl), T.eca, by rw [paint_a, paint_c]; exact Ne.symm (bool_flip_ne s)⟩
      · intro _
        exact ⟨T.b, Or.inr (Or.inr (Or.inl rfl)), T.ecb, by rw [paint_b, paint_c]⟩

-- The arbitrary-degree direct-edge root consists of two disjoint triangles
-- whose distinguished vertices are adjacent. All six vertices have both
-- colours in their neighbourhoods, independently of any other edges.
theorem root_pair {V : Type} [DecidableEq V] {adj : V → V → Prop}
    (T U : Triangle adj) (disj : ∀ v, T.mem v → ¬ U.mem v)
    (edge : adj T.a U.a) (reverse : adj U.a T.a) (s : Bool) :
    Valid adj (fun _ => True) (fun v => T.mem v ∨ U.mem v)
      (paint U s (paint T s (fun _ => false))) := by
  let old := paint T s (fun _ => false)
  have tA : paint U s old T.a = s := by
    rw [paint_old U s old (disj T.a (Or.inl rfl))]; exact paint_a T s _
  have tB : paint U s old T.b = !s := by
    rw [paint_old U s old (disj T.b (Or.inr (Or.inl rfl)))]; exact paint_b T s _
  have tC : paint U s old T.c = !s := by
    rw [paint_old U s old (disj T.c (Or.inr (Or.inr rfl)))]; exact paint_c T s _
  have uA := paint_a U s old
  have uB := paint_b U s old
  have uC := paint_c U s old
  change Valid adj (fun _ => True) (fun v => T.mem v ∨ U.mem v) (paint U s old)
  intro v hv
  rcases hv with ht | hu
  · rcases ht with ha | hb | hc
    · subst v
      exact ⟨⟨T.b, Or.inl (Or.inr (Or.inl rfl)), T.eab, by rw [tA, tB]; exact bool_flip_ne s⟩,
        fun _ => ⟨U.a, Or.inr (Or.inl rfl), edge, by rw [tA, uA]⟩⟩
    · subst v
      exact ⟨⟨T.a, Or.inl (Or.inl rfl), T.eba, by rw [tA, tB]; exact Ne.symm (bool_flip_ne s)⟩,
        fun _ => ⟨T.c, Or.inl (Or.inr (Or.inr rfl)), T.ebc, by rw [tB, tC]⟩⟩
    · subst v
      exact ⟨⟨T.a, Or.inl (Or.inl rfl), T.eca, by rw [tA, tC]; exact Ne.symm (bool_flip_ne s)⟩,
        fun _ => ⟨T.b, Or.inl (Or.inr (Or.inl rfl)), T.ecb, by rw [tB, tC]⟩⟩
  · rcases hu with ha | hb | hc
    · subst v
      exact ⟨⟨U.b, Or.inr (Or.inr (Or.inl rfl)), U.eab, by rw [uA, uB]; exact bool_flip_ne s⟩,
        fun _ => ⟨T.a, Or.inl (Or.inl rfl), reverse, by rw [uA, tA]⟩⟩
    · subst v
      exact ⟨⟨U.a, Or.inr (Or.inl rfl), U.eba, by rw [uA, uB]; exact Ne.symm (bool_flip_ne s)⟩,
        fun _ => ⟨U.c, Or.inr (Or.inr (Or.inr rfl)), U.ebc, by rw [uB, uC]⟩⟩
    · subst v
      exact ⟨⟨U.a, Or.inr (Or.inl rfl), U.eca, by rw [uA, uC]; exact Ne.symm (bool_flip_ne s)⟩,
        fun _ => ⟨U.b, Or.inr (Or.inr (Or.inl rfl)), U.ecb, by rw [uB, uC]⟩⟩

#print axioms paint_a
#print axioms paint_b
#print axioms paint_c
#print axioms paint_old
#print axioms bool_flip_ne
#print axioms extend_triangle
#print axioms root_pair

end ClawGeneral80
