import Std

namespace PQTwoWeightAgent5

variable {V : Type}

abbrev Rel (V : Type) := V → V → Prop

def Sym (E : Rel V) : Prop := ∀ ⦃u v⦄, E u v → E v u

def Inj (p : V → Nat) : Prop := ∀ ⦃u v⦄, p u = p v → u = v

/-- Literal F.1 for a heavy edge uv and a strictly lighter edge ab. -/
def Conflict (p : V → Nat) (u v a b : V) : Prop :=
  max (p u) (p v) < max (p a) (p b) ∧
  min (p a) (p b) < max (p u) (p v)

def Valid (p : V → Nat) (L H : Rel V) : Prop :=
  ∀ ⦃u v a b⦄, H u v → L a b → ¬ Conflict p u v a b

/-- A position is a barrier if no light edge straddles it strictly. -/
def Barrier (p : V → Nat) (L : Rel V) (x : V) : Prop :=
  ∀ ⦃a b⦄, L a b → ¬ (p a < p x ∧ p x < p b)

def Closer (p : V → Nat) (H : Rel V) (x : V) : Prop :=
  ∃ u, H u x ∧ p u < p x

/-- Exact two-weight validity, including equal right endpoints and touching. -/
theorem valid_iff_closers (p : V → Nat) (L H : Rel V)
    (hp : Inj p) (hL : Sym L) (hH : Sym H)
    (hloop : ∀ u, ¬ H u u) :
    Valid p L H ↔ ∀ x, Closer p H x → Barrier p L x := by
  constructor
  · intro hv x hx a b hab hs
    obtain ⟨u, hu, hur⟩ := hx
    apply hv hu hab
    unfold Conflict
    omega
  · intro hv u v a b huv hab hc
    unfold Conflict at hc
    have hne : p u ≠ p v := by
      intro he
      have heq : u = v := hp he
      subst v
      exact hloop u huv
    by_cases h : p u < p v
    · have hb := hv v ⟨u, huv, h⟩
      by_cases hl : p a < p b
      · exact hb hab (by omega)
      · exact hb (hL hab) (by omega)
    · have hb := hv u ⟨v, hH huv, by omega⟩
      by_cases hl : p a < p b
      · exact hb hab (by omega)
      · exact hb (hL hab) (by omega)

inductive Reach (E : Rel V) : V → V → Prop where
  | refl (x : V) : Reach E x x
  | step {x y z : V} : E x y → Reach E y z → Reach E x z

def Avoid (E : Rel V) (b : V) : Rel V :=
  fun x y => E x y ∧ x ≠ b ∧ y ≠ b

def Restrict (E : Rel V) (C : V → Prop) : Rel V :=
  fun x y => E x y ∧ C x ∧ C y

theorem Reach.mono {E F : Rel V} {x y : V}
    (h : Reach E x y) (hm : ∀ ⦃a b⦄, E a b → F a b) : Reach F x y := by
  induction h with
  | refl x => exact Reach.refl x
  | step he _ ih => exact Reach.step (hm he) ih

theorem Reach.trans {E : Rel V} {x y z : V}
    (h : Reach E x y) (k : Reach E y z) : Reach E x z := by
  induction h with
  | refl _ => exact k
  | step he _ ih => exact Reach.step he (ih k)

/-- Along a path avoiding a barrier, a smaller rank cannot reach a larger one. -/
theorem reach_below (p : V → Nat) (L : Rel V) (b x y : V)
    (hp : Inj p) (hb : Barrier p L b) (h : Reach (Avoid L b) x y)
    (hx : p x < p b) : p y < p b := by
  induction h with
  | refl _ => exact hx
  | @step u v z he _ ih =>
    apply ih
    have hne : p v ≠ p b := fun heq => he.2.2 (hp heq)
    have hnot := hb he.1
    omega

theorem barrier_separates (p : V → Nat) (L : Rel V) (b s t : V)
    (hp : Inj p) (hb : Barrier p L b) (hs : p s < p b)
    (ht : p b < p t) : ¬ Reach (Avoid L b) s t := by
  intro h
  have hy := reach_below p L b s t hp hb h hs
  omega

/-- External heavy neighbor of the last light component must precede its
    endpoint in that component. No global rearrangement premise. -/
