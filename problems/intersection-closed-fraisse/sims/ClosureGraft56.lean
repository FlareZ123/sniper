import Std

namespace ClosureGraft56

abbrev PointSet := Nat → Prop
abbrev Family := PointSet → Prop

def incl (A B : PointSet) : Prop := ∀ x, A x → B x
infix:50 " ⊆ₛ " => incl

def meet (A B : PointSet) : PointSet := fun x => A x ∧ B x
infixl:70 " ∩ₛ " => meet

def join (A B : PointSet) : PointSet := fun x => A x ∨ B x
infixl:65 " ∪ₛ " => join

def empty : PointSet := fun _ => False

def seg (n : Nat) : PointSet := fun x => x < n

def mask (k : Nat) : PointSet := fun x => k.testBit x = true

def diff (A B : PointSet) : PointSet := fun x => A x ∧ ¬ B x

def img (f : Nat → Nat) (A : PointSet) : PointSet := fun y => ∃ x, A x ∧ f x = y

theorem set_ext {A B : PointSet} (h : ∀ x, A x ↔ B x) : A = B := funext (fun x => propext (h x))

theorem incl_refl (A : PointSet) : A ⊆ₛ A := fun _ h => h

theorem incl_trans {A B C : PointSet} (h : A ⊆ₛ B) (k : B ⊆ₛ C) : A ⊆ₛ C := fun x hx => k x (h x hx)

theorem meet_left (A B : PointSet) : A ∩ₛ B ⊆ₛ A := fun _ h => h.1

theorem meet_right (A B : PointSet) : A ∩ₛ B ⊆ₛ B := fun _ h => h.2

theorem meet_eq_left {A B : PointSet} (h : A ⊆ₛ B) : A ∩ₛ B = A := by
  apply set_ext; intro x; exact ⟨And.left, fun hx => ⟨hx,h x hx⟩⟩

theorem meet_eq_right {A B : PointSet} (h : B ⊆ₛ A) : A ∩ₛ B = B := by
  apply set_ext; intro x; exact ⟨And.right, fun hx => ⟨h x hx,hx⟩⟩

theorem seg_incl {a b : Nat} (h : a ≤ b) : seg a ⊆ₛ seg b := fun _ hx => Nat.lt_of_lt_of_le hx h

theorem img_incl {f : Nat → Nat} {A B : PointSet} (h : A ⊆ₛ B) : img f A ⊆ₛ img f B := by
  intro y ⟨x,hx,e⟩; exact ⟨x,h x hx,e⟩

theorem img_empty (f : Nat → Nat) : img f empty = empty := by
  apply set_ext; intro y; constructor
  · intro ⟨_,h,_⟩; exact h
  · intro h; exact False.elim h

theorem img_meet {f : Nat → Nat} {P A B : PointSet}
    (ha : A ⊆ₛ P) (hb : B ⊆ₛ P)
    (hinj : ∀ x y, P x → P y → f x = f y → x = y) :
    img f (A ∩ₛ B) = img f A ∩ₛ img f B := by
  apply set_ext; intro y; constructor
  · intro ⟨x,h,e⟩; exact ⟨⟨x,h.1,e⟩,⟨x,h.2,e⟩⟩
  · intro ⟨⟨x,hx,ex⟩,⟨z,hz,ez⟩⟩
    have he := hinj x z (ha x hx) (hb z hz) (ex.trans ez.symm)
    subst z; exact ⟨x,⟨hx,hz⟩,ex⟩

theorem img_cancel {f : Nat → Nat} {P A B : PointSet}
    (ha : A ⊆ₛ P) (hb : B ⊆ₛ P)
    (hinj : ∀ x y, P x → P y → f x = f y → x = y)
    (he : img f A = img f B) : A = B := by
  apply set_ext; intro x; constructor
  · intro hx
    have h : img f B (f x) := he ▸ (show img f A (f x) from ⟨x,hx,rfl⟩)
    obtain ⟨y,hy,ey⟩ := h
    have e := hinj y x (hb y hy) (ha x hx) ey
    simpa [e] using hy
  · intro hx
    have h : img f A (f x) := he.symm ▸ (show img f B (f x) from ⟨x,hx,rfl⟩)
    obtain ⟨y,hy,ey⟩ := h
    have e := hinj y x (ha y hy) (hb x hx) ey
    simpa [e] using hy

theorem mask_surj (n : Nat) (A : PointSet) (hA : A ⊆ₛ seg n) :
    ∃ k, k < 2^n ∧ mask k = A := by
  classical
  induction n generalizing A with
  | zero =>
    refine ⟨0,by decide,?_⟩
    apply set_ext; intro x; constructor
    · simp [mask]
    · intro hx; have := hA x hx; exact False.elim (Nat.not_lt_zero _ this)
  | succ n ih =>
    obtain ⟨k,hk,ek⟩ := ih (A ∩ₛ seg n) (meet_right _ _)
    let l := if A n then k ||| (2^n) else k
    have el : mask l = A := by
      apply set_ext; intro x
      have hxk : mask k x ↔ A x ∧ x < n := by rw [ek]; rfl
      by_cases hn : A n
      · have : mask l x ↔ mask k x ∨ n = x := by simp [l,hn,mask,Nat.testBit_or,Nat.testBit_two_pow]
        rw [this,hxk]; constructor
        · intro hx; rcases hx with hx | e
          · exact hx.1
          · simpa [←e] using hn
        · intro hx; have hlt : x < n+1 := hA x hx
          by_cases h : x < n
          · exact Or.inl ⟨hx,h⟩
          · exact Or.inr (by omega)
      · have : l = k := by simp [l,hn]
        rw [this,hxk]; constructor
        · exact And.left
        · intro hx; have hlt : x < n+1 := hA x hx
          refine ⟨hx,?_⟩
          by_cases h : x < n
          · exact h
          · have e : x = n := by omega
            exact False.elim (hn (e ▸ hx))
    refine ⟨l, Nat.lt_pow_two_of_testBit l ?_,el⟩
    intro i hi
    have hnot : ¬ A i := fun hx => Nat.not_lt_of_ge hi (hA i hx)
    have hx : ¬ mask l i := by rw [el]; exact hnot
    simpa [mask] using hx

structure Stage where
  n : Nat
  has : Family
  hasEmpty : has empty
  hasTop : has (seg n)
  bounded : ∀ A, has A → A ⊆ₛ seg n
  closed : ∀ A B, has A → has B → has (A ∩ₛ B)

