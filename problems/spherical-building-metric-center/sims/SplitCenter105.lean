import Std

namespace SplitCenter105

/-- The nonzero coordinates retain both the branch and its radius. Radius
arithmetic is abstract: only equal radii are cancelled by the proof. -/
abbrev Point (n : Nat) (B R : Type) := Fin n → Option (B × R)

def zero {n : Nat} {B R : Type} : Point n B R := fun _ => none

def actPoint {n : Nat} {B R G : Type} (act : G → Fin n → B → B)
    (g : G) (p : Point n B R) : Point n B R :=
  fun i => (p i).map (fun x => (act g i x.1, x.2))

noncomputable def trim {n : Nat} {B R G : Type} (act : G → Fin n → B → B)
    (g : G) (p : Point n B R) : Point n B R := by
  classical
  exact fun i => match p i with
    | none => none
    | some (b,r) => if act g i b = b then some (b,r) else none

def subpoint {n : Nat} {B R : Type} (q p : Point n B R) : Prop :=
  ∀ i, q i = none ∨ q i = p i

def erase {n : Nat} {B R : Type} (p q : Point n B R) : Point n B R :=
  fun i => if (q i).isSome then none else p i

def join {n : Nat} {B R : Type} (p q : Point n B R) : Point n B R :=
  fun i => (p i).or (q i)

def disjoint {n : Nat} {B R : Type} (p q : Point n B R) : Prop :=
  ∀ i, p i = none ∨ q i = none

def opposite {n : Nat} {B R : Type} (p q : Point n B R) : Prop :=
  ∀ i, (p i = none ∧ q i = none) ∨
    ∃ b c r, p i = some (b,r) ∧ q i = some (c,r) ∧ b ≠ c

def fixed {n : Nat} {B R G : Type} (act : G → Fin n → B → B) (p : Point n B R) : Prop :=
  ∀ g, actPoint act g p = p

def noFixedCoord {n : Nat} {B R G : Type} (act : G → Fin n → B → B)
    (p : Point n B R) : Prop :=
  ∀ i b r, p i = some (b,r) → ∃ g, act g i b ≠ b

/-- The four elementary consequences of conic geodesic convexity: group
images, midpoint projections, addition of disjoint vectors, cancellation of
a subpoint by a vector with exactly opposite branches and equal radii. -/
structure ClosedOps {n : Nat} {B R G : Type} (act : G → Fin n → B → B)
    (K : Point n B R → Prop) : Prop where
  zero_mem : K zero
  act_mem : ∀ p g, K p → K (actPoint act g p)
  trim_mem : ∀ p g, K p → K (trim act g p)
  join_mem : ∀ p q, K p → K q → disjoint p q → K (join p q)
  erase_mem : ∀ p q y, K p → K y → subpoint q p → opposite q y → K (erase p q)

def support {n : Nat} {B R : Type} (p : Point n B R) : List (Fin n) :=
  (List.finRange n).filter (fun i => (p i).isSome)

def card {n : Nat} {B R : Type} (p : Point n B R) : Nat := (support p).length

variable {n : Nat} {B R G : Type} {act : G → Fin n → B → B}
  {K : Point n B R → Prop}

theorem subpoint_refl (p : Point n B R) : subpoint p p := fun _ => Or.inr rfl