theorem last_component_precedes (p : V → Nat) (L H : Rel V)
    (C : V → Prop) (u v z : V) (hp : Inj p)
    (hvalid : ∀ x, Closer p H x → Barrier p L x)
    (_hH : Sym H) (hu : C u) (hv : ¬ C v) (_hz : C z)
    (hmax : p v < p z) (hedge : H u v)
    (hconn : Reach (Restrict L C) u z) : p v < p u := by
  have hne : p u ≠ p v := fun h => hv (by rw [← hp h]; exact hu)
  by_cases hgood : p v < p u
  · exact hgood
  exfalso
  have huv : p u < p v := by omega
  have hb : Barrier p L v := hvalid v ⟨u, hedge, huv⟩
  have ha : Reach (Avoid L v) u z := hconn.mono (by
    intro a b hab
    exact ⟨hab.1, fun h => hv (h ▸ hab.2.1), fun h => hv (h ▸ hab.2.2)⟩)
  exact barrier_separates p L v u z hp hb huv hmax ha

/-- Concatenation is sound when all light edges stay on their side, both
    induced orders are sound, and external heavy closers in B are barriers. -/
theorem concat_closers (p : V → Nat) (L H : Rel V) (A B : V → Prop)
    (hcover : ∀ v, A v ∨ B v) (_hdisj : ∀ v, A v → ¬ B v)
    (horder : ∀ ⦃a b⦄, A a → B b → p a < p b)
    (hL : ∀ ⦃x y⦄, L x y → (A x ∧ A y) ∨ (B x ∧ B y))
    (hA : ∀ x, Closer p (Restrict H A) x → Barrier p (Restrict L A) x)
    (hB : ∀ x, Closer p (Restrict H B) x → Barrier p (Restrict L B) x)
    (hT : ∀ ⦃u v⦄, A u → B v → H u v → Barrier p (Restrict L B) v) :
    ∀ x, Closer p H x → Barrier p L x := by
  intro x hx a b hab hs
  obtain ⟨u, huv, hu⟩ := hx
  obtain hxA | hxB := hcover x
  · have huA : A u := by
      rcases hcover u with h | h
      · exact h
      · have ho := horder hxA h
        omega
    obtain hla | hlb := hL hab
    · exact hA x ⟨u, ⟨huv, huA, hxA⟩, hu⟩ ⟨hab, hla⟩ hs
    · have ho := horder hxA hlb.1
      omega
  · obtain hla | hlb := hL hab
    · have ho := horder hla.2 hxB
      omega
    · rcases hcover u with h | h
      · exact hT h hxB huv ⟨hab, hlb⟩ hs
      · exact hB x ⟨u, ⟨huv, h, hxB⟩, hu⟩ ⟨hab, hlb⟩ hs

/-- If x can never be a barrier, a heavy neighbor b must lie later and be an
    actual barrier, even if b was only a *potential* path separator. -/
theorem heavy_from_nonbarrier (p : V → Nat) (L H : Rel V) (x b : V)
    (hp : Inj p) (hH : Sym H) (hneq : x ≠ b)
    (hvalid : ∀ x, Closer p H x → Barrier p L x)
    (hx : ¬ Barrier p L x) (h : H x b) :
    p x < p b ∧ Barrier p L b := by
  have hne : p x ≠ p b := fun h => hneq (hp h)
  have hlt : p x < p b := by
    by_cases hgood : p x < p b
    · exact hgood
    exfalso
    exact hx (hvalid x ⟨b, hH h, by omega⟩)
  exact ⟨hlt, hvalid b ⟨x, h, hlt⟩⟩

/-- An outside vertex adjacent to a potential barrier cannot be connected
    to the terminal on the far side of that *actual* barrier. -/
theorem forbidden_late_attachment (p : V → Nat) (L H : Rel V) (x b t : V)
    (hp : Inj p) (hH : Sym H) (hneq : x ≠ b)
    (hvalid : ∀ x, Closer p H x → Barrier p L x)
    (hx : ¬ Barrier p L x) (h : H x b) (ht : p b < p t) :
    ¬ Reach (Avoid L b) x t := by
  obtain ⟨hxb, hb⟩ := heavy_from_nonbarrier p L H x b hp hH hneq hvalid hx h
  exact barrier_separates p L b x t hp hb hxb ht