structure Program where
  m : Nat
  pairs : List (Nat × Nat)

def Stage.initial : Stage where
  n := 0
  has := fun A => A = empty
  hasEmpty := rfl
  hasTop := by apply set_ext; intro x; simp [seg,empty]
  bounded := by intro A h x hx; subst A; exact False.elim hx
  closed := by intro A B ha hb; subst A; subst B; apply set_ext; intro x; simp [meet,empty]

noncomputable def oldTrace (C : Stage) (D : PointSet) : PointSet := by
  classical
  exact if C.has D then D else empty

theorem trace_has (C : Stage) (D : PointSet) : C.has (oldTrace C D) := by
  classical
  unfold oldTrace; split
  · assumption
  · exact C.hasEmpty

def fresh (n m : Nat) (E : PointSet) : PointSet :=
  fun y => ∃ x, E x ∧ x < m ∧ y = n+x

theorem fresh_disjoint (n m : Nat) (E : PointSet) {x : Nat} : fresh n m E x → ¬ seg n x := by
  intro ⟨j,_,_,e⟩ h; unfold seg at h; omega

theorem fresh_bounded (n m : Nat) (E : PointSet) : fresh n m E ⊆ₛ seg (n+m) := by
  intro x ⟨j,_,hj,e⟩; unfold seg; omega

noncomputable def gen (C : Stage) (p : Program) (d e : Nat) : PointSet :=
  oldTrace C (mask d) ∪ₛ fresh C.n p.m (mask e)

def Base (C : Stage) (p : Program) (A : PointSet) : Prop :=
  C.has A ∨ A = seg (C.n + p.m) ∨ ∃ d e, (d,e) ∈ p.pairs ∧ A = gen C p d e

inductive Hull (F : Family) : Family where
  | base {A} : F A → Hull F A
  | inter {A B} : Hull F A → Hull F B → Hull F (A ∩ₛ B)

theorem base_bounded (C : Stage) (p : Program) {A : PointSet} (h : Base C p A) : A ⊆ₛ seg (C.n+p.m) := by
  rcases h with h | h | ⟨d,e,_,h⟩
  · exact incl_trans (C.bounded A h) (seg_incl (by omega))
  · rw [h]; exact incl_refl _
  · rw [h]; intro x hx
    rcases hx with hx | hx
    · exact incl_trans (C.bounded _ (trace_has C _)) (seg_incl (by omega)) x hx
    · exact fresh_bounded _ _ _ x hx

def graft (C : Stage) (p : Program) : Stage where
  n := C.n+p.m
  has := Hull (Base C p)
  hasEmpty := Hull.base (Or.inl C.hasEmpty)
  hasTop := Hull.base (Or.inr (Or.inl rfl))
  bounded := by
    intro A h; induction h with
    | base h => exact base_bounded C p h
    | inter h k ih ik => exact incl_trans (meet_left _ _) ih
  closed := fun _ _ h k => Hull.inter h k

theorem graft_old_trace (C : Stage) (p : Program) {A : PointSet}
    (h : (graft C p).has A) : C.has (A ∩ₛ seg C.n) := by
  change Hull (Base C p) A at h
  induction h with
  | @base A h =>
    rcases h with h | h | ⟨d,e,_,h⟩
    · rw [meet_eq_left (C.bounded A h)]; exact h
    · rw [h,meet_eq_right (seg_incl (by omega))]; exact C.hasTop
    · rw [h]
      have eq : gen C p d e ∩ₛ seg C.n = oldTrace C (mask d) := by
        apply set_ext; intro x; constructor
        · intro ⟨hx,ht⟩; rcases hx with hx | hx
          · exact hx
          · exact False.elim (fresh_disjoint _ _ _ hx ht)
        · intro hx; exact ⟨Or.inl hx,C.bounded _ (trace_has C _) x hx⟩
      rw [eq]; exact trace_has C _
  | @inter A B ha hb iha ihb =>
    have eq : (A ∩ₛ B) ∩ₛ seg C.n = (A ∩ₛ seg C.n) ∩ₛ (B ∩ₛ seg C.n) := by
      apply set_ext; intro x; constructor
      · intro h; exact ⟨⟨h.1.1,h.2⟩,⟨h.1.2,h.2⟩⟩
      · intro h; exact ⟨⟨h.1.1,h.2.1⟩,h.1.2⟩
    rw [eq]; exact C.closed _ _ iha ihb

structure Extends (C D : Stage) : Prop where
  size : C.n ≤ D.n
  exactOld : ∀ A, A ⊆ₛ seg C.n → (C.has A ↔ D.has A)

theorem Extends.refl (C : Stage) : Extends C C := ⟨Nat.le_refl _,fun _ _ => Iff.rfl⟩

theorem Extends.trans {C D E : Stage} (h : Extends C D) (k : Extends D E) : Extends C E :=
  ⟨Nat.le_trans h.size k.size, fun A ha => (h.exactOld A ha).trans (k.exactOld A (incl_trans ha (seg_incl h.size)))⟩

theorem Extends.inc {C D : Stage} (h : Extends C D) {A : PointSet} (ha : C.has A) : D.has A :=
  (h.exactOld A (C.bounded A ha)).mp ha

theorem graft_extends (C : Stage) (p : Program) : Extends C (graft C p) := by
  constructor
  · simp [graft]
  · intro A hA; constructor
    · intro h; exact Hull.base (Or.inl h)
    · intro h; have h' := graft_old_trace C p h
      rwa [meet_eq_left hA] at h'

structure FinFamily where
  P : PointSet
  bound : Nat
  boundedP : P ⊆ₛ seg bound
  has : Family
  hasEmpty : has empty
  hasTop : has P
  bounded : ∀ A, has A → A ⊆ₛ P
  closed : ∀ A B, has A → has B → has (A ∩ₛ B)

-- A point-induced isomorphism of lower ideals. Both anchors are assumed closed separately.
structure LocalIso (F G : Family) (A B : PointSet) where
  f : Nat → Nat
  g : Nat → Nat
  fwd : ∀ x, A x → B (f x)
  bwd : ∀ y, B y → A (g y)
  gf : ∀ x, A x → g (f x) = x
  fg : ∀ y, B y → f (g y) = y
  exactIdeals : ∀ S, S ⊆ₛ A → (F S ↔ G (img f S))

