import Std

namespace OmegaEndpoint44

/-- `none` is genuine emptiness, not a sentinel integer. -/
def IsLast (P : Int → Prop) : Option Int → Prop
  | none => ∀ x, ¬ P x
  | some d => P d ∧ ∀ x, P x → x ≤ d

def joinLast : Option Int → Option Int → Option Int
  | none, b => b
  | a, none => a
  | some a, some b => some (max a b)

theorem joinLast_correct {P Q : Int → Prop} {a b : Option Int}
    (ha : IsLast P a) (hb : IsLast Q b) :
    IsLast (fun x => P x ∨ Q x) (joinLast a b) := by
  cases a with
  | none =>
    cases b with
    | none =>
      intro x h
      exact h.elim (ha x) (hb x)
    | some b =>
      exact ⟨Or.inr hb.1, fun x h => h.elim (fun h => False.elim (ha x h)) (hb.2 x)⟩
  | some a =>
    cases b with
    | none =>
      exact ⟨Or.inl ha.1, fun x h => h.elim (ha.2 x) (fun h => False.elim (hb x h))⟩
    | some b =>
      change IsLast (fun x => P x ∨ Q x) (some (max a b))
      change (P (max a b) ∨ Q (max a b)) ∧ ∀ x, (P x ∨ Q x) → x ≤ max a b
      constructor
      · by_cases h : a ≤ b
        · rw [Int.max_eq_right h]; exact Or.inr hb.1
        · rw [Int.max_eq_left (by omega : b ≤ a)]; exact Or.inl ha.1
      · intro x h
        cases h with
        | inl hp => exact Int.le_trans (ha.2 x hp) (Int.le_max_left _ _)
        | inr hq => exact Int.le_trans (hb.2 x hq) (Int.le_max_right _ _)

def endpoints (ls : List (Option Int)) : Option Int := ls.foldr joinLast none

theorem endpoints_correct {ι : Type} (ls : List ι) (P : ι → Int → Prop)
    (e : ι → Option Int) (h : ∀ i ∈ ls, IsLast (P i) (e i)) :
    IsLast (fun x => ∃ i ∈ ls, P i x) (endpoints (ls.map e)) := by
  induction ls with
  | nil => simp [endpoints, IsLast]
  | cons i t ih =>
    have ht := ih (fun j hj => h j (List.mem_cons_of_mem _ hj))
    have hh := joinLast_correct (h i (by simp)) ht
    have he : (fun x => P i x ∨ ∃ j ∈ t, P j x) =
        (fun x => ∃ j ∈ i :: t, P j x) := by
      funext x
      apply propext
      simp only [List.mem_cons]
      constructor
      · rintro (hi | ⟨j,hj,hp⟩)
        · exact ⟨i,Or.inl rfl,hi⟩
        · exact ⟨j,Or.inr hj,hp⟩
      · rintro ⟨j,hj,hp⟩
        rcases hj with rfl | hj
        · exact Or.inl hp
        · exact Or.inr ⟨j,hj,hp⟩
    rw [he] at hh
    exact hh

/-- A ray in one common congruence class, after combining all lower bounds. -/
def Crossing (L U z p x : Int) : Prop := L ≤ x ∧ x ≤ U ∧ p ∣ x-z

def lastCrossing (L U z p : Int) : Option Int :=
  let d := U - (U-z)%p
  if L ≤ d then some d else none

