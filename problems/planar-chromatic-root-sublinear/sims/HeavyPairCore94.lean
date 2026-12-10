import Std

namespace HeavyPairCore94

abbrev Rel (V : Type) := V → V → Prop
abbrev VertSet (V : Type) := V → Prop

/-- Finite walk, every vertex lying in the indicated vertex set. -/
inductive Reach {V : Type} (E : Rel V) (P : VertSet V) : V → V → Prop where
  | refl {a : V} : P a → Reach E P a a
  | step {a b c : V} : P a → E a b → Reach E P b c → Reach E P a c

variable {V U : Type} {E : Rel V} {P Q W : VertSet V}

theorem reach_source {a b : V} (h : Reach E P a b) : P a := by
  cases h with
  | refl h => exact h
  | step h _ _ => exact h

theorem reach_target {a b : V} (h : Reach E P a b) : P b := by
  induction h with
  | refl h => exact h
  | step _ _ _ ih => exact ih

theorem reach_mono {a b : V} (h : Reach E P a b) (hp : ∀ v, P v → Q v) : Reach E Q a b := by
  induction h with
  | refl ha => exact .refl (hp _ ha)
  | step ha e _ ih => exact .step (hp _ ha) e ih

theorem reach_trans {a b c : V} (h₁ : Reach E P a b) (h₂ : Reach E P b c) : Reach E P a c := by
  induction h₁ with
  | refl _ => exact h₂
  | step ha e _ ih => exact .step ha e (ih h₂)

theorem reach_symm {a b : V} (h : Reach E P a b) (hs : ∀ a b, E a b → E b a) : Reach E P b a := by
  induction h with
  | refl h => exact .refl h
  | step ha e ht ih =>
    exact reach_trans ih (.step (reach_source ht) (hs _ _ e) (.refl ha))

/-- First entry into W along a walk yields an outside boundary vertex,
    reachable through only outside vertices. No finiteness assumption. -/
theorem first_exit {a b : V} (h : Reach E P a b) (ha : ¬ W a) (hb : W b) :
    ∃ z w, ¬ W z ∧ W w ∧ E z w ∧ P z ∧ P w ∧
      Reach E (fun u => P u ∧ ¬ W u) a z := by
  induction h with
  | refl _ => exact False.elim (ha hb)
  | @step a b c hpa e hbc ih =>
    by_cases hw : W b
    · exact ⟨a,b,ha,hw,e,hpa,reach_source hbc,.refl ⟨hpa,ha⟩⟩
    · obtain ⟨z,w,hz,hw',ezw,hpz,hpw,hpath⟩ := ih hw hb
      exact ⟨z,w,hz,hw',ezw,hpz,hpw,.step ⟨hpa,ha⟩ e hpath⟩

/-- Quotient relation under an arbitrary grouping. Ordinary edges whose
    endpoints map to one group become loops and are discarded. -/
def quotientRel (E : Rel V) (φ : V → U) (x y : U) : Prop :=
  x ≠ y ∧ ∃ a b, φ a = x ∧ φ b = y ∧ E a b

theorem quotient_symm (φ : V → U) (hs : ∀ a b, E a b → E b a) :
    ∀ x y, quotientRel E φ x y → quotientRel E φ y x := by
  intro x y h
  obtain ⟨hne,a,b,ha,hb,e⟩ := h
  exact ⟨Ne.symm hne,b,a,hb,ha,hs a b e⟩