theorem LocalIso.inj {F G A B} (i : LocalIso F G A B) : ∀ x y, A x → A y → i.f x = i.f y → x = y := by
  intro x y hx hy e; have h := congrArg i.g e; rw [i.gf x hx,i.gf y hy] at h; exact h

theorem LocalIso.image_anchor {F G A B} (i : LocalIso F G A B) : img i.f A = B := by
  apply set_ext; intro y; constructor
  · intro ⟨x,hx,e⟩; rw [←e]; exact i.fwd x hx
  · intro hy; exact ⟨i.g y,i.bwd y hy,i.fg y hy⟩

theorem LocalIso.symm_image {F G A B} (i : LocalIso F G A B) {T : PointSet} (hT : T ⊆ₛ B) : img i.f (img i.g T) = T := by
  apply set_ext; intro y; constructor
  · intro ⟨x,⟨z,hz,e⟩,ex⟩; subst x; rw [i.fg z (hT z hz)] at ex; rwa [←ex]
  · intro hy; exact ⟨i.g y,⟨y,hy,rfl⟩,i.fg y (hT y hy)⟩

def LocalIso.symm {F G A B} (i : LocalIso F G A B) : LocalIso G F B A where
  f := i.g
  g := i.f
  fwd := i.bwd
  bwd := i.fwd
  gf := i.fg
  fg := i.gf
  exactIdeals := by
    intro T hT
    have ht : img i.g T ⊆ₛ A := by intro x ⟨y,hy,e⟩; rw [←e]; exact i.bwd y (hT y hy)
    have h := i.exactIdeals _ ht
    rw [i.symm_image hT] at h
    exact h.symm

-- A finite family can be enumerated as a list of predicates on its bounded ground.
noncomputable def FinFamily.words (F : FinFamily) : List PointSet := by
  classical
  exact ((List.range (2^F.bound)).map mask).filter (fun S => decide (F.has S))

theorem FinFamily.mem_words (F : FinFamily) (S : PointSet) : S ∈ F.words ↔ F.has S := by
  classical
  unfold FinFamily.words; simp only [List.mem_filter,List.mem_map,List.mem_range,decide_eq_true_eq]
  constructor
  · exact And.right
  · intro h
    obtain ⟨k,hk,ek⟩ := mask_surj F.bound S (incl_trans (F.bounded S h) F.boundedP)
    exact ⟨⟨k,hk,ek⟩,h⟩

noncomputable def code (A : PointSet) (b : Nat) (h : A ⊆ₛ seg b) : Nat :=
  Classical.choose (mask_surj b A h)

theorem code_mask (A : PointSet) (b : Nat) (h : A ⊆ₛ seg b) : mask (code A b h) = A :=
  (Classical.choose_spec (mask_surj b A h)).2

theorem image_old_bounded {F G A B} (i : LocalIso F G A B) (b : Nat)
    (hb : B ⊆ₛ seg b) (S : PointSet) : img i.f (S ∩ₛ A) ⊆ₛ seg b := by
  intro y ⟨x,hx,e⟩; rw [←e]; exact hb _ (i.fwd _ hx.2)

theorem diff_bounded {F : FinFamily} {A S : PointSet} (h : S ⊆ₛ F.P) : diff S A ⊆ₛ seg F.bound :=
  fun x hx => F.boundedP x (h x hx.1)

-- Encode each member as a pair of finite masks; use zero for nonmembers.
noncomputable def wordPair (F : FinFamily) {G A B} (i : LocalIso F.has G A B)
    (b : Nat) (hb : B ⊆ₛ seg b) (S : PointSet) : Nat × Nat := by
  classical
  exact if h : F.has S then
    (code (img i.f (S ∩ₛ A)) b (image_old_bounded i b hb S),
     code (diff S A) F.bound (diff_bounded (F.bounded S h)))
  else (0,0)

noncomputable def attachProgram (F : FinFamily) {G A B} (i : LocalIso F.has G A B)
    (b : Nat) (hb : B ⊆ₛ seg b) : Program :=
  ⟨F.bound, F.words.map (wordPair F i b hb)⟩

theorem wordPair_masks (F : FinFamily) {G A B} (i : LocalIso F.has G A B)
    (b : Nat) (hb : B ⊆ₛ seg b) {S : PointSet} (h : F.has S) :
    mask (wordPair F i b hb S).1 = img i.f (S ∩ₛ A) ∧
    mask (wordPair F i b hb S).2 = diff S A := by
  classical
  simp [wordPair,h,code_mask]

noncomputable def newMap {F G A B} (i : LocalIso F G A B) (n : Nat) (x : Nat) : Nat := by
  classical
  exact if A x then i.f x else n+x

def newInv {F G A B} (i : LocalIso F G A B) (n : Nat) (y : Nat) : Nat :=
  if y < n then i.g y else y-n

theorem newMap_old {F G A B} (i : LocalIso F G A B) (n : Nat) {x : Nat} (hx : A x) :
    newMap i n x = i.f x := by
  classical
  simp [newMap,hx]

theorem newMap_new {F G A B} (i : LocalIso F G A B) (n : Nat) {x : Nat} (hx : ¬ A x) :
    newMap i n x = n+x := by
  classical
  simp [newMap,hx]

theorem newInv_left {F G A B} (i : LocalIso F G A B) (n : Nat) (hB : B ⊆ₛ seg n) (x : Nat) :
    newInv i n (newMap i n x) = x := by
  classical
  by_cases hx : A x
  · rw [newMap_old i n hx]
    have hlt : i.f x < n := hB _ (i.fwd _ hx)
    simp [newInv,hlt,i.gf _ hx]
  · rw [newMap_new i n hx]
    have hn : ¬ n+x < n := by omega
    simp [newInv,hn]

theorem newMap_inj {F G A B} (i : LocalIso F G A B) (n : Nat) (hB : B ⊆ₛ seg n) (x y : Nat)
    (h : newMap i n x = newMap i n y) : x = y := by
  have e := congrArg (newInv i n) h
  rw [newInv_left i n hB,newInv_left i n hB] at e
  exact e