theorem lastCrossing_correct (L U z p : Int) (hp : 0 < p) :
    IsLast (Crossing L U z p) (lastCrossing L U z p) := by
  let d := U-(U-z)%p
  have hrem0 := Int.emod_nonneg (U-z) (by omega : p ≠ 0)
  have hremp := Int.emod_lt_of_pos (U-z) hp
  have hrem := Int.ediv_mul_add_emod (U-z) p
  have hd : p ∣ d-z := by
    refine ⟨(U-z)/p, ?_⟩
    dsimp [d]
    rw [Int.mul_comm p]
    omega
  have hdU : d ≤ U := by dsimp [d]; omega
  have hbound : ∀ x, Crossing L U z p x → x ≤ d := by
    intro x hx
    have hxU := hx.2.1
    have hh := Int.dvd_sub hx.2.2 hd
    have he : x-z-(d-z)=x-d := by omega
    rw [he] at hh
    obtain ⟨k,hk⟩ := hh
    apply Classical.byContradiction
    intro hn
    have hkpos : 0 < k := by
      apply Classical.byContradiction
      intro hneg
      have hm := Int.mul_nonpos_of_nonneg_of_nonpos (by omega : 0 ≤ p) (by omega : k ≤ 0)
      omega
    have hmul := Int.mul_le_mul_of_nonneg_left (by omega : 1 ≤ k) (by omega : 0 ≤ p)
    rw [Int.mul_one] at hmul
    dsimp [d] at hk
    omega
  unfold lastCrossing
  change IsLast (Crossing L U z p) (if L ≤ d then some d else none)
  split
  next h => exact ⟨⟨h,hdU,hd⟩,hbound⟩
  next h => intro x hx; have := hbound x hx; have := hx.1; omega

/-- The non-overshoot exception set consists of one residue below the
activation threshold, with finitely many equality points excluded. -/
def Inactive (L T p : Int) (E : List Int) (x : Int) : Prop :=
  L ≤ x ∧ x < T ∧ p ∣ x-T ∧ x ∉ E

/-- This search takes at most |E| steps, by erasing each skipped point. -/
def skip (p t : Int) (E : List Int) : Int :=
  if t ∈ E then skip p (t-p) (E.erase t) else t
termination_by E.length
decreasing_by
  have h := List.length_erase_of_mem ‹t ∈ E›
  have hn : E.length ≠ 0 := by
    intro hz
    have he := List.length_eq_zero_iff.mp hz
    have ht : t ∈ E := ‹t ∈ E›
    rw [he] at ht
    simp at ht
  omega

theorem skip_correct (p t : Int) (E : List Int) (hp : 0 < p) :
    let d := skip p t E
    d ≤ t ∧ p ∣ d-t ∧ d ∉ E ∧
      ∀ x, x ≤ t → p ∣ x-t → x ∉ E → x ≤ d := by
  rw [skip]
  split
  next ht =>
    have ih := skip_correct p (t-p) (E.erase t) hp
    dsimp at ih ⊢
    let d := skip p (t-p) (E.erase t)
    change d≤t-p ∧ p ∣ d-(t-p) ∧ d∉E.erase t ∧ _ at ih
    have hdne : d ≠ t := by have := ih.1; omega
    have hdiv : p ∣ d-t := by
      have h := Int.dvd_sub ih.2.1 (Int.dvd_refl p)
      have he : d-(t-p)-p=d-t := by omega
      rwa [he] at h
    refine ⟨by have := ih.1; omega,hdiv,fun he => ih.2.2.1 (List.mem_erase_of_ne hdne |>.mpr he),?_⟩
    intro x hx hxd hxE
    have hxne : x ≠ t := by intro he; subst x; exact hxE ht
    obtain ⟨k,hk⟩ := hxd
    have hkneg : k < 0 := by
      apply Classical.byContradiction
      intro hn
      have hmul := Int.mul_nonneg (by omega : 0 ≤ p) (by omega : 0 ≤ k)
      omega
    have hm := Int.mul_le_mul_of_nonneg_left (by omega : k ≤ -1) (by omega : 0 ≤ p)
    rw [Int.mul_neg,Int.mul_one] at hm
    have hxd' : p ∣ x-(t-p) := by
      refine ⟨k+1,?_⟩
      rw [Int.mul_add,Int.mul_one]; omega
    exact ih.2.2.2 x (by omega) hxd' (fun he => hxE (List.mem_of_mem_erase he))
  next ht => exact ⟨Int.le_refl _,by simp,ht,fun x hx _ _ => hx⟩
termination_by E.length
decreasing_by
  have h := List.length_erase_of_mem ‹t ∈ E›
  have hn : E.length ≠ 0 := by
    intro hz
    have he := List.length_eq_zero_iff.mp hz
    have ht : t ∈ E := ‹t ∈ E›
    rw [he] at ht
    simp at ht
  omega

def lastInactive (L T p : Int) (E : List Int) : Option Int :=
  let d := skip p (T-p) E
  if L ≤ d then some d else none