/-- Barrier j receives slot 2j; vertices in gap i receive slot 2i+1. -/
def slot (B : V → Bool) (idx : V → Nat) (x : V) : Nat :=
  2 * idx x + if B x then 0 else 1

/-- Local light-edge attachment conditions proved from the separator path. -/
def LightOK (B : V → Bool) (idx : V → Nat) (a b : V) : Prop :=
  if B a then
    if B b then idx a ≤ idx b + 1 ∧ idx b ≤ idx a + 1
    else idx a = idx b ∨ idx a = idx b + 1
  else
    if B b then idx b = idx a ∨ idx b = idx a + 1
    else idx a = idx b

/-- Local heavy-edge conditions: outside endpoints cannot be adjacent;
    an outside-to-barrier edge closes at the later barrier. -/
def HeavyOK (B : V → Bool) (idx : V → Nat) (a b : V) : Prop :=
  if B a then
    if B b then True else idx b < idx a
  else
    if B b then idx a < idx b else False

/-- No light edge straddles an even-slot barrier under a legal placement. -/
theorem gap_no_straddle (B : V → Bool) (idx : V → Nat) (p : V → Nat)
    (hmono : ∀ ⦃a b⦄, p a < p b → slot B idx a ≤ slot B idx b)
    (hunique : ∀ ⦃a b⦄, B b = true → slot B idx a = slot B idx b → a = b)
    (a b x : V) (hx : B x = true) (hL : LightOK B idx a b) :
    ¬ (p a < p x ∧ p x < p b) := by
  intro hs
  have ha : slot B idx a < slot B idx x := by
    have h := hmono hs.1
    by_cases hgood : slot B idx a < slot B idx x
    · exact hgood
    have eq : a = x := hunique hx (by omega)
    subst a
    omega
  have hb : slot B idx x < slot B idx b := by
    have h := hmono hs.2
    by_cases hgood : slot B idx x < slot B idx b
    · exact hgood
    have eq : b = x := hunique hx (by omega)
    subst b
    omega
  unfold LightOK at hL
  unfold slot at ha hb
  simp [hx] at ha hb
  cases hA : B a <;> cases hB : B b <;>
    simp [hA, hB] at hL ha hb <;> omega

/-- Every heavy closing endpoint is a barrier in the constructed order. -/
theorem gap_closer_barrier (B : V → Bool) (idx : V → Nat) (p : V → Nat)
    (hmono : ∀ ⦃a b⦄, p a < p b → slot B idx a ≤ slot B idx b)
    (a b : V) (hH : HeavyOK B idx a b) (hab : p a < p b) : B b = true := by
  have h := hmono hab
  unfold HeavyOK at hH
  unfold slot at h
  cases hA : B a <;> cases hB : B b <;>
    simp [hA, hB] at hH h ⊢ <;> omega

/-- Soundness of the entire gap-order certificate, for arbitrary graph and
    arbitrary rank refinement of the slots satisfying the stated invariants. -/
theorem gap_certificate (B : V → Bool) (idx : V → Nat) (p : V → Nat)
    (L H : Rel V) (hmono : ∀ ⦃a b⦄, p a < p b → slot B idx a ≤ slot B idx b)
    (hunique : ∀ ⦃a b⦄, B b = true → slot B idx a = slot B idx b → a = b)
    (hL : ∀ ⦃a b⦄, L a b → LightOK B idx a b)
    (hH : ∀ ⦃a b⦄, H a b → HeavyOK B idx a b) :
    (∀ x, B x = true → Barrier p L x) ∧
    (∀ x, Closer p H x → Barrier p L x) := by
  have hb : ∀ x, B x = true → Barrier p L x := by
    intro x hx a b hab
    exact gap_no_straddle B idx p hmono hunique a b x hx (hL hab)
  refine ⟨hb, ?_⟩
  intro x hx
  obtain ⟨u, hu, hur⟩ := hx
  exact hb x (gap_closer_barrier B idx p hmono u x (hH hu) hur)

/-- Literal arbitrary-weight condition; the weight function is symmetric. -/
def WValid (p : V → Nat) (E : Rel V) (w : V → V → Nat) : Prop :=
  ∀ ⦃u v a b⦄, E u v → E a b → w a b < w u v → ¬ Conflict p u v a b