theorem newMap_split {F G A B} (i : LocalIso F G A B) (n m : Nat) {S : PointSet} (hS : S ⊆ₛ seg m) :
    img (newMap i n) S = img i.f (S ∩ₛ A) ∪ₛ fresh n m (diff S A) := by
  classical
  apply set_ext; intro y; constructor
  · intro ⟨x,hx,e⟩
    by_cases ha : A x
    · exact Or.inl ⟨x,⟨hx,ha⟩,(newMap_old i n ha).symm.trans e⟩
    · exact Or.inr ⟨x,⟨hx,ha⟩,hS x hx, e.symm.trans (newMap_new i n ha)⟩
  · intro h; rcases h with ⟨x,hx,e⟩ | ⟨x,hx,_,e⟩
    · exact ⟨x,hx.1,(newMap_old i n hx.2).trans e⟩
    · exact ⟨x,hx.1,(newMap_new i n hx.2).trans e.symm⟩

theorem newMap_trace {F G A B} (i : LocalIso F G A B) (n m : Nat) (hB : B ⊆ₛ seg n)
    {P : PointSet} (hA : A ⊆ₛ P) (hP : P ⊆ₛ seg m) :
    img (newMap i n) P ∩ₛ seg n = B := by
  rw [newMap_split i n m hP,meet_eq_right hA,i.image_anchor]
  apply set_ext; intro x; constructor
  · intro ⟨h,hx⟩; rcases h with h | h
    · exact h
    · exact False.elim (fresh_disjoint _ _ _ h hx)
  · intro h; exact ⟨Or.inl h,hB _ h⟩

theorem old_image_eq_new {F G A B} (i : LocalIso F G A B) (n : Nat) {S : PointSet} (hS : S ⊆ₛ A) :
    img i.f S = img (newMap i n) S := by
  apply set_ext; intro y; constructor
  · intro ⟨x,hx,e⟩; exact ⟨x,hx,(newMap_old i n (hS x hx)).trans e⟩
  · intro ⟨x,hx,e⟩; exact ⟨x,hx,(newMap_old i n (hS x hx)).symm.trans e⟩

