import Std

namespace GeneralCover54

-- Only lattice laws needed in the saturation argument. Factors can vary
-- with the coordinate and need not be distributive.
structure LatOps (A : Type) where
  meet : A → A → A
  join : A → A → A
  bot : A
  top : A
  meet_idem : ∀ a, meet a a = a
  join_idem : ∀ a, join a a = a
  join_comm : ∀ a b, join a b = join b a
  meet_comm : ∀ a b, meet a b = meet b a
  meet_assoc : ∀ a b c, meet (meet a b) c = meet a (meet b c)
  join_absorb : ∀ a b, join a (meet a b) = a
  meet_bot : ∀ a, meet a bot = bot
  bot_meet : ∀ a, meet bot a = bot
  join_top : ∀ a, join a top = top
  top_join : ∀ a, join top a = top

def Mask (n : Nat) := Fin n → Bool

def masked {n : Nat} {A : Fin n → Type} (o : ∀ j, LatOps (A j))
    (r : Mask n) (x y : ∀ j, A j) : ∀ j, A j :=
  fun j => if r j then (o j).join (x j) (y j) else (o j).meet (x j) (y j)

def completion {n : Nat} (free base r : Mask n) : Mask n :=
  fun j => if free j then r j else base j

def low {n : Nat} (free base : Mask n) : Mask n := completion free base (fun _ => false)
def high {n : Nat} (free base : Mask n) : Mask n := completion free base (fun _ => true)

def forceEnds {n : Nat} {A : Fin n → Type} (o : ∀ j, LatOps (A j))
    (free base : Mask n) (x y : ∀ j, A j) : ∀ j, A j :=
  masked o (high free base) x (masked o (low free base) x y)

theorem force_free {n : Nat} {A : Fin n → Type} (o : ∀ j, LatOps (A j))
    (free base : Mask n) (x y : ∀ j, A j) (j : Fin n) (h : free j = true) :
    forceEnds o free base x y j = x j := by
  simp [forceEnds, masked, low, high, completion, h, (o j).join_absorb]

def endpoint {A : Type} (o : LatOps A) (b : Bool) : A := if b then o.top else o.bot

theorem force_endpoint {n : Nat} {A : Fin n → Type} (o : ∀ j, LatOps (A j))
    (free base : Mask n) (x y : ∀ j, A j) (j : Fin n) (h : free j = false)
    (hx : x j = endpoint (o j) (base j) ∨ y j = endpoint (o j) (base j)) :
    forceEnds o free base x y j = endpoint (o j) (base j) := by
  cases hb : base j
  · rcases hx with hx | hy
    · simp [endpoint, hb] at hx
      simp [forceEnds, masked, low, high, completion, h, hb, endpoint, hx, (o j).bot_meet]
    · simp [endpoint, hb] at hy
      simp [forceEnds, masked, low, high, completion, h, hb, endpoint, hy, (o j).meet_bot]
  · rcases hx with hx | hy
    · simp [endpoint, hb] at hx
      simp [forceEnds, masked, low, high, completion, h, hb, endpoint, hx, (o j).top_join]
    · simp [endpoint, hb] at hy
      simp [forceEnds, masked, low, high, completion, h, hb, endpoint, hy, (o j).join_top]