theorem subpoint_trans {r q p : Point n B R} (h : subpoint r q) (h' : subpoint q p) :
    subpoint r p := by
  intro i
  rcases h i with hz | he
  · exact Or.inl hz
  · rcases h' i with hz | he'
    · exact Or.inl (he.trans hz)
    · exact Or.inr (he.trans he')

theorem trim_subpoint (g : G) (p : Point n B R) : subpoint (trim act g p) p := by
  classical
  intro i
  cases h : p i with
  | none => exact Or.inl (by simp [trim, h])
  | some x =>
    obtain ⟨b,r⟩ := x
    by_cases hfix : act g i b = b
    · exact Or.inr (by simp [trim, h, hfix])
    · exact Or.inl (by simp [trim, h, hfix])

theorem erase_subpoint (p q : Point n B R) : subpoint (erase p q) p := by
  intro i
  cases h : q i with
  | none => exact Or.inr (by simp [erase,h])
  | some x => exact Or.inl (by simp [erase,h])

theorem subpoint_card_le {q p : Point n B R} (h : subpoint q p) : card q ≤ card p := by
  have hs : support q = (support p).filter (fun i => (q i).isSome) := by
    simp only [support, List.filter_filter]
    apply congrArg (fun f => List.filter f (List.finRange n))
    funext i
    rcases h i with hz | he
    · simp [hz]
    · simp [he]
  unfold card
  rw [hs]
  exact List.length_filter_le _ _

theorem subpoint_card_lt {q p : Point n B R} (h : subpoint q p) (hne : q ≠ p) :
    card q < card p := by
  have hs : support q = (support p).filter (fun i => (q i).isSome) := by
    simp only [support, List.filter_filter]
    apply congrArg (fun f => List.filter f (List.finRange n))
    funext i
    rcases h i with hz | he
    · simp [hz]
    · simp [he]
  have hsub : (support q).Sublist (support p) := by rw [hs]; exact List.filter_sublist
  apply Classical.byContradiction
  intro heq
  have hle := hsub.length_le
  have hl : (support q).length = (support p).length := by
    unfold card at heq
    omega
  have he := hsub.eq_of_length hl
  apply hne
  funext i
  rcases h i with hz | hh
  · cases hp : p i with
    | none => exact hz
    | some x =>
      have hm : i ∈ support p := by simp [support,hp,List.mem_finRange]
      rw [← he] at hm
      simp [support,hz] at hm
  · exact hh

theorem card_zero_iff (p : Point n B R) : card p = 0 ↔ p = zero := by
  constructor
  · intro h
    have hs : support p = [] := List.length_eq_zero_iff.mp h
    funext i
    cases hp : p i with
    | none => rfl
    | some x =>
      have hm : i ∈ support p := by simp [support,hp,List.mem_finRange]
      simp [hs] at hm
  · intro h
    subst p
    simp [card,support,zero]

theorem trim_eq_iff (g : G) (p : Point n B R) :
    trim act g p = p ↔ actPoint act g p = p := by
  classical
  constructor <;> intro h <;> funext i
  · have hi := congrFun h i
    cases hp : p i with
    | none => simp [actPoint,hp]
    | some x =>
      obtain ⟨b,r⟩ := x
      by_cases hg : act g i b = b
      · simp [actPoint,hp,hg]
      · simp [trim,hp,hg] at hi
  · have hi := congrFun h i
    cases hp : p i with
    | none => simp [trim,hp]
    | some x =>
      obtain ⟨b,r⟩ := x
      have hg : act g i b = b := by simpa [actPoint,hp] using hi
      simp [trim,hp,hg]

theorem trim_zero_opposite (g : G) (p : Point n B R) (h : trim act g p = zero) :
    opposite p (actPoint act g p) := by
  classical
  intro i
  have hi := congrFun h i
  cases hp : p i with
  | none => exact Or.inl ⟨rfl,by simp [actPoint,hp]⟩
  | some x =>
    obtain ⟨b,r⟩ := x
    have hg : act g i b ≠ b := by
      intro hg
      simp [trim,hp,hg,zero] at hi
    exact Or.inr ⟨b,act g i b,r,rfl,by simp [actPoint,hp],Ne.symm hg⟩

theorem subpoint_noFixed {q p : Point n B R} (h : subpoint q p)
    (hf : noFixedCoord act p) : noFixedCoord act q := by
  intro i b r hi
  rcases h i with hz | he
  · simp [hi] at hz
  · exact hf i b r (he.symm.trans hi)

/-- Some nonzero subpoint has no partial midpoint projection: every symmetry
fixes all its active coordinates, or moves all of them. -/
theorem indivisible_mask (ops : ClosedOps act K) (p : Point n B R)
    (hp : K p) (hn : p ≠ zero) :
    ∃ q, K q ∧ q ≠ zero ∧ subpoint q p ∧
      ∀ g, trim act g q = q ∨ trim act g q = zero := by
  classical
  suffices H : ∀ m (p : Point n B R), card p = m → K p → p ≠ zero →
      ∃ q, K q ∧ q ≠ zero ∧ subpoint q p ∧
        ∀ g, trim act g q = q ∨ trim act g q = zero from H (card p) p rfl hp hn
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro p hm hp hn
    by_cases hall : ∀ g, trim act g p = p ∨ trim act g p = zero
    · exact ⟨p,hp,hn,subpoint_refl p,hall⟩
    · obtain ⟨g, hg⟩ := Classical.not_forall.mp hall
      obtain ⟨hne, hzero⟩ := not_or.mp hg
      have hsub := trim_subpoint (act := act) g p
      have hlt : card (trim act g p) < m := hm ▸ subpoint_card_lt hsub hne
      obtain ⟨q,hq,hqn,hqp,hqall⟩ := ih _ hlt _ rfl (ops.trim_mem p g hp) hzero
      exact ⟨q,hq,hqn,subpoint_trans hqp hsub,hqall⟩

theorem erase_card_lt {q p : Point n B R} (h : subpoint q p) (hn : q ≠ zero) :
    card (erase p q) < card p := by
  apply subpoint_card_lt (erase_subpoint p q)
  intro he
  apply hn
  funext i
  cases hq : q i with
  | none => rfl
  | some x =>
    have hp : q i = p i := by
      rcases h i with hz | hsame
      · simp [hq] at hz
      · exact hsame
    have hi := congrFun he i
    simp [erase,hq,← hp] at hi

theorem opposite_join_erase {p q y z : Point n B R}
    (hs : subpoint q p) (hy : opposite q y) (hz : opposite (erase p q) z) :
    disjoint y z ∧ opposite p (join y z) := by
  constructor
  · intro i
    rcases hy i with ⟨_,hyn⟩ | ⟨b,c,r,hq,hyc,_⟩
    · exact Or.inl hyn
    · have hnone : erase p q i = none := by simp [erase,hq]
      rcases hz i with ⟨_,hzn⟩ | ⟨d,e,s,he,_,_⟩
      · exact Or.inr hzn
      · simp [hnone] at he
  · intro i
    rcases hy i with ⟨hqn,hyn⟩ | ⟨b,c,r,hq,hyc,hbc⟩
    · have he : erase p q i = p i := by simp [erase,hqn]
      simpa [join,hyn,he] using hz i
    · have hp : p i = some (b,r) := by
        rcases hs i with hn | hh
        · simp [hq] at hn
        · exact hh.symm.trans hq
      exact Or.inr ⟨b,c,r,hp,by simp [join,hyc],hbc⟩

/-- Full antipode construction when all active branches can be moved by some
coordinate-preserving symmetry. It terminates by strict support decrease. -/
theorem opposite_of_noFixedCoord (ops : ClosedOps act K) (p : Point n B R)
    (hp : K p) (hf : noFixedCoord act p) : ∃ y, K y ∧ opposite p y := by
  classical
  suffices H : ∀ m (p : Point n B R), card p = m → K p → noFixedCoord act p →
      ∃ y, K y ∧ opposite p y from H (card p) p rfl hp hf
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro p hm hp hf
    by_cases hn : p = zero
    · subst p
      exact ⟨zero,ops.zero_mem,fun _ => Or.inl ⟨rfl,rfl⟩⟩
    · obtain ⟨q,hq,hqn,hsub,hall⟩ := indivisible_mask ops p hp hn
      have hqf := subpoint_noFixed hsub hf
      have hex : ∃ g, trim act g q ≠ q := by
        apply Classical.byContradiction
        intro hnall
        have h : ∀ g, trim act g q = q := fun g => Classical.not_not.mp (not_exists.mp hnall g)
        apply hqn
        funext i
        cases hqi : q i with
        | none => rfl
        | some x =>
          obtain ⟨b,r⟩ := x
          obtain ⟨g,hg⟩ := hqf i b r hqi
          have hi := congrFun (h g) i
          simp [trim,hqi,hg] at hi
      obtain ⟨g,hg⟩ := hex
      have hzero := (hall g).resolve_left hg
      let y := actPoint act g q
      have hy : K y := ops.act_mem q g hq
      have hyo : opposite q y := trim_zero_opposite g q hzero
      have herase := ops.erase_mem p q y hp hy hsub hyo
      have hlt : card (erase p q) < m := hm ▸ erase_card_lt hsub hqn
      obtain ⟨z,hz,hzo⟩ := ih _ hlt _ rfl herase (subpoint_noFixed (erase_subpoint p q) hf)
      have hj := opposite_join_erase hsub hyo hzo
      exact ⟨join y z,ops.join_mem y z hy hz hj.1,hj.2⟩


/-- Delete precisely the active branches that are moved by some symmetry. -/
noncomputable def fixedPart (act : G → Fin n → B → B) (p : Point n B R) : Point n B R := by
  classical
  exact fun i => match p i with
    | none => none
    | some (b,r) => if ∀ g, act g i b = b then some (b,r) else none

theorem fixedPart_subpoint (p : Point n B R) : subpoint (fixedPart act p) p := by
  classical
  intro i
  cases hp : p i with
  | none => exact Or.inl (by simp [fixedPart,hp])
  | some x =>
    obtain ⟨b,r⟩ := x
    by_cases h : ∀ g, act g i b = b
    · exact Or.inr (by simp [fixedPart,hp,h])
    · exact Or.inl (by simp [fixedPart,hp,h])

theorem fixedPart_fixed (p : Point n B R) : fixed act (fixedPart act p) := by
  classical
  intro g
  funext i
  cases hp : p i with
  | none => simp [fixedPart,hp,actPoint]
  | some x =>
    obtain ⟨b,r⟩ := x
    by_cases h : ∀ g, act g i b = b
    · simp [fixedPart,hp,h,actPoint]
    · simp [fixedPart,hp,h,actPoint]

theorem fixedPart_of_fixed (p : Point n B R) (h : fixed act p) : fixedPart act p = p := by
  classical
  funext i
  cases hp : p i with
  | none => simp [fixedPart,hp]
  | some x =>
    obtain ⟨b,r⟩ := x
    have hb : ∀ g, act g i b = b := by
      intro g
      have hi := congrFun (h g) i
      simpa [actPoint,hp] using hi
    simp [fixedPart,hp,hb]

theorem fixedPart_trim (p : Point n B R) (g : G) :
    fixedPart act (trim act g p) = fixedPart act p := by
  classical
  funext i
  cases hp : p i with
  | none => simp [fixedPart,trim,hp]
  | some x =>
    obtain ⟨b,r⟩ := x
    by_cases h : ∀ a, act a i b = b
    · simp [fixedPart,trim,hp,h]
    · by_cases hg : act g i b = b <;> simp [fixedPart,trim,hp,h,hg]

theorem fixedPart_mem (ops : ClosedOps act K) (p : Point n B R) (hp : K p) :
    K (fixedPart act p) := by
  classical
  suffices H : ∀ m (p : Point n B R), card p = m → K p → K (fixedPart act p) from
    H (card p) p rfl hp
  intro m
  induction m using Nat.strongRecOn with
  | ind m ih =>
    intro p hm hp
    by_cases hf : fixed act p
    · rwa [fixedPart_of_fixed p hf]
    · obtain ⟨g,hg⟩ := Classical.not_forall.mp hf
      have hn : trim act g p ≠ p := fun h => hg ((trim_eq_iff g p).mp h)
      have hlt : card (trim act g p) < m := hm ▸ subpoint_card_lt (trim_subpoint g p) hn
      have ht := ih _ hlt _ rfl (ops.trim_mem p g hp)
      rwa [fixedPart_trim] at ht

theorem erase_fixedPart_noFixed (p : Point n B R) :
    noFixedCoord act (erase p (fixedPart act p)) := by
  classical
  intro i b r hi
  cases hp : p i with
  | none => simp [erase,fixedPart,hp] at hi
  | some x =>
    obtain ⟨c,s⟩ := x
    by_cases h : ∀ g, act g i c = c
    · simp [erase,fixedPart,hp,h] at hi
    · have he : c = b ∧ s = r := by simpa [erase,fixedPart,hp,h] using hi
      obtain ⟨g,hg⟩ := Classical.not_forall.mp h
      exact ⟨g,by simpa [← he.1] using hg⟩

/-- If the fixed part of a point admits an antipode in the cone, so does the
point itself. In particular a non-antipodal point projects to a nonzero
non-antipodal fixed point. -/
theorem opposite_of_fixedPart_opposite (ops : ClosedOps act K)
    (p y : Point n B R) (hp : K p) (hy : K y)
    (hyo : opposite (fixedPart act p) y) : ∃ z, K z ∧ opposite p z := by
  have hsub := fixedPart_subpoint (act := act) p
  have he := ops.erase_mem p (fixedPart act p) y hp hy hsub hyo
  obtain ⟨z,hz,hzo⟩ := opposite_of_noFixedCoord ops _ he (erase_fixedPart_noFixed p)
  have hj := opposite_join_erase hsub hyo hzo
  exact ⟨join y z,ops.join_mem y z hy hz hj.1,hj.2⟩

theorem nonopposite_fixedPart (ops : ClosedOps act K) (p : Point n B R)
    (hp : K p) (hno : ¬∃ y, K y ∧ opposite p y) :
    ∃ f, K f ∧ f ≠ zero ∧ fixed act f ∧ ¬∃ y, K y ∧ opposite f y := by
  let f := fixedPart act p
  have hfo : ¬∃ y, K y ∧ opposite f y := by
    intro h
    obtain ⟨y,hy,hyo⟩ := h
    exact hno (opposite_of_fixedPart_opposite ops p y hp hy hyo)
  have hfn : f ≠ zero := by
    intro hz
    apply hfo
    refine ⟨zero,ops.zero_mem,?_⟩
    rw [hz]
    exact fun _ => Or.inl ⟨rfl,rfl⟩
  exact ⟨f,fixedPart_mem ops p hp,hfn,fixedPart_fixed p,hfo⟩

#print axioms indivisible_mask
#print axioms opposite_of_noFixedCoord
#print axioms fixedPart_mem
#print axioms opposite_of_fixedPart_opposite
#print axioms nonopposite_fixedPart

end SplitCenter105