theorem gen_word_eq (F : FinFamily) {G A B} (i : LocalIso F.has G A B)
    (b : Nat) (hb : B ⊆ₛ seg b) (C : Stage) (hA : F.has A)
    (agree : ∀ T, T ⊆ₛ B → (C.has T ↔ G T)) {S : PointSet} (hS : F.has S) :
    gen C (attachProgram F i b hb) (wordPair F i b hb S).1 (wordPair F i b hb S).2 =
      img (newMap i C.n) S := by
  classical
  have hD : C.has (img i.f (S ∩ₛ A)) := by
    have hb' : img i.f (S ∩ₛ A) ⊆ₛ B := by
      intro y ⟨x,hx,e⟩; rw [←e]; exact i.fwd _ hx.2
    exact (agree _ hb').mpr ((i.exactIdeals _ (meet_right _ _)).mp (F.closed _ _ hS hA))
  unfold gen
  rw [(wordPair_masks F i b hb hS).1,(wordPair_masks F i b hb hS).2]
  simp only [oldTrace,hD,ite_eq_left,attachProgram]
  exact (newMap_split i C.n F.bound (incl_trans (F.bounded S hS) F.boundedP)).symm

theorem graft_attachment (F : FinFamily) {G A B} (i : LocalIso F.has G A B)
    (b : Nat) (hb : B ⊆ₛ seg b) (hA : F.has A) (C : Stage) (hB : C.has B)
    (agree : ∀ T, T ⊆ₛ B → (C.has T ↔ G T)) :
    let p := attachProgram F i b hb
    let Q := img (newMap i C.n) F.P
    (graft C p).has Q ∧
    ∃ j : LocalIso F.has (graft C p).has F.P Q,
      ∀ x, A x → j.f x = i.f x := by
  classical
  dsimp only
  let p := attachProgram F i b hb
  let f := newMap i C.n
  let g := newInv i C.n
  let Q := img f F.P
  have hn := C.bounded B hB
  have hAP := F.bounded A hA
  have hf : ∀ x y, F.P x → F.P y → f x = f y → x = y := by
    intro x y _ _ h; exact newMap_inj i C.n hn x y h
  have images : ∀ S, F.has S → (graft C p).has (img f S) := by
    intro S hS
    let w := wordPair F i b hb S
    have hw : w ∈ p.pairs := List.mem_map.mpr ⟨S,(F.mem_words S).mpr hS,rfl⟩
    have he := gen_word_eq F i b hb C hA agree hS
    change gen C p w.1 w.2 = img f S at he
    rw [←he]
    exact Hull.base (Or.inr (Or.inr ⟨w.1,w.2,by simpa using hw,rfl⟩))
  have hQ : (graft C p).has Q := images _ F.hasTop
  have traces : ∀ T, (graft C p).has T → ∃ S, F.has S ∧ T ∩ₛ Q = img f S := by
    intro T hT
    change Hull (Base C p) T at hT
    induction hT with
    | @base T ht =>
      rcases ht with ht | ht | ⟨d,e,hde,ht⟩
      · let R := T ∩ₛ B
        have hR : C.has R := C.closed _ _ ht hB
        have hRB : R ⊆ₛ B := meet_right _ _
        let S := img i.g R
        have hSA : S ⊆ₛ A := by
          intro x ⟨y,hy,ey⟩; rw [←ey]; exact i.bwd _ (hRB y hy)
        have hS : F.has S := by
          apply (i.exactIdeals S hSA).mpr
          rw [i.symm_image hRB]
          exact (agree _ hRB).mp hR
        refine ⟨S,hS,?_⟩
        have htrace : Q ∩ₛ seg C.n = B := newMap_trace i C.n F.bound hn hAP F.boundedP
        have he : T ∩ₛ Q = R := by
          apply set_ext; intro x; constructor
          · intro hx
            have hxB : B x := htrace ▸ (show (Q ∩ₛ seg C.n) x from ⟨hx.2,C.bounded T ht x hx.1⟩)
            exact ⟨hx.1,hxB⟩
          · intro hx
            have hxQ : (Q ∩ₛ seg C.n) x := htrace.symm ▸ (show B x from hx.2)
            exact ⟨hx.1,hxQ.1⟩
        rw [he,←old_image_eq_new i C.n hSA,i.symm_image hRB]
      · refine ⟨F.P,F.hasTop,?_⟩
        have hqb : Q ⊆ₛ seg (C.n + p.m) := (graft C p).bounded Q hQ
        rw [ht,meet_eq_right hqb]
      · obtain ⟨S,hS,he⟩ := List.mem_map.mp hde
        have hm := gen_word_eq F i b hb C hA agree ((F.mem_words S).mp hS)
        have heq : gen C p d e = img f S := by
          have hd : (wordPair F i b hb S).1 = d := congrArg Prod.fst he
          have he' : (wordPair F i b hb S).2 = e := congrArg Prod.snd he
          rw [←hd,←he']
          exact hm
        refine ⟨S,(F.mem_words S).mp hS,?_⟩
        rw [ht,heq,meet_eq_left (img_incl (F.bounded _ ((F.mem_words S).mp hS)))]
    | @inter T R ht hr iht ihr =>
      obtain ⟨S,hS,eS⟩ := iht
      obtain ⟨V,hV,eV⟩ := ihr
      refine ⟨S ∩ₛ V,F.closed _ _ hS hV,?_⟩
      have he : (T ∩ₛ R) ∩ₛ Q = (T ∩ₛ Q) ∩ₛ (R ∩ₛ Q) := by
        apply set_ext; intro x; constructor
        · intro h; exact ⟨⟨h.1.1,h.2⟩,⟨h.1.2,h.2⟩⟩
        · intro h; exact ⟨⟨h.1.1,h.2.1⟩,h.1.2⟩
      rw [he,eS,eV,←img_meet (F.bounded _ hS) (F.bounded _ hV) hf]
  refine ⟨hQ,?_⟩
  let j : LocalIso F.has (graft C p).has F.P Q := {
    f := f
    g := g
    fwd := fun x hx => ⟨x,hx,rfl⟩
    bwd := by
      intro y ⟨x,hx,he⟩
      rw [←he]
      change F.P (newInv i C.n (newMap i C.n x))
      rw [newInv_left i C.n hn]
      exact hx
    gf := fun x _ => newInv_left i C.n hn x
    fg := by
      intro y ⟨x,hx,he⟩
      rw [←he]
      change newMap i C.n (newInv i C.n (newMap i C.n x)) = newMap i C.n x
      rw [newInv_left i C.n hn]
    exactIdeals := by
      intro S hS; constructor
      · exact images S
      · intro h
        obtain ⟨V,hV,hVeq⟩ := traces _ h
        rw [meet_eq_left (img_incl hS)] at hVeq
        rw [img_cancel hS (F.bounded _ hV) hf hVeq]
        exact hV
  }
  exact ⟨j,fun x hx => newMap_old i C.n hx⟩

-- A deterministic schedule: every finite word of bounded symbols is visited.
def wordsLen {α : Type} (alphabet : List α) : Nat → List (List α)
  | 0 => [[]]
  | n+1 => alphabet.flatMap (fun a => (wordsLen alphabet n).map (fun w => a::w))

theorem wordsLen_complete {α : Type} (alphabet : List α) (w : List α)
    (h : ∀ a, a ∈ w → a ∈ alphabet) : w ∈ wordsLen alphabet w.length := by
  induction w with
  | nil => simp [wordsLen]
  | cons a w ih =>
    have ha := h a (by simp)
    have hw := ih (fun x hx => h x (by simp [hx]))
    apply List.mem_flatMap.mpr
    exact ⟨a,ha,List.mem_map.mpr ⟨w,hw,rfl⟩⟩

def alphabet (N : Nat) : List (Nat × Nat) :=
  (List.range N).flatMap (fun d => (List.range N).map (fun e => (d,e)))

theorem alphabet_mem {N : Nat} {w : Nat × Nat} (h : w.1 < N ∧ w.2 < N) : w ∈ alphabet N := by
  exact List.mem_flatMap.mpr ⟨w.1,List.mem_range.mpr h.1,List.mem_map.mpr ⟨w.2,List.mem_range.mpr h.2,by cases w; rfl⟩⟩

def programs (N : Nat) : List Program :=
  (List.range (N+1)).flatMap (fun m =>
    (List.range (N+1)).flatMap (fun l =>
      (wordsLen (alphabet N) l).map (fun w => ⟨m,w⟩)))

theorem pairs_bound (w : List (Nat × Nat)) : ∃ n, ∀ N, n ≤ N → ∀ a, a ∈ w → a.1 < N ∧ a.2 < N := by
  induction w with
  | nil => exact ⟨0,fun _ _ _ h => False.elim (List.not_mem_nil h)⟩
  | cons a w ih =>
    obtain ⟨n,hn⟩ := ih
    refine ⟨max n (max a.1 a.2+1),?_⟩
    intro N hN z hz
    rcases List.mem_cons.mp hz with he | hmem
    · subst z
      have h1 := Nat.le_max_left a.1 a.2
      have h2 := Nat.le_max_right a.1 a.2
      have h3 := Nat.le_max_right n (max a.1 a.2+1)
      omega
    · exact hn N (Nat.le_trans (Nat.le_max_left _ _) hN) z hmem

theorem programs_eventually (p : Program) : ∃ n, ∀ N, n ≤ N → p ∈ programs N := by
  obtain ⟨n,hn⟩ := pairs_bound p.pairs
  refine ⟨max n (max p.m p.pairs.length),?_⟩
  intro N hN
  have hnN := Nat.le_trans (Nat.le_max_left n _) hN
  have hm := Nat.le_trans (Nat.le_max_left p.m p.pairs.length) (Nat.le_trans (Nat.le_max_right n _) hN)
  have hl := Nat.le_trans (Nat.le_max_right p.m p.pairs.length) (Nat.le_trans (Nat.le_max_right n _) hN)
  apply List.mem_flatMap.mpr
  refine ⟨p.m,List.mem_range.mpr (by omega),List.mem_flatMap.mpr ⟨p.pairs.length,List.mem_range.mpr (by omega),?_⟩⟩
  exact List.mem_map.mpr ⟨p.pairs,wordsLen_complete _ _ (fun a ha => alphabet_mem (hn N hnN a ha)),by cases p; rfl⟩

def runBatch (C : Stage) : List Program → Stage
  | [] => C
  | p::ps => runBatch (graft C p) ps

theorem batch_extends (C : Stage) (ps : List Program) : Extends C (runBatch C ps) := by
  induction ps generalizing C with
  | nil => exact Extends.refl C
  | cons p ps ih => exact (graft_extends C p).trans (ih (graft C p))

theorem batch_visits (C : Stage) (ps : List Program) (p : Program) (hp : p ∈ ps) :
    ∃ D, Extends C D ∧ Extends (graft D p) (runBatch C ps) := by
  induction ps generalizing C with
  | nil => exact False.elim (List.not_mem_nil hp)
  | cons q qs ih =>
    rcases List.mem_cons.mp hp with he | ht
    · subst q; exact ⟨C,Extends.refl C,batch_extends (graft C p) qs⟩
    · obtain ⟨D,hD,hE⟩ := ih (graft C q) ht
      exact ⟨D,(graft_extends C q).trans hD,hE⟩

def dummy : Program := ⟨1,[]⟩

def state : Nat → Stage
  | 0 => Stage.initial
  | k+1 => runBatch (graft (state k) dummy) (programs k)

theorem state_succ (k : Nat) : Extends (state k) (state (k+1)) :=
  (graft_extends (state k) dummy).trans (batch_extends (graft (state k) dummy) (programs k))

theorem state_extends {a b : Nat} (h : a ≤ b) : Extends (state a) (state b) := by
  induction b generalizing a with
  | zero =>
    have e : a = 0 := by omega
    subst a
    exact Extends.refl _
  | succ b ih =>
    by_cases e : a = b+1
    · subst a; exact Extends.refl _
    · exact (ih (by omega)).trans (state_succ b)

theorem state_grows (k : Nat) : k ≤ (state k).n := by
  induction k with
  | zero => exact Nat.zero_le _
  | succ k ih =>
    have h := (batch_extends (graft (state k) dummy) (programs k)).size
    change (state k).n+1 ≤ (state (k+1)).n at h
    omega

def U : Family := fun S => ∃ k, (state k).has S

theorem U_finite {S : PointSet} (h : U S) : ∃ n, S ⊆ₛ seg n := by
  obtain ⟨k,hk⟩ := h; exact ⟨(state k).n,(state k).bounded S hk⟩

theorem U_countable {S : PointSet} (h : U S) : ∃ c, mask c = S := by
  obtain ⟨n,hn⟩ := U_finite h
  obtain ⟨c,_,hc⟩ := mask_surj n S hn
  exact ⟨c,hc⟩

theorem U_empty : U empty := ⟨0,(state 0).hasEmpty⟩

theorem U_meet {S T : PointSet} (hS : U S) (hT : U T) : U (S ∩ₛ T) := by
  obtain ⟨k,hk⟩ := hS
  obtain ⟨l,hl⟩ := hT
  let n := max k l
  exact ⟨n,(state n).closed _ _ ((state_extends (Nat.le_max_left k l)).inc hk) ((state_extends (Nat.le_max_right k l)).inc hl)⟩

theorem U_cofinal (n : Nat) : ∃ T, U T ∧ seg n ⊆ₛ T :=
  ⟨seg (state n).n,⟨n,(state n).hasTop⟩,seg_incl (state_grows n)⟩

theorem state_exact (k : Nat) {S : PointSet} (hS : S ⊆ₛ seg (state k).n) : (state k).has S ↔ U S := by
  constructor
  · intro h; exact ⟨k,h⟩
  · intro ⟨l,hl⟩
    by_cases h : l ≤ k
    · exact (state_extends h).inc hl
    · exact ((state_extends (show k ≤ l by omega)).exactOld S hS).mpr hl

theorem intermediate_exact (C : Stage) (k : Nat) (hC : Extends C (state k)) {S : PointSet}
    (hS : S ⊆ₛ seg C.n) : C.has S ↔ U S :=
  (hC.exactOld S hS).trans (state_exact k (incl_trans hS (seg_incl hC.size)))

theorem program_after (p : Program) (k : Nat) :
    ∃ C l, Extends (state k) C ∧ Extends (graft C p) (state l) := by
  obtain ⟨n,hn⟩ := programs_eventually p
  let j := max k n
  have hp := hn j (Nat.le_max_right k n)
  obtain ⟨C,hC,hE⟩ := batch_visits (graft (state j) dummy) (programs j) p hp
  exact ⟨C,j+1,((state_extends (Nat.le_max_left k n)).trans (graft_extends _ dummy)).trans hC,hE⟩

-- Global extension property, with the original point map preserved.
theorem U_extension (F : FinFamily) {A B : PointSet} (hA : F.has A) (hB : U B)
    (i : LocalIso F.has U A B) :
    ∃ Q, U Q ∧ ∃ j : LocalIso F.has U F.P Q, ∀ x, A x → j.f x = i.f x := by
  obtain ⟨k,hk⟩ := hB
  let b := (state k).n
  have hb : B ⊆ₛ seg b := (state k).bounded B hk
  let p := attachProgram F i b hb
  obtain ⟨C,l,hC,hE⟩ := program_after p k
  have hcB := hC.inc hk
  have cfinal := (graft_extends C p).trans hE
  have agree : ∀ T, T ⊆ₛ B → (C.has T ↔ U T) := fun T ht =>
    intermediate_exact C l cfinal (incl_trans ht (C.bounded B hcB))
  obtain ⟨hQ,j,hj⟩ := graft_attachment F i b hb hA C hcB agree
  let Q := img (newMap i C.n) F.P
  refine ⟨Q,⟨l,hE.inc hQ⟩,?_⟩
  let j' : LocalIso F.has U F.P Q := {
    f := j.f
    g := j.g
    fwd := j.fwd
    bwd := j.bwd
    gf := j.gf
    fg := j.fg
    exactIdeals := by
      intro S hS
      have hI : img j.f S ⊆ₛ Q := by
        intro y ⟨x,hx,e⟩; rw [←e]; exact j.fwd _ (hS x hx)
      exact (j.exactIdeals S hS).trans (intermediate_exact (graft C p) l hE (incl_trans hI ((graft C p).bounded Q hQ)))
  }
  exact ⟨j',hj⟩

-- Universality is extension from the empty anchor, with no point singleton assumption.
theorem U_universal (F : FinFamily) : ∃ Q, U Q ∧ Nonempty (LocalIso F.has U F.P Q) := by
  let i : LocalIso F.has U empty empty := {
    f := id
    g := id
    fwd := fun _ h => h
    bwd := fun _ h => h
    gf := fun _ _ => rfl
    fg := fun _ _ => rfl
    exactIdeals := by
      intro S hS
      have he : S = empty := set_ext (fun x => ⟨hS x,False.elim⟩)
      subst S
      rw [img_empty]
      exact ⟨fun _ => U_empty,fun _ => F.hasEmpty⟩
  }
  obtain ⟨Q,hQ,j,_⟩ := U_extension F F.hasEmpty U_empty i
  exact ⟨Q,hQ,⟨j⟩⟩

-- Back-and-forth on closed finite anchors.
structure Partial where
  A : PointSet
  B : PointSet
  hA : U A
  hB : U B
  iso : LocalIso U U A B

def Partial.symm (p : Partial) : Partial := ⟨p.B,p.A,p.hB,p.hA,p.iso.symm⟩

structure Refines (p q : Partial) : Prop where
  leftIncl : p.A ⊆ₛ q.A
  rightIncl : p.B ⊆ₛ q.B
  fAgree : ∀ x, p.A x → q.iso.f x = p.iso.f x
  gAgree : ∀ y, p.B y → q.iso.g y = p.iso.g y

theorem Refines.refl (p : Partial) : Refines p p :=
  ⟨incl_refl _,incl_refl _,fun _ _ => rfl,fun _ _ => rfl⟩
theorem Refines.trans {p q r : Partial} (h : Refines p q) (k : Refines q r) : Refines p r :=
  ⟨incl_trans h.leftIncl k.leftIncl,incl_trans h.rightIncl k.rightIncl,
   fun x hx => (k.fAgree x (h.leftIncl x hx)).trans (h.fAgree x hx),
   fun y hy => (k.gAgree y (h.rightIncl y hy)).trans (h.gAgree y hy)⟩
theorem Refines.symm {p q : Partial} (h : Refines p q) : Refines p.symm q.symm :=
  ⟨h.rightIncl,h.leftIncl,h.gAgree,h.fAgree⟩

theorem refine_from_f {p q : Partial} (hA : p.A ⊆ₛ q.A)
    (h : ∀ x, p.A x → q.iso.f x = p.iso.f x) : Refines p q := by
  have hB : p.B ⊆ₛ q.B := by
    intro y hy
    have hx := p.iso.bwd y hy
    have hf := q.iso.fwd (p.iso.g y) (hA _ hx)
    rwa [h _ hx,p.iso.fg _ hy] at hf
  refine ⟨hA,hB,h,?_⟩
  intro y hy
  have hx := p.iso.bwd y hy
  have hf := q.iso.gf (p.iso.g y) (hA _ hx)
  rwa [h _ hx,p.iso.fg _ hy] at hf

def restrictFamily (P : PointSet) (b : Nat) (hP : P ⊆ₛ seg b) (h : U P) : FinFamily where
  P := P
  bound := b
  boundedP := hP
  has := fun S => U S ∧ S ⊆ₛ P
  hasEmpty := ⟨U_empty,fun _ hx => False.elim hx⟩
  hasTop := ⟨h,incl_refl P⟩
  bounded := fun _ h => h.2
  closed := fun _ _ h k => ⟨U_meet h.1 k.1,incl_trans (meet_left _ _) h.2⟩

theorem forward_refine (p : Partial) (n : Nat) : ∃ q, Refines p q ∧ seg n ⊆ₛ q.A := by
  obtain ⟨a,ha⟩ := U_finite p.hA
  obtain ⟨P,hP,hseg⟩ := U_cofinal (max a n)
  obtain ⟨b,hb⟩ := U_finite hP
  have hAP : p.A ⊆ₛ P := incl_trans (incl_trans ha (seg_incl (Nat.le_max_left a n))) hseg
  have hNP : seg n ⊆ₛ P := incl_trans (seg_incl (Nat.le_max_right a n)) hseg
  let F := restrictFamily P b hb hP
  let i : LocalIso F.has U p.A p.B := {
    f := p.iso.f
    g := p.iso.g
    fwd := p.iso.fwd
    bwd := p.iso.bwd
    gf := p.iso.gf
    fg := p.iso.fg
    exactIdeals := by
      intro S hS
      have hs := p.iso.exactIdeals S hS
      exact ⟨fun h => hs.mp h.1,fun h => ⟨hs.mpr h,incl_trans hS hAP⟩⟩
  }
  have hFA : F.has p.A := ⟨p.hA,hAP⟩
  obtain ⟨Q,hQ,j,hj⟩ := U_extension F hFA p.hB i
  let j' : LocalIso U U P Q := {
    f := j.f
    g := j.g
    fwd := j.fwd
    bwd := j.bwd
    gf := j.gf
    fg := j.fg
    exactIdeals := by
      intro S hS
      have h := j.exactIdeals S hS
      exact ⟨fun hs => h.mp ⟨hs,hS⟩,fun hs => (h.mpr hs).1⟩
  }
  let q : Partial := ⟨P,Q,hP,hQ,j'⟩
  exact ⟨q,refine_from_f hAP hj,hNP⟩