-- Root closure under the full completion cube fixes all endpoint coordinates
-- in any lift while preserving ALL of its free/interior coordinates.
theorem reset_endpoints {n : Nat} {A : Fin n → Type} (o : ∀ j, LatOps (A j))
    (free base : Mask n) (F : (∀ j, A j) → Prop) (z : ∀ j, A j)
    (ends : ∀ j, free j = false → z j = endpoint (o j) (base j))
    (lift : ∀ j, ∃ x, F x ∧ x j = z j)
    (closed : ∀ r x y, F x → F y → F (masked o (completion free base r) x y))
    (x : ∀ j, A j) (hx : F x) :
    ∃ v, F v ∧ (∀ j, free j = true → v j = x j) ∧
          (∀ j, free j = false → v j = z j) := by
  have H : ∀ L : List (Fin n), ∃ v, F v ∧
      (∀ j, free j = true → v j = x j) ∧
      (∀ j, j ∈ L → free j = false → v j = z j) := by
    intro L
    induction L with
    | nil => exact ⟨x,hx,fun _ _ => rfl,by simp⟩
    | cons j L ih =>
      obtain ⟨v,hv,hfree,hprev⟩ := ih
      by_cases hj : free j = false
      · obtain ⟨y,hy,hyj⟩ := lift j
        let w := forceEnds o free base v y
        have hw : F w := closed (fun _ => true) v _ hv
          (closed (fun _ => false) v y hv hy)
        refine ⟨w,hw,?_,?_⟩
        · intro i hi
          exact (force_free o free base v y i hi).trans (hfree i hi)
        · intro i hi hf
          simp only [List.mem_cons] at hi
          have he : z i = endpoint (o i) (base i) := ends i hf
          rcases hi with rfl | hi
          · exact (force_endpoint o free base v y i hf (Or.inr (hyj.trans he))).trans he.symm
          · exact (force_endpoint o free base v y i hf (Or.inl ((hprev i hi hf).trans he))).trans he.symm
      · refine ⟨v,hv,hfree,?_⟩
        intro i hi hf
        simp only [List.mem_cons] at hi
        rcases hi with rfl | hi
        · contradiction
        · exact hprev i hi hf
  obtain ⟨v,hv,hf,he⟩ := H (List.finRange n)
  exact ⟨v,hv,hf,fun j hj => he j (by simp) hj⟩

-- Pointwise mixing of two endpoint-reset lifts, using three completion
-- masks. The common meet is combined with the chosen coordinate of x or y.
def mix {n : Nat} {A : Fin n → Type} (o : ∀ j, LatOps (A j))
    (free base chooseX : Mask n) (x y : ∀ j, A j) : ∀ j, A j :=
  let m := masked o (low free base) x y
  masked o (high free base)
    (masked o (completion free base chooseX) x m)
    (masked o (completion free base (fun j => !(chooseX j))) y m)

theorem mix_free {n : Nat} {A : Fin n → Type} (o : ∀ j, LatOps (A j))
    (free base chooseX : Mask n) (x y : ∀ j, A j) (j : Fin n) (h : free j = true) :
    mix o free base chooseX x y j = if chooseX j then x j else y j := by
  have hmX : (o j).meet (x j) ((o j).meet (x j) (y j)) = (o j).meet (x j) (y j) := by
    rw [← (o j).meet_assoc, (o j).meet_idem]
  have hmY : (o j).meet (y j) ((o j).meet (x j) (y j)) = (o j).meet (x j) (y j) := by
    rw [(o j).meet_comm (x j) (y j), ← (o j).meet_assoc, (o j).meet_idem]
  cases hc : chooseX j
  · simp only [mix, masked, completion, low, high, h, hc, Bool.not_false, Bool.false_eq_true, ite_false, ite_true]
    rw [hmX, (o j).join_comm, (o j).meet_comm (x j) (y j), (o j).join_absorb]
    exact (o j).join_absorb _ _
  · simp [mix, masked, completion, low, high, h, hc, hmY, (o j).join_absorb]

theorem mix_endpoint {n : Nat} {A : Fin n → Type} (o : ∀ j, LatOps (A j))
    (free base chooseX : Mask n) (x y : ∀ j, A j) (j : Fin n)
    (h : free j = false) (he : x j = y j) :
    mix o free base chooseX x y j = x j := by
  cases hb : base j <;>
    simp [mix, masked, completion, low, high, h, hb, he,
      (o j).meet_idem, (o j).join_idem]