theorem map_walk (φ : V → U) (P' : VertSet U) {a b : V}
    (h : Reach E P a b) (hp : ∀ v, P v → P' (φ v)) :
    Reach (quotientRel E φ) P' (φ a) (φ b) := by
  induction h with
  | refl ha => exact .refl (hp _ ha)
  | @step a b c ha e _ ih =>
    by_cases he : φ a = φ b
    · rw [he]; exact ih
    · exact .step (hp a ha) ⟨he,a,b,rfl,rfl,e⟩ ih

theorem quotient_connected (φ : V → U) (hs : ∀ u, ∃ v, φ v = u)
    (hc : ∀ a b, Reach E (fun _ => True) a b) :
    ∀ x y, Reach (quotientRel E φ) (fun _ => True) x y := by
  intro x y
  obtain ⟨a,ha⟩ := hs x
  obtain ⟨b,hb⟩ := hs y
  simpa [ha,hb] using map_walk φ (fun _ => True) (hc a b) (fun _ _ => True.intro)

/-- A singleton quotient group cannot become a cut vertex when the
    original graph remains connected on deleting that vertex. -/
theorem singleton_not_cut (φ : V → U) (hs : ∀ u, ∃ v, φ v = u)
    (u : U) (v : V) (hf : ∀ w, φ w = u ↔ w = v)
    (hc : ∀ a b, a ≠ v → b ≠ v → Reach E (fun w => w ≠ v) a b) :
    ∀ x y, x ≠ u → y ≠ u → Reach (quotientRel E φ) (fun w => w ≠ u) x y := by
  intro x y hx hy
  obtain ⟨a,ha⟩ := hs x
  obtain ⟨b,hb⟩ := hs y
  have hav : a ≠ v := by
    intro h; exact hx (ha.symm.trans ((hf a).mpr h))
  have hbv : b ≠ v := by
    intro h; exact hy (hb.symm.trans ((hf b).mpr h))
  have hmap : ∀ w, w ≠ v → φ w ≠ u := by
    intro w hw he; exact hw ((hf w).mp he)
  simpa [ha,hb] using map_walk φ (fun w => w ≠ u) (hc a b hav hbv) hmap

/-- Saturation by (i) adjacent heavy groups and (ii) ears having at least
    two distinct outside vertices. Ear endpoints in W may be equal.
    `hNoEar` forbids an outside path between distinct boundary vertices;
    removing repeated vertices gives the usual simple open/closed ear. -/
theorem saturation {Heavy : VertSet V}
    (hSym : ∀ a b, E a b → E b a)
    (hW : ∃ w, W w)
    (hConn : ∀ a b, Reach E (fun _ => True) a b)
    (hNoCut : ∀ z, ¬ Heavy z → ∀ a b, a ≠ z → b ≠ z → Reach E (fun u => u ≠ z) a b)
    (hNoHeavy : ∀ w z, W w → ¬ W z → E w z → ¬ Heavy z)
    (hNoEar : ∀ z z' w w', ¬ W z → ¬ W z' → z ≠ z' → W w → W w' →
      E z w → E z' w' → Reach E (fun u => ¬ W u) z z' → False) :
    ∀ a b, ¬ W a → ¬ W b → a ≠ b → ¬ E a b := by
  intro a b ha hb hab eab
  obtain ⟨w,hw⟩ := hW
  obtain ⟨z,w₀,hz,hw₀,ezw,_,_,hp⟩ := first_exit (hConn a w) ha hw
  have haz : Reach E (fun u => ¬ W u) a z := reach_mono hp (fun _ h => h.2)
  have hzh : ¬ Heavy z := hNoHeavy w₀ z hw₀ hz (hSym _ _ ezw)
  have hzW : w₀ ≠ z := by intro he; exact hz (he ▸ hw₀)
  have hex : ∃ x, ¬ W x ∧ x ≠ z ∧ Reach E (fun u => ¬ W u) z x := by
    by_cases he : a = z
    · subst a
      exact ⟨b,hb,Ne.symm hab,.step hz eab (.refl hb)⟩
    · exact ⟨a,ha,he,reach_symm haz hSym⟩
  obtain ⟨x,hx,hxz,hzx⟩ := hex
  obtain ⟨z',w',hz',hw',ez'w,hzne,_,hxz'⟩ := first_exit (hNoCut z hzh x w₀ hxz hzW) hx hw₀
  have hzz' := reach_trans hzx (reach_mono hxz' (fun _ h => h.2))
  exact hNoEar z z' w₀ w' hz hz' (Ne.symm hzne) hw₀ hw' ezw ez'w hzz'

/-- A saturated outside vertex cannot be heavy: connectivity gives a
    first boundary vertex, and saturation forces this to be itself. -/
theorem outside_light {Heavy : VertSet V}
    (hLoop : ∀ a, ¬ E a a)
    (hW : ∃ w, W w)
    (hConn : ∀ a b, Reach E (fun _ => True) a b)
    (hNoHeavy : ∀ w z, W w → ¬ W z → E z w → ¬ Heavy z)
    (hIndependent : ∀ a b, ¬ W a → ¬ W b → a ≠ b → ¬ E a b) :
    ∀ a, ¬ W a → ¬ Heavy a := by
  intro a ha
  obtain ⟨w,hw⟩ := hW
  have hp := hConn a w
  cases hp with
  | refl _ => exact False.elim (ha hw)
  | @step a b c _ e _ =>
    by_cases hb : W b
    · exact hNoHeavy b a hb ha e
    · by_cases he : a = b
      · subst b; exact False.elim (hLoop a e)
      · exact False.elim (hIndependent a b ha hb he e)

/-- The heavy-pair maximum degree bound from the planar edge count of
    the union of a vertex's ordinary neighborhood and heavy neighbors.
    Each ordinary edge contributes at most twice to the incidence count. -/
theorem heavy_degree_bound (T k D e : Nat)
    (h : T * D ≤ 2*e) (he : e ≤ 3*(k+D)) : (T-6)*D ≤ 6*k := by
  rw [Nat.mul_sub_right_distrib]
  omega

/-- Scaled exponent slack for a heavy group with a>=2. If gamma=p/q<1/2,
    then the extra group weight k^(gamma*a) is absorbed by the a-1
    cheaply encoded additional vertices, with slack at least 1-2gamma. -/
theorem group_exponent_slack (p q a : Nat) (h : 2*p < q) (ha : 2 ≤ a) :
    p*a+q-2*p < q*(a-1)+1 := by
  have hae : a = 2+(a-2) := by omega
  have hq : p ≤ q := by omega
  have hm := Nat.mul_le_mul_right (a-2) hq
  conv => lhs; rw [hae]
  have hd : a-1 = 1+(a-2) := by omega
  rw [hd]
  simp only [Nat.mul_add, Nat.mul_one]
  omega

#print axioms first_exit
#print axioms quotient_connected
#print axioms singleton_not_cut
#print axioms saturation
#print axioms outside_light
#print axioms heavy_degree_bound
#print axioms group_exponent_slack

end HeavyPairCore94