theorem both_refine (p : Partial) (n : Nat) : ∃ q, Refines p q ∧ seg n ⊆ₛ q.A ∧ seg n ⊆ₛ q.B := by
  obtain ⟨q,hq,hqn⟩ := forward_refine p n
  obtain ⟨r,hr,hrn⟩ := forward_refine q.symm n
  have hqr : Refines q r.symm := hr.symm
  exact ⟨r.symm,hq.trans hqr,incl_trans hqn hqr.leftIncl,hrn⟩

noncomputable def nextPartial (p : Partial) (n : Nat) : Partial := Classical.choose (both_refine p n)
theorem next_spec (p : Partial) (n : Nat) :
    Refines p (nextPartial p n) ∧ seg n ⊆ₛ (nextPartial p n).A ∧ seg n ⊆ₛ (nextPartial p n).B :=
  Classical.choose_spec (both_refine p n)

noncomputable def chain (p : Partial) : Nat → Partial
  | 0 => p
  | n+1 => nextPartial (chain p n) (n+1)

theorem chain_refines (p : Partial) {a b : Nat} (h : a ≤ b) : Refines (chain p a) (chain p b) := by
  induction b generalizing a with
  | zero =>
    have e : a = 0 := by omega
    subst a; exact Refines.refl _
  | succ b ih =>
    by_cases e : a = b+1
    · subst a; exact Refines.refl _
    · exact (ih (by omega)).trans (next_spec (chain p b) (b+1)).1