-- Full saturation theorem: any point in the completion cube's inflated
-- slice whose coordinates occur in F is itself in F.
theorem completion_saturation {n : Nat} {A : Fin n → Type} (o : ∀ j, LatOps (A j))
    (free base : Mask n) (F : (∀ j, A j) → Prop) (z : ∀ j, A j)
    (ends : ∀ j, free j = false → z j = endpoint (o j) (base j))
    (lift : ∀ j, ∃ x, F x ∧ x j = z j)
    (closed : ∀ r x y, F x → F y → F (masked o (completion free base r) x y))
    (nonempty : ∃ x, F x) : F z := by
  obtain ⟨x,hx⟩ := nonempty
  obtain ⟨v,hv,_,he⟩ := reset_endpoints o free base F z ends lift closed x hx
  have H : ∀ L : List (Fin n), ∃ u, F u ∧
      (∀ j, free j = false → u j = z j) ∧ (∀ j, j ∈ L → u j = z j) := by
    intro L
    induction L with
    | nil => exact ⟨v,hv,he,by simp⟩
    | cons j L ih =>
      obtain ⟨u,hu,huE,huL⟩ := ih
      by_cases hj : free j = false
      · refine ⟨u,hu,huE,?_⟩
        intro i hi
        simp only [List.mem_cons] at hi
        rcases hi with rfl | hi
        · exact huE i hj
        · exact huL i hi
      · obtain ⟨y,hy,hyj⟩ := lift j
        obtain ⟨w,hw,hwF,hwE⟩ := reset_endpoints o free base F z ends lift closed y hy
        let ch : Mask n := fun i => decide (i ≠ j)
        let t := mix o free base ch u w
        have hm : F (masked o (low free base) u w) := closed (fun _ => false) u w hu hw
        have ht : F t := closed (fun _ => true) _ _
          (closed ch u _ hu hm) (closed (fun i => !(ch i)) w _ hw hm)
        have htE : ∀ i, free i = false → t i = z i := by
          intro i hf
          exact (mix_endpoint o free base ch u w i hf ((huE i hf).trans (hwE i hf).symm)).trans (huE i hf)
        refine ⟨t,ht,htE,?_⟩
        intro i hi
        by_cases hf : free i = false
        · exact htE i hf
        · have hf' : free i = true := by cases h : free i <;> simp_all
          have hmix := mix_free o free base ch u w i hf'
          by_cases hji : i = j
          · subst i
            have hh : free j = true := by cases h : free j <;> simp_all
            simpa [ch, t, hwF j hh, hyj] using hmix
          · have hil : i ∈ L := by simpa [hji] using hi
            simpa [ch, t, hji, huL i hil] using hmix
  obtain ⟨u,hu,_,hall⟩ := H (List.finRange n)
  have heq : u=z := funext (fun j => hall j (by simp))
  exact heq ▸ hu

-- Crossing elimination: the interior slices of a full-port selected
-- direction contain at least three vertices per interior value.
theorem full_crossing_split (s m discarded : Nat) (hs : 2 ≤ s)
    (hm : 3 ≤ m) (hD : (s-1)*m ≤ discarded) : s+1 ≤ discarded := by
  have hh : (s-1)*3 ≤ (s-1)*m := Nat.mul_le_mul_left _ hm
  omega

theorem half_crossing_split (s m saved : Nat) (hs : 2 ≤ s)
    (hm : 3 ≤ m) (hD : s*m ≤ saved) : s+1 ≤ saved := by
  have hh : s*3 ≤ s*m := Nat.mul_le_mul_left _ hm
  omega

-- Final global budget. Good groups are first charged at their ACTUAL
-- selected spans; only afterwards are length-two canonical tokens rounded.
theorem general_cover_charge (B extra outside image bad spare good span groups loss kappa : Nat)
    (hBase : bad ≤ extra) (hOutside : image+2*bad+spare ≤ outside)
    (hImage : span+groups ≤ image) (hSpan : 2*good ≤ span)
    (hLoss : loss ≤ span-2*good+spare)
    (hCover : kappa ≤ groups+loss+bad) :
    B+2*(good+bad)+kappa ≤ B+extra+outside := by omega

#print axioms force_free
#print axioms force_endpoint
#print axioms reset_endpoints
#print axioms mix_free
#print axioms mix_endpoint
#print axioms completion_saturation
#print axioms full_crossing_split
#print axioms half_crossing_split
#print axioms general_cover_charge

end GeneralCover54