theorem lastInactive_correct (L T p : Int) (E : List Int) (hp : 0 < p) :
    IsLast (Inactive L T p E) (lastInactive L T p E) := by
  let d := skip p (T-p) E
  have hs := skip_correct p (T-p) E hp
  change d≤T-p ∧ p ∣ d-(T-p) ∧ d∉E ∧ _ at hs
  have hdiv : p ∣ d-T := by
    have h := Int.dvd_sub hs.2.1 (Int.dvd_refl p)
    have he : d-(T-p)-p=d-T := by omega
    rwa [he] at h
  have hbound : ∀ x, Inactive L T p E x → x ≤ d := by
    intro x hx
    obtain ⟨k,hk⟩ := hx.2.2.1
    have hkneg : k < 0 := by
      apply Classical.byContradiction
      intro hn
      have hmul := Int.mul_nonneg (by omega : 0 ≤ p) (by omega : 0 ≤ k)
      have := hx.2.1
      omega
    have hm := Int.mul_le_mul_of_nonneg_left (by omega : k ≤ -1) (by omega : 0 ≤ p)
    rw [Int.mul_neg,Int.mul_one] at hm
    have hdx : p ∣ x-(T-p) := by
      refine ⟨k+1,?_⟩
      rw [Int.mul_add,Int.mul_one]; omega
    exact hs.2.2.2 x (by omega) hdx hx.2.2.2
  unfold lastInactive
  change IsLast (Inactive L T p E) (if L ≤ d then some d else none)
  split
  next h => exact ⟨⟨h,by have := hs.1; omega,hdiv,hs.2.2.1⟩,hbound⟩
  next h => intro x hx; have := hbound x hx; have := hx.1; omega

/-- Finite exact endpoint assembly. The inputs are computed from the ray
list (strict crossings) and residue starts/equality lists. No target scan
or presumed nonempty exception set occurs in this theorem. -/
structure CrossSpec where
  lower : Int
  upper : Int
  residue : Int
  period : Int

structure InactiveSpec where
  lower : Int
  start : Int
  period : Int
  equalities : List Int

def dissonanceEndpoint (cs : List CrossSpec) (is : List InactiveSpec) : Option Int :=
  joinLast (endpoints (cs.map fun c => lastCrossing c.lower c.upper c.residue c.period))
    (endpoints (is.map fun i => lastInactive i.lower i.start i.period i.equalities))

theorem dissonanceEndpoint_correct (cs : List CrossSpec) (is : List InactiveSpec)
    (hc : ∀ c ∈ cs, 0 < c.period) (hi : ∀ i ∈ is, 0 < i.period)
    (domain : Int → Prop) (actual eventual : Int → Int)
    (characterization : ∀ x, (domain x ∧ actual x ≠ eventual x) ↔
       (∃ c ∈ cs, Crossing c.lower c.upper c.residue c.period x) ∨
       (∃ i ∈ is, Inactive i.lower i.start i.period i.equalities x)) :
    IsLast (fun x => domain x ∧ actual x ≠ eventual x) (dissonanceEndpoint cs is) := by
  have a := endpoints_correct cs (fun c => Crossing c.lower c.upper c.residue c.period)
    (fun c => lastCrossing c.lower c.upper c.residue c.period)
    (fun c h => lastCrossing_correct _ _ _ _ (hc c h))
  have b := endpoints_correct is (fun i => Inactive i.lower i.start i.period i.equalities)
    (fun i => lastInactive i.lower i.start i.period i.equalities)
    (fun i h => lastInactive_correct _ _ _ _ (hi i h))
  have h := joinLast_correct a b
  have he : (fun x => (∃ c ∈ cs, Crossing c.lower c.upper c.residue c.period x) ∨
       (∃ i ∈ is, Inactive i.lower i.start i.period i.equalities x)) =
      (fun x => domain x ∧ actual x ≠ eventual x) := by
    funext x; exact propext (characterization x).symm
  rw [he] at h
  exact h

#print axioms joinLast_correct
#print axioms endpoints_correct
#print axioms lastCrossing_correct
#print axioms skip_correct
#print axioms lastInactive_correct
#print axioms dissonanceEndpoint_correct

end OmegaEndpoint44