theorem chain_cover (p : Partial) (n : Nat) : seg n ⊆ₛ (chain p n).A ∧ seg n ⊆ₛ (chain p n).B := by
  cases n with
  | zero => exact ⟨fun x hx => False.elim (Nat.not_lt_zero x hx),fun x hx => False.elim (Nat.not_lt_zero x hx)⟩
  | succ n => exact (next_spec (chain p n) (n+1)).2

noncomputable def permF (p : Partial) (x : Nat) : Nat := (chain p (x+1)).iso.f x
noncomputable def permG (p : Partial) (y : Nat) : Nat := (chain p (y+1)).iso.g y

theorem permF_agree (p : Partial) (k : Nat) {x : Nat} (h : (chain p k).A x) : permF p x = (chain p k).iso.f x := by
  have hx : (chain p (x+1)).A x := (chain_cover p (x+1)).1 x (by unfold seg; omega)
  let m := max k (x+1)
  have hkm := chain_refines p (Nat.le_max_left k (x+1))
  have hxm := chain_refines p (Nat.le_max_right k (x+1))
  exact (hxm.fAgree x hx).symm.trans (hkm.fAgree x h)

theorem permG_agree (p : Partial) (k : Nat) {y : Nat} (h : (chain p k).B y) : permG p y = (chain p k).iso.g y := by
  have hy : (chain p (y+1)).B y := (chain_cover p (y+1)).2 y (by unfold seg; omega)
  have hkm := chain_refines p (Nat.le_max_left k (y+1))
  have hym := chain_refines p (Nat.le_max_right k (y+1))
  exact (hym.gAgree y hy).symm.trans (hkm.gAgree y h)