/-- The prefix-step rule is an exact equivalence, not a heuristic. -/
theorem weighted_step_iff (p : V → Nat) (E : Rel V) (w : V → V → Nat)
    (hp : Inj p) (hE : Sym E) (hw : ∀ u v, w u v = w v u)
    (hloop : ∀ u, ¬ E u u) :
    WValid p E w ↔ ∀ x u a b, E u x → E a b →
      p u < p x → p a < p x → p x < p b → w u x ≤ w a b := by
  constructor
  · intro h x u a b hux hab hu ha hb
    by_cases hle : w u x ≤ w a b
    · exact hle
    exfalso
    apply h hux hab (by omega)
    unfold Conflict
    omega
  · intro h u v a b huv hab hwgt hc
    unfold Conflict at hc
    have hne : p u ≠ p v := by
      intro heq
      have he := hp heq
      subst v
      exact hloop u huv
    by_cases hr : p u < p v
    · by_cases hl : p a < p b
      · have hh := h v u a b huv hab hr (by omega) (by omega)
        omega
      · have hh := h v u b a huv (hE hab) hr (by omega) (by omega)
        rw [hw b a] at hh
        omega
    · have hvr : p v < p u := by omega
      by_cases hl : p a < p b
      · have hh := h u v a b (hE huv) hab hvr (by omega) (by omega)
        rw [hw v u] at hh
        omega
      · have hh := h u v b a (hE huv) (hE hab) hvr (by omega) (by omega)
        rw [hw v u, hw b a] at hh
        omega

/-- The exact endpoint enumeration only needs the reachability of potential
    non-barriers. Every actual internal barrier must be in the separator set. -/
theorem outside_not_barrier (p : V → Nat) (L : Rel V) (s t x : V)
    (hp : Inj p) (hs : p s < p x) (ht : p x < p t)
    (h : Reach (Avoid L x) s t) : ¬ Barrier p L x := by
  intro hb
  exact barrier_separates p L x s t hp hb hs ht h

/-- Necessity of choosing the later-index endpoint of a heavy edge on the
    potential separator path. If the earlier endpoint is a barrier, the
    later endpoint has a path to the last vertex avoiding it. -/
theorem later_separator_forced (p : V → Nat) (L H : Rel V) (a b t : V)
    (hp : Inj p) (hH : Sym H) (hneq : a ≠ b)
    (hv : ∀ x, Closer p H x → Barrier p L x)
    (h : H a b) (ht : p a < p t)
    (hpath : Reach (Avoid L a) b t) : Barrier p L b := by
  have hne : p a ≠ p b := fun he => hneq (hp he)
  by_cases hab : p a < p b
  · exact hv b ⟨a, h, hab⟩
  exfalso
  have hba : p b < p a := by omega
  have ha := hv a ⟨b, hH h, hba⟩
  exact barrier_separates p L a b t hp ha hba ht hpath

/-- Completeness of the earliest-gap heavy constraints. The only assumed
    graph facts are that an outside vertex is not a potential separator and
    a too-late attachment yields a path to t avoiding b_j. -/
theorem earliest_gap_required (p : V → Nat) (L H : Rel V)
    (s t x b : V) (i j k : Nat) (hp : Inj p) (hH : Sym H) (hneq : x ≠ b)
    (hv : ∀ x, Closer p H x → Barrier p L x)
    (hx : ¬ Barrier p L x) (h : H x b) (hgap : i < k)
    (hfirst : j = 0 → p s = p b) (hs : p s < p x)
    (hmid : 0 < j → j < k → p b < p t)
    (hpath : 0 < j → j < k → j ≤ i → Reach (Avoid L b) x t) : i < j := by
  obtain ⟨hxb, hb⟩ := heavy_from_nonbarrier p L H x b hp hH hneq hv hx h
  by_cases hij : i < j
  · exact hij
  exfalso
  by_cases hj : j = 0
  · have hh := hfirst hj
    omega
  have hpos : 0 < j := by omega
  have hlt : j < k := by omega
  exact barrier_separates p L b x t hp hb hxb (hmid hpos hlt) (hpath hpos hlt (by omega))

end PQTwoWeightAgent5