theorem perm_left_inverse (p : Partial) (x : Nat) : permG p (permF p x) = x := by
  let k := x+1
  have hx := (chain_cover p k).1 x (show x < k by omega)
  have hy := (chain p k).iso.fwd x hx
  rw [permF_agree p k hx,permG_agree p k hy,(chain p k).iso.gf x hx]

theorem perm_right_inverse (p : Partial) (y : Nat) : permF p (permG p y) = y := by
  let k := y+1
  have hy := (chain_cover p k).2 y (show y < k by omega)
  have hx := (chain p k).iso.bwd y hy
  rw [permG_agree p k hy,permF_agree p k hx,(chain p k).iso.fg y hy]

theorem img_eq_of_agree {f g : Nat → Nat} {S : PointSet} (h : ∀ x, S x → f x = g x) : img f S = img g S := by
  apply set_ext; intro y; constructor
  · intro ⟨x,hx,e⟩; exact ⟨x,hx,(h x hx).symm.trans e⟩
  · intro ⟨x,hx,e⟩; exact ⟨x,hx,(h x hx).trans e⟩

theorem permF_preserves (p : Partial) {S : PointSet} (h : U S) : U (img (permF p) S) := by
  obtain ⟨n,hn⟩ := U_finite h
  have hS : S ⊆ₛ (chain p n).A := incl_trans hn (chain_cover p n).1
  rw [img_eq_of_agree (fun x hx => permF_agree p n (hS x hx))]
  exact ((chain p n).iso.exactIdeals S hS).mp h

theorem permG_preserves (p : Partial) {S : PointSet} (h : U S) : U (img (permG p) S) := by
  obtain ⟨n,hn⟩ := U_finite h
  have hS : S ⊆ₛ (chain p n).B := incl_trans hn (chain_cover p n).2
  rw [img_eq_of_agree (fun x hx => permG_agree p n (hS x hx))]
  exact ((chain p n).iso.symm.exactIdeals S hS).mp h

theorem permF_exact (p : Partial) (S : PointSet) : U S ↔ U (img (permF p) S) := by
  constructor
  · exact permF_preserves p
  · intro h
    have hr := permG_preserves p h
    have he : img (permG p) (img (permF p) S) = S := by
      apply set_ext; intro x; constructor
      · intro ⟨y,⟨z,hz,ez⟩,ey⟩
        subst y
        rw [perm_left_inverse] at ey
        rwa [←ey]
      · intro hx; exact ⟨permF p x,⟨x,hx,rfl⟩,perm_left_inverse p x⟩
    rwa [he] at hr

structure PointPerm where
  f : Nat → Nat
  g : Nat → Nat
  leftInv : ∀ x, g (f x) = x
  rightInv : ∀ y, f (g y) = y

theorem U_ultrahomogeneous {A B : PointSet} (hA : U A) (hB : U B) (i : LocalIso U U A B) :
    ∃ σ : PointPerm, (∀ S, U S ↔ U (img σ.f S)) ∧ ∀ x, A x → σ.f x = i.f x := by
  let p : Partial := ⟨A,B,hA,hB,i⟩
  let σ : PointPerm := ⟨permF p,permG p,perm_left_inverse p,perm_right_inverse p⟩
  exact ⟨σ,permF_exact p,fun x hx => permF_agree p 0 (show (chain p 0).A x from hx)⟩

-- All required source properties, plus cofinality of the ground exhaustion.
theorem explicit_construction :
    U empty ∧
    (∀ S T, U S → U T → U (S ∩ₛ T)) ∧
    (∀ S, U S → ∃ k, mask k = S) ∧
    (∀ n, ∃ T, U T ∧ seg n ⊆ₛ T) ∧
    (∀ F : FinFamily, ∃ Q, U Q ∧ Nonempty (LocalIso F.has U F.P Q)) ∧
    (∀ (F : FinFamily) (A B : PointSet), F.has A → U B →
       ∀ i : LocalIso F.has U A B, ∃ Q, U Q ∧ ∃ j : LocalIso F.has U F.P Q,
         ∀ x, A x → j.f x = i.f x) ∧
    (∀ A B, U A → U B → ∀ i : LocalIso U U A B,
      ∃ σ : PointPerm, (∀ S, U S ↔ U (img σ.f S)) ∧ ∀ x, A x → σ.f x = i.f x) :=
  ⟨U_empty,fun _ _ => U_meet,fun _ => U_countable,U_cofinal,U_universal,
   fun F _ _ => U_extension F,fun _ _ => U_ultrahomogeneous⟩

#print axioms mask_surj
#print axioms graft_extends
#print axioms graft_attachment
#print axioms programs_eventually
#print axioms U_extension
#print axioms U_universal
#print axioms U_ultrahomogeneous
#print axioms explicit_construction
end ClosureGraft56
