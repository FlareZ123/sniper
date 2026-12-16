import Lean
import Std
namespace UnionUpper80
open Lean.Grind Std
set_option maxHeartbeats 5000000
set_option linter.unusedSectionVars false

-- Exactly one token per unordered family pair and each of h ranks.
structure Token (h : Nat) where
  i : Fin h
  j : Fin h
  ordered : i.val < j.val
  rank : Fin h

def Full {h : Nat} (q : Nat) (t : Token h) (i : Fin h) : Prop :=
  i.val < q ∧ (i=t.i ∨ i=t.j)

def SameType {h : Nat} (q : Nat) (t u : Token h) : Prop :=
  ∀ i, Full q t i ↔ Full q u i

def EmptyType {h : Nat} (q : Nat) (t : Token h) : Prop := ∀ i, ¬Full q t i

def InSlots {X : Type} {h : Nat} (code : Token h → Fin 3 → X) (t : Token h) (x : X) : Prop :=
  ∃ k, code t k=x

def D {X : Type} {h : Nat} (q : Nat) (owner : X → Fin h) (code : Token h → Fin 3 → X) (t : Token h) (x : X) : Prop :=
  Full q t (owner x) ∨ InSlots code t x

def A {X : Type} {h : Nat} (q : Nat) (owner : X → Fin h) (code : Token h → Fin 3 → X) (t : Token h) (x : X) : Prop := ¬D q owner code t x

def Fam {X : Type} {h : Nat} (q : Nat) (owner : X → Fin h) (code : Token h → Fin 3 → X) (i : Fin h) (s : X → Prop) : Prop :=
  ∃ t, (i=t.i ∨ i=t.j) ∧ s=A q owner code t

-- The block+pool conditions of the three-coordinate construction. The final
-- injection is into the three ordered slots within each type. It is realized
-- by the main triple enumeration or by base-Q digits in the auxiliary pools.
structure Scheme {X : Type} {h : Nat} (p q : Nat) (owner : X → Fin h) (code : Token h → Fin 3 → X) : Prop where
  active : ∀ x, (owner x).val<q
  block_two : ∀ i : Fin h, i.val<q → ∃ x y : X, owner x=i ∧ owner y=i ∧ x≠y
  slot_order : ∀ t k l, k.val<l.val → (owner (code t k)).val < (owner (code t l)).val
  slot_not_full : ∀ t k, ¬Full q t (owner (code t k))
  main : ∀ t, EmptyType q t → ∀ k, (owner (code t k)).val<p
  aux : ∀ t, ¬EmptyType q t → ∀ k, p≤(owner (code t k)).val
  type_positions : ∀ t u, SameType q t u → ¬EmptyType q t → ∀ k, owner (code t k)=owner (code u k)
  disjoint_pools : ∀ t u, ¬SameType q t u → ¬EmptyType q t → ¬EmptyType q u → ∀ k l, code t k≠code u l
  code_inj : ∀ t u, SameType q t u → (∀ k, code t k=code u k) → t=u

variable {X : Type} {h p q : Nat} {owner : X → Fin h} {code : Token h → Fin 3 → X}

theorem slot_owner_inj (H : Scheme p q owner code) (t : Token h) (k l : Fin 3)
    (he : owner (code t k)=owner (code t l)) : k=l := by
  by_cases hk : k.val<l.val
  · have := H.slot_order t k l hk; rw [he] at this; omega
  by_cases hl : l.val<k.val
  · have := H.slot_order t l k hl; rw [he] at this; omega
  exact Fin.ext (by omega)

theorem slot_inj (H : Scheme p q owner code) (t : Token h) (k l : Fin 3)
    (he : code t k=code t l) : k=l := slot_owner_inj H t k l (congrArg owner he)

theorem full_recovered (H : Scheme p q owner code) (t : Token h) (i : Fin h) :
  Full q t i ↔ ∃ x y : X, owner x=i ∧ owner y=i ∧ x≠y ∧ D q owner code t x ∧ D q owner code t y := by
  constructor
  · intro hf
    obtain ⟨x,y,hx,hy,hn⟩ := H.block_two i hf.1
    exact ⟨x,y,hx,hy,hn,Or.inl (hx.symm ▸ hf),Or.inl (hy.symm ▸ hf)⟩
  · rintro ⟨x,y,hx,hy,hne,hdx,hdy⟩
    by_cases hf : Full q t i
    · exact hf
    · have hnx : ¬Full q t (owner x) := hx.symm ▸ hf
      have hny : ¬Full q t (owner y) := hy.symm ▸ hf
      obtain ⟨k,hk⟩ := hdx.resolve_left hnx
      obtain ⟨l,hl⟩ := hdy.resolve_left hny
      have he := slot_owner_inj H t k l (by rw [hk,hl,hx,hy])
      subst l
      exact False.elim (hne (hk.symm.trans hl))

theorem type_recovered (H : Scheme p q owner code) (t u : Token h)
    (he : D q owner code t=D q owner code u) : SameType q t u := by
  intro i
  rw [full_recovered H t i,full_recovered H u i,he]

theorem same_type_slots (H : Scheme p q owner code) (t u : Token h)
    (he : D q owner code t=D q owner code u) : ∀ x, InSlots code t x ↔ InSlots code u x := by
  have ht := type_recovered H t u he
  intro x
  constructor
  · rintro ⟨k,rfl⟩
    have hd : D q owner code t (code t k) := Or.inr ⟨k,rfl⟩
    rw [he] at hd
    exact hd.resolve_left (fun hf => H.slot_not_full t k ((ht _).mpr hf))
  · rintro ⟨k,rfl⟩
    have hd : D q owner code u (code u k) := Or.inr ⟨k,rfl⟩
    rw [←he] at hd
    exact hd.resolve_left (fun hf => H.slot_not_full u k ((ht _).mp hf))

-- If the two triples have equal sets of points and increasing distinct
-- owners, their three slots agree. Prove using minima, maxima and middle.
theorem ordered_slots_unique (H : Scheme p q owner code) (t u : Token h)
    (he : ∀ x, InSlots code t x ↔ InSlots code u x) : ∀ k, code t k=code u k := by
  let z : Fin 3 := 0
  let o : Fin 3 := 1
  let w : Fin 3 := 2
  obtain ⟨a,ha⟩ := (he (code t z)).mp ⟨z,rfl⟩
  obtain ⟨b,hb⟩ := (he (code u z)).mpr ⟨z,rfl⟩
  have hz : code t z=code u z := by
    have h1 : (owner (code t z)).val≤(owner (code t b)).val := by
      by_cases hh : b=z
      · rw [hh]; exact Nat.le_refl _
      · exact Nat.le_of_lt (H.slot_order t z b (by
          have hv : b.val≠z.val := fun ee => hh (Fin.ext ee)
          change 0 < b.val
          have hz0 : z.val=0 := rfl
          omega))
    have h2 : (owner (code u z)).val≤(owner (code u a)).val := by
      by_cases hh : a=z
      · rw [hh]; exact Nat.le_refl _
      · exact Nat.le_of_lt (H.slot_order u z a (by
          have hv : a.val≠z.val := fun ee => hh (Fin.ext ee)
          change 0 < a.val
          have hz0 : z.val=0 := rfl
          omega))
    have hown : owner (code u a)=owner (code u z) := Fin.ext (by rw [hb] at h1; rw [ha] at h2; rw [ha]; omega)
    have haa := slot_owner_inj H u a z hown
    rw [haa] at ha
    exact ha.symm
  obtain ⟨a,ha⟩ := (he (code t w)).mp ⟨w,rfl⟩
  obtain ⟨b,hb⟩ := (he (code u w)).mpr ⟨w,rfl⟩
  have hw : code t w=code u w := by
    have h1 : (owner (code t b)).val≤(owner (code t w)).val := by
      by_cases hh : b=w
      · rw [hh]; exact Nat.le_refl _
      · exact Nat.le_of_lt (H.slot_order t b w (by
          have hv : b.val≠w.val := fun ee => hh (Fin.ext ee)
          have hbnd := b.isLt
          change b.val < 2
          have hw2 : w.val=2 := rfl
          omega))
    have h2 : (owner (code u a)).val≤(owner (code u w)).val := by
      by_cases hh : a=w
      · rw [hh]; exact Nat.le_refl _
      · exact Nat.le_of_lt (H.slot_order u a w (by
          have hv : a.val≠w.val := fun ee => hh (Fin.ext ee)
          have hbnd := a.isLt
          change a.val < 2
          have hw2 : w.val=2 := rfl
          omega))
    have hown : owner (code u a)=owner (code u w) := Fin.ext (by rw [hb] at h1; rw [ha] at h2; rw [ha]; omega)
    have haa := slot_owner_inj H u a w hown
    rw [haa] at ha
    exact ha.symm
  obtain ⟨a,ha⟩ := (he (code t o)).mp ⟨o,rfl⟩
  have haz : a≠z := by
    intro hh; rw [hh,←hz] at ha
    have := slot_inj H t z o ha
    have hv := congrArg Fin.val this
    simp [z,o] at hv
  have haw : a≠w := by
    intro hh; rw [hh,←hw] at ha
    have := slot_inj H t w o ha
    have hv := congrArg Fin.val this
    simp [w,o] at hv
  have hao : a=o := Fin.ext (by have h0 : a.val≠0 := fun ee => haz (Fin.ext ee); have h2 : a.val≠2 := fun ee => haw (Fin.ext ee); have := a.isLt; simp [o]; omega)
  rw [hao] at ha
  intro k
  have hk : k=z ∨ k=o ∨ k=w := by
    have hh : k.val=0 ∨ k.val=1 ∨ k.val=2 := by have := k.isLt; omega
    rcases hh with hh | hh | hh
    · exact Or.inl (Fin.ext hh)
    · exact Or.inr (Or.inl (Fin.ext hh))
    · exact Or.inr (Or.inr (Fin.ext hh))
  rcases hk with rfl | rfl | rfl
  · exact hz
  · exact ha.symm
  · exact hw

theorem D_inj (H : Scheme p q owner code) (t u : Token h)
    (he : D q owner code t=D q owner code u) : t=u :=
  H.code_inj t u (type_recovered H t u he) (ordered_slots_unique H t u (same_type_slots H t u he))

theorem A_inj (H : Scheme p q owner code) (t u : Token h)
    (he : A q owner code t=A q owner code u) : t=u := by
  apply D_inj H t u
  funext x
  apply propext
  have hx := congrFun he x
  unfold A at hx
  grind

-- The precise three source hypotheses (same definitions as the lower proof).
theorem pair_families (H : Scheme p q owner code) : ∀ i j : Fin h, i≠j →
    ∃ f : Fin h → X → Prop, (∀ a b, f a=f b → a=b) ∧
      ∀ k, Fam q owner code i (f k) ∧ Fam q owner code j (f k) := by
  intro i j hne
  by_cases hij : i.val<j.val
  · let t : Fin h → Token h := fun k => ⟨i,j,hij,k⟩
    refine ⟨fun k => A q owner code (t k),?_,?_⟩
    · intro a b he; exact congrArg Token.rank (A_inj H (t a) (t b) he)
    · intro k; exact ⟨⟨t k,Or.inl rfl,rfl⟩,⟨t k,Or.inr rfl,rfl⟩⟩
  · have hji : j.val<i.val := by have hn : i.val≠j.val := fun he => hne (Fin.ext he); omega
    let t : Fin h → Token h := fun k => ⟨j,i,hji,k⟩
    refine ⟨fun k => A q owner code (t k),?_,?_⟩
    · intro a b he; exact congrArg Token.rank (A_inj H (t a) (t b) he)
    · intro k; exact ⟨⟨t k,Or.inr rfl,rfl⟩,⟨t k,Or.inl rfl,rfl⟩⟩

theorem no_triple (H : Scheme p q owner code) : ∀ (s : X → Prop) (i j k : Fin h),
    Fam q owner code i s → Fam q owner code j s → Fam q owner code k s → i≠j → i≠k → j≠k → False := by
  intro s i j k hi hj hk hij hik hjk
  obtain ⟨t,ht,he⟩ := hi
  obtain ⟨u,hu,hu'⟩ := hj
  obtain ⟨v,hv,hv'⟩ := hk
  have htu := A_inj H t u (he.symm.trans hu')
  have htv := A_inj H t v (he.symm.trans hv')
  subst u; subst v
  grind

theorem empty_transversal (H : Scheme p q owner code) : ∀ f : Fin h → X → Prop,
    (∀ i, Fam q owner code i (f i)) → ∀ x, ¬ ∀ i, f i x := by
  intro f hf x hx
  obtain ⟨t,ht,he⟩ := hf (owner x)
  have hD : D q owner code t x := Or.inl ⟨H.active x,ht⟩
  have hh := hx (owner x)
  rw [he] at hh
  exact hh hD

-- Complementation transfers each intersection to the original union.
theorem union_complement (t u : Token h) :
    (fun x => ¬(A q owner code t x ∨ A q owner code u x)) =
    (fun x => D q owner code t x ∧ D q owner code u x) := by
  funext x
  apply propext
  unfold A
  grind

theorem fin3_cases (a : Fin 3) : a=0 ∨ a=1 ∨ a=2 := by
  have ha := a.isLt
  have hh : a.val=0 ∨ a.val=1 ∨ a.val=2 := by omega
  rcases hh with hh | hh | hh
  · exact Or.inl (Fin.ext hh)
  · exact Or.inr (Or.inl (Fin.ext hh))
  · exact Or.inr (Or.inr (Fin.ext hh))

theorem fin3_surjective (f : Fin 3 → Fin 3) (hinj : ∀ a b, f a=f b → a=b) :
    ∀ a, ∃ b, f b=a := by
  intro a
  have h01 : (f 0).val≠(f 1).val := by intro he; have h := hinj 0 1 (Fin.ext he); contradiction
  have h02 : (f 0).val≠(f 2).val := by intro he; have h := hinj 0 2 (Fin.ext he); contradiction
  have h12 : (f 1).val≠(f 2).val := by intro he; have h := hinj 1 2 (Fin.ext he); contradiction
  have h0 := (f 0).isLt
  have h1 := (f 1).isLt
  have h2 := (f 2).isLt
  have ha := a.isLt
  have hd : (f 0).val=a.val ∨ (f 1).val=a.val ∨ (f 2).val=a.val := by omega
  rcases hd with hd | hd | hd
  · exact ⟨0,Fin.ext hd⟩
  · exact ⟨1,Fin.ext hd⟩
  · exact ⟨2,Fin.ext hd⟩

-- An empty-type triple cannot be fully contained in any distinct complement.
theorem empty_missing_slot (H : Scheme p q owner code) (t u : Token h)
    (hne:t≠u) (ht:EmptyType q t) : ∃ k, ¬D q owner code u (code t k) := by
  classical
  apply Classical.byContradiction
  intro hn
  have hall : ∀ k, D q owner code u (code t k) := by
    intro k; apply Classical.byContradiction; intro he; exact hn ⟨k,he⟩
  by_cases hu : EmptyType q u
  · have hs : ∀ k, ∃ l, code u l=code t k := fun k => (hall k).resolve_left (hu _)
    let f : Fin 3 → Fin 3 := fun k => Classical.choose (hs k)
    have hspec : ∀ k, code u (f k)=code t k := fun k => Classical.choose_spec (hs k)
    have hinj : ∀ a b, f a=f b → a=b := by
      intro a b he
      apply slot_inj H t a b
      rw [←hspec a,←hspec b,he]
    have hslots : ∀ x, InSlots code t x ↔ InSlots code u x := by
      intro x; constructor
      · rintro ⟨k,rfl⟩; exact ⟨f k,hspec k⟩
      · rintro ⟨l,rfl⟩
        obtain ⟨k,hk⟩ := fin3_surjective f hinj l
        exact ⟨k,(hspec k).symm.trans (congrArg (code u) hk)⟩
    have htype : SameType q t u := fun i => ⟨fun h => False.elim (ht i h),fun h => False.elim (hu i h)⟩
    exact hne (H.code_inj t u htype (ordered_slots_unique H t u hslots))
  · have hfull : ∀ k, Full q u (owner (code t k)) := by
      intro k
      rcases hall k with hf | ⟨l,hl⟩
      · exact hf
      · have hm := H.main t ht k
        have ha := H.aux u hu l
        rw [hl] at ha
        omega
    have h0 := (hfull 0).2
    have h1 := (hfull 1).2
    have h2 := (hfull 2).2
    have h01 : owner (code t 0)≠owner (code t 1) := by intro e; have h := slot_owner_inj H t 0 1 e; contradiction
    have h02 : owner (code t 0)≠owner (code t 2) := by intro e; have h := slot_owner_inj H t 0 2 e; contradiction
    have h12 : owner (code t 1)≠owner (code t 2) := by intro e; have h := slot_owner_inj H t 1 2 e; contradiction
    grind

-- For two same-type nonempty complements, at least one slot differs. Because
-- the slot owner is fixed within a type, cross-slot equalities are impossible.
theorem same_type_intersection (H : Scheme p q owner code) (t u : Token h)
    (ht:SameType q t u) (hn:¬EmptyType q t) (hne:t≠u) :
    (∃ k, code t k≠code u k) ∧
    ∀ x, (D q owner code t x ∧ D q owner code u x) ↔
      Full q t (owner x) ∨ ∃ k, code t k=code u k ∧ code t k=x := by
  classical
  constructor
  · apply Classical.byContradiction
    intro h
    apply hne (H.code_inj t u ht _)
    intro k; apply Classical.byContradiction; intro he; exact h ⟨k,he⟩
  · intro x; constructor
    · rintro ⟨hd,he⟩
      rcases hd with hf | ⟨k,hk⟩
      · exact Or.inl hf
      · rcases he with hf | ⟨l,hl⟩
        · exact Or.inl ((ht _).mpr hf)
        · have ho : owner (code t k)=owner (code t l) := by
            rw [H.type_positions t u ht hn l,hk,hl]
          have hkl := slot_owner_inj H t k l ho
          subst l
          exact Or.inr ⟨k,hk.trans hl.symm,hk⟩
    · rintro (hf | ⟨k,hk,hx⟩)
      · exact ⟨Or.inl hf,Or.inl ((ht _).mp hf)⟩
      · exact ⟨Or.inr ⟨k,hx⟩,Or.inr ⟨k,hk.symm.trans hx⟩⟩

-- Cross-type intersections consist EXACTLY of the common full blocks plus
-- singleton exposures of one type into full blocks of the other type.
theorem cross_type_intersection (H : Scheme p q owner code) (t u : Token h)
    (hd:¬SameType q t u) (ht:¬EmptyType q t) (hu:¬EmptyType q u) :
    ∀ x, (D q owner code t x ∧ D q owner code u x) ↔
      (Full q t (owner x) ∧ Full q u (owner x)) ∨
      (InSlots code t x ∧ Full q u (owner x)) ∨
      (InSlots code u x ∧ Full q t (owner x)) := by
  intro x; constructor
  · rintro ⟨a,b⟩
    rcases a with a | a <;> rcases b with b | b
    · exact Or.inl ⟨a,b⟩
    · exact Or.inr (Or.inr ⟨b,a⟩)
    · exact Or.inr (Or.inl ⟨a,b⟩)
    · obtain ⟨k,hk⟩ := a
      obtain ⟨l,hl⟩ := b
      exact False.elim (H.disjoint_pools t u hd ht hu k l (hk.trans hl.symm))
  · rintro (⟨a,b⟩ | ⟨a,b⟩ | ⟨a,b⟩)
    · exact ⟨Or.inl a,Or.inl b⟩
    · exact ⟨Or.inr a,Or.inl b⟩
    · exact ⟨Or.inl b,Or.inr a⟩

-- Finite cover lists: duplicates are harmless for an upper bound.
abbrev Pred {X : Type} := X → Prop

def Empty {X : Type} : Pred (X:=X) := fun _ => False

def Sing {X : Type} (a : X) : Pred (X:=X) := fun x => x=a

def Doub {X : Type} (a b : X) : Pred (X:=X) := fun x => x=a ∨ x=b

def addPoint {X : Type} (B : X → Prop) (a : X) : X → Prop := fun x => B x ∨ x=a

def addPair {X : Type} (B : X → Prop) (a b : X) : X → Prop := fun x => B x ∨ x=a ∨ x=b

def upairs {Y : Type} : List Y → List (Y × Y)
  | [] => []
  | a::l => l.map (fun b => (a,b)) ++ upairs l

theorem upairs_length {Y : Type} (L : List Y) : 2*(upairs L).length+L.length=L.length*L.length := by
  induction L with
  | nil => rfl
  | cons a L ih => simp only [upairs,List.length_append,List.length_map,List.length_cons]; grind

theorem upairs_complete {Y : Type} (L : List Y) (a b : Y) (ha:a∈L) (hb:b∈L) (hn:a≠b) :
  (a,b)∈upairs L ∨ (b,a)∈upairs L := by
  induction L with
  | nil => simp at ha
  | cons c L ih =>
    rcases List.mem_cons.mp ha with rfl | ha <;> rcases List.mem_cons.mp hb with he | hb
    · exact False.elim (hn he.symm)
    · exact Or.inl (List.mem_append_left _ (List.mem_map.mpr ⟨b,hb,rfl⟩))
    · subst b; exact Or.inr (List.mem_append_left _ (List.mem_map.mpr ⟨a,ha,rfl⟩))
    · rcases ih ha hb with hh | hh
      · exact Or.inl (List.mem_append_right _ hh)
      · exact Or.inr (List.mem_append_right _ hh)

def smallSets {X : Type} (L : List X) : List (X → Prop) :=
  [Empty] ++ L.map Sing ++ (upairs L).map (fun ab => Doub ab.1 ab.2)

theorem smallSets_length {X : Type} (L : List X) :
  2*(smallSets L).length=2+L.length+L.length*L.length := by
  have h := upairs_length L
  unfold smallSets
  rw [List.length_append,List.length_append,List.length_map,List.length_map]
  change 2*(1+L.length+(upairs L).length)=_
  omega

theorem smallSets_complete {X : Type} (L : List X) (s : X → Prop) (a b : X)
    (ha:a∈L) (hb:b∈L) (h:∀ x, s x → x=a ∨ x=b) : s∈smallSets L := by
  classical
  by_cases hsa : s a <;> by_cases hsb : s b
  · by_cases hab : a=b
    · have he : s=Sing a := by funext x; apply propext; unfold Sing; grind
      rw [he]; exact List.mem_append_left _ (List.mem_append_right _ (List.mem_map.mpr ⟨a,ha,rfl⟩))
    · have he : s=Doub a b := by funext x; apply propext; unfold Doub; grind
      have he' : s=Doub b a := by funext x; apply propext; unfold Doub; grind
      rcases upairs_complete L a b ha hb hab with hp | hp
      · rw [he]; exact List.mem_append_right _ (List.mem_map.mpr ⟨(a,b),hp,rfl⟩)
      · rw [he']; exact List.mem_append_right _ (List.mem_map.mpr ⟨(b,a),hp,rfl⟩)
  · have he : s=Sing a := by funext x; apply propext; unfold Sing; grind
    rw [he]; exact List.mem_append_left _ (List.mem_append_right _ (List.mem_map.mpr ⟨a,ha,rfl⟩))
  · have he : s=Sing b := by funext x; apply propext; unfold Sing; grind
    rw [he]; exact List.mem_append_left _ (List.mem_append_right _ (List.mem_map.mpr ⟨b,hb,rfl⟩))
  · have he : s=Empty := by funext x; apply propext; unfold Empty; grind
    rw [he]
    exact List.mem_append_left _ (List.mem_append_left _ (List.mem_cons_self))

def Inter (t u : Token h) : X → Prop := fun x => D q owner code t x ∧ D q owner code u x

theorem empty_cover (H : Scheme p q owner code) (L : List X)
    (hL:∀ t, EmptyType q t → ∀ k, code t k∈L) (t u : Token h)
    (hne:t≠u) (ht:EmptyType q t) : Inter (q:=q) (owner:=owner) (code:=code) t u∈smallSets L := by
  obtain ⟨k,hk⟩ := empty_missing_slot H t u hne ht
  have hmiss : ∀ x, Inter (q:=q) (owner:=owner) (code:=code) t u x → ∃ l, l≠k ∧ code t l=x := by
    rintro x ⟨hd,he⟩
    obtain ⟨l,hl⟩ := hd.resolve_left (ht _)
    refine ⟨l,?_,hl⟩
    intro hh; subst l; rw [←hl] at he; exact hk he
  rcases fin3_cases k with rfl | rfl | rfl
  · apply smallSets_complete L _ (code t 1) (code t 2) (hL t ht 1) (hL t ht 2)
    intro x hx; obtain ⟨l,hl,he⟩ := hmiss x hx
    rcases fin3_cases l with rfl | rfl | rfl <;> grind
  · apply smallSets_complete L _ (code t 0) (code t 2) (hL t ht 0) (hL t ht 2)
    intro x hx; obtain ⟨l,hl,he⟩ := hmiss x hx
    rcases fin3_cases l with rfl | rfl | rfl <;> grind
  · apply smallSets_complete L _ (code t 0) (code t 1) (hL t ht 0) (hL t ht 1)
    intro x hx; obtain ⟨l,hl,he⟩ := hmiss x hx
    rcases fin3_cases l with rfl | rfl | rfl <;> grind

-- Enumerate the same-type cover: the full block part, plus at most two
-- matching coordinates from distinct slots. The count is exact as a list.
def pairChoices {X : Type} (B : X → Prop) (P Q : List X) : List (X → Prop) :=
  P.flatMap (fun a => Q.map (addPair B a))

theorem pairChoices_length {X : Type} (B : X → Prop) (P Q : List X) :
  (pairChoices B P Q).length=P.length*Q.length := by
  induction P with
  | nil => simp [pairChoices]
  | cons a P ih =>
    change ((Q.map (addPair B a)) ++ pairChoices B P Q).length=(a::P).length*Q.length
    rw [List.length_append,List.length_map,ih,List.length_cons,Nat.add_mul]
    omega

def sameCover {X : Type} (B : X → Prop) (P : Fin 3 → List X) : List (X → Prop) :=
  [B] ++ (P 0).map (addPoint B) ++ (P 1).map (addPoint B) ++ (P 2).map (addPoint B) ++
    pairChoices B (P 0) (P 1) ++ pairChoices B (P 0) (P 2) ++ pairChoices B (P 1) (P 2)

theorem sameCover_length {X : Type} (B : X → Prop) (P : Fin 3 → List X) (Q : Nat)
    (h:∀ k,(P k).length=Q) : (sameCover B P).length=1+3*Q+3*Q*Q := by
  simp only [sameCover,List.length_append,List.length_cons,List.length_nil,List.length_map,pairChoices_length,h]
  grind

theorem sameCover_two {X : Type} (B : X → Prop) (P : Fin 3 → List X) (a b : Fin 3)
    (hab:a.val<b.val) (x y : X) (hx:x∈P a) (hy:y∈P b) (s : X → Prop) (c d : Prop)
    (hs:∀ z, s z ↔ B z ∨ (c ∧ z=x) ∨ (d ∧ z=y)) : s∈sameCover B P := by
  classical
  have ha : a=0 ∨ a=1 := by rcases fin3_cases a with ha | ha | ha; exact Or.inl ha; exact Or.inr ha; rw [ha] at hab; have := b.isLt; omega
  have hbb : b=1 ∨ b=2 := by rcases fin3_cases b with hb | hb | hb; rw [hb] at hab; omega; exact Or.inl hb; exact Or.inr hb
  by_cases hc : c <;> by_cases hd : d
  · have he : s=addPair B x y := by funext z; apply propext; unfold addPair; grind
    rw [he]
    have hp : addPair B x y∈pairChoices B (P a) (P b) := List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨y,hy,rfl⟩⟩
    rcases ha with rfl | rfl <;> rcases hbb with rfl | rfl
    · simp [sameCover,hp]
    · simp [sameCover,hp]
    · omega
    · simp [sameCover,hp]
  · have he : s=addPoint B x := by funext z; apply propext; unfold addPoint; grind
    rw [he]
    have hp : addPoint B x∈(P a).map (addPoint B) := List.mem_map.mpr ⟨x,hx,rfl⟩
    rcases ha with rfl | rfl <;> simp [sameCover,hp]
  · have he : s=addPoint B y := by funext z; apply propext; unfold addPoint; grind
    rw [he]
    have hp : addPoint B y∈(P b).map (addPoint B) := List.mem_map.mpr ⟨y,hy,rfl⟩
    rcases hbb with rfl | rfl <;> simp [sameCover,hp]
  · have he : s=B := by funext z; apply propext; grind
    rw [he]; simp [sameCover]

theorem same_cover (H : Scheme p q owner code) (r t u : Token h) (P : Fin 3 → List X)
    (hrt:SameType q r t) (hru:SameType q r u) (ht:¬EmptyType q t) (hne:t≠u)
    (hP:∀ k, code t k∈P k) : Inter (q:=q) (owner:=owner) (code:=code) t u∈sameCover (fun x => Full q r (owner x)) P := by
  have htu : SameType q t u := fun i => (hrt i).symm.trans (hru i)
  obtain ⟨⟨k,hk⟩,he⟩ := same_type_intersection H t u htu ht hne
  have h : ∀ x, Inter (q:=q) (owner:=owner) (code:=code) t u x ↔
    Full q r (owner x) ∨ ∃ l, l≠k ∧ code t l=code u l ∧ code t l=x := by
    intro x; change (D q owner code t x ∧ D q owner code u x) ↔ _
    rw [he x,←hrt (owner x)]
    constructor
    · rintro (hh | ⟨l,hl,hx⟩)
      · exact Or.inl hh
      · exact Or.inr ⟨l,fun hh => hk (hh ▸ hl),hl,hx⟩
    · rintro (hh | ⟨l,_,hl,hx⟩)
      · exact Or.inl hh
      · exact Or.inr ⟨l,hl,hx⟩
  rcases fin3_cases k with rfl | rfl | rfl
  · apply sameCover_two _ P 1 2 (by decide) (code t 1) (code t 2) (hP 1) (hP 2) _ (code t 1=code u 1) (code t 2=code u 2)
    intro x; rw [h x]; constructor
    · rintro (hf | ⟨l,hl,hl',hx⟩); exact Or.inl hf
      rcases fin3_cases l with rfl | rfl | rfl <;> grind
    · rintro (hf | ⟨h1,hx⟩ | ⟨h2,hx⟩)
      · exact Or.inl hf
      · exact Or.inr ⟨1,by decide,h1,hx.symm⟩
      · exact Or.inr ⟨2,by decide,h2,hx.symm⟩
  · apply sameCover_two _ P 0 2 (by decide) (code t 0) (code t 2) (hP 0) (hP 2) _ (code t 0=code u 0) (code t 2=code u 2)
    intro x; rw [h x]; constructor
    · rintro (hf | ⟨l,hl,hl',hx⟩); exact Or.inl hf
      rcases fin3_cases l with rfl | rfl | rfl <;> grind
    · rintro (hf | ⟨h1,hx⟩ | ⟨h2,hx⟩)
      · exact Or.inl hf
      · exact Or.inr ⟨0,by decide,h1,hx.symm⟩
      · exact Or.inr ⟨2,by decide,h2,hx.symm⟩
  · apply sameCover_two _ P 0 1 (by decide) (code t 0) (code t 1) (hP 0) (hP 1) _ (code t 0=code u 0) (code t 1=code u 1)
    intro x; rw [h x]; constructor
    · rintro (hf | ⟨l,hl,hl',hx⟩); exact Or.inl hf
      rcases fin3_cases l with rfl | rfl | rfl <;> grind
    · rintro (hf | ⟨h1,hx⟩ | ⟨h2,hx⟩)
      · exact Or.inl hf
      · exact Or.inr ⟨0,by decide,h1,hx.symm⟩
      · exact Or.inr ⟨1,by decide,h2,hx.symm⟩

-- Exposed positions depend only on the types, not on their variable values.
noncomputable def exposeSlots (r s : Token h) : List (Fin 3) := by
  classical
  exact (List.finRange 3).filter (fun k => decide (Full q s (owner (code r k))))

theorem exposeSlots_mem (r s : Token h) (k : Fin 3) :
  k∈exposeSlots (q:=q) (owner:=owner) (code:=code) r s ↔ Full q s (owner (code r k)) := by
  classical
  simp [exposeSlots,List.mem_finRange]

theorem exposeSlots_length_le (H : Scheme p q owner code) (r s : Token h) :
  (exposeSlots (q:=q) (owner:=owner) (code:=code) r s).length≤2 := by
  classical
  let L := exposeSlots (q:=q) (owner:=owner) (code:=code) r s
  have hsub : L.Sublist (List.finRange 3) := List.filter_sublist
  have hle : L.length≤3 := by have := hsub.length_le; simpa using this
  change L.length≤2
  apply Classical.byContradiction
  intro hbad
  have hl : L.length=(List.finRange 3).length := by simp; omega
  have he : L=List.finRange 3 := hsub.eq_of_length hl
  have h0 := (exposeSlots_mem (q:=q) (owner:=owner) (code:=code) r s 0).mp (by change 0∈L; rw [he]; exact List.mem_finRange _)
  have h1 := (exposeSlots_mem (q:=q) (owner:=owner) (code:=code) r s 1).mp (by change 1∈L; rw [he]; exact List.mem_finRange _)
  have h2 := (exposeSlots_mem (q:=q) (owner:=owner) (code:=code) r s 2).mp (by change 2∈L; rw [he]; exact List.mem_finRange _)
  have h01 : owner (code r 0)≠owner (code r 1) := by intro e; have hh := slot_owner_inj H r 0 1 e; contradiction
  have h02 : owner (code r 0)≠owner (code r 2) := by intro e; have hh := slot_owner_inj H r 0 2 e; contradiction
  have h12 : owner (code r 1)≠owner (code r 2) := by intro e; have hh := slot_owner_inj H r 1 2 e; contradiction
  unfold Full at h0 h1 h2
  grind

theorem exposeSlots_single (H : Scheme p q owner code) (r s : Token h)
    (i : Fin h) (hs:∀ j,Full q s j → j=i) :
  (exposeSlots (q:=q) (owner:=owner) (code:=code) r s).length≤1 := by
  let L := exposeSlots (q:=q) (owner:=owner) (code:=code) r s
  classical
  have hn : L.Nodup := (List.nodup_finRange 3).filter _
  have hall : ∀ a b, a∈L → b∈L → a=b := by
    intro a b ha hb
    have h1 := hs _ ((exposeSlots_mem (q:=q) (owner:=owner) (code:=code) r s a).mp ha)
    have h2 := hs _ ((exposeSlots_mem (q:=q) (owner:=owner) (code:=code) r s b).mp hb)
    exact slot_owner_inj H r a b (h1.trans h2.symm)
  change L.length≤1
  generalize he : L = L' at hn hall ⊢
  cases L' with
  | nil => simp
  | cons a L =>
    cases L with
    | nil => simp
    | cons b L =>
      have hab := hall a b (by simp) (by simp)
      have hne : a≠b := by intro e; subst b; simp at hn
      exact False.elim (hne hab)

-- All simultaneous selections from a sequence of pools.
def choices {X : Type} : List (List X) → List (List X)
  | [] => [[]]
  | P::Ps => P.flatMap (fun x => (choices Ps).map (fun xs => x::xs))

theorem choices_length {X : Type} (Ps : List (List X)) :
    (choices Ps).length=(Ps.map List.length).prod := by
  induction Ps with
  | nil => rfl
  | cons P Ps ih =>
    have hflat : ∀ L : List X, (L.flatMap (fun x => (choices Ps).map (fun xs => x::xs))).length=L.length*(choices Ps).length := by
      intro L; induction L with
      | nil => simp
      | cons a L hl => rw [List.flatMap_cons,List.length_append,List.length_map,hl,List.length_cons,Nat.add_mul]; omega
    change (P.flatMap (fun x => (choices Ps).map (fun xs => x::xs))).length=_
    rw [hflat,ih]; rfl

theorem choices_select {X Y : Type} (L : List Y) (P : Y → List X) (f : Y → X)
    (h:∀ k,k∈L → f k∈P k) : L.map f∈choices (L.map P) := by
  induction L with
  | nil => exact List.mem_cons_self
  | cons a L ih =>
    change f a::L.map f∈(P a).flatMap (fun x => (choices (L.map P)).map (fun xs => x::xs))
    exact List.mem_flatMap.mpr ⟨f a,h a List.mem_cons_self,List.mem_map.mpr ⟨L.map f,ih (fun k hk => h k (List.mem_cons_of_mem _ hk)),rfl⟩⟩

def withPoints {X : Type} (B : X → Prop) (xs : List X) : X → Prop := fun x => B x ∨ x∈xs

noncomputable def crossCover (r s : Token h) (P Q : Fin 3 → List X) : List (X → Prop) :=
  (choices ((exposeSlots (q:=q) (owner:=owner) (code:=code) r s).map P ++
      (exposeSlots (q:=q) (owner:=owner) (code:=code) s r).map Q)).map
    (withPoints (fun x => Full q r (owner x) ∧ Full q s (owner x)))

theorem choices_append {X : Type} (Ps Qs : List (List X)) (a b : List X)
    (ha:a∈choices Ps) (hb:b∈choices Qs) : a++b∈choices (Ps++Qs) := by
  induction Ps generalizing a with
  | nil =>
    have he : a=[] := by simpa [choices] using ha
    subst a; exact hb
  | cons P Ps ih =>
    obtain ⟨x,hx,ht⟩ := List.mem_flatMap.mp ha
    obtain ⟨xs,hxs,he⟩ := List.mem_map.mp ht
    subst a
    exact List.mem_flatMap.mpr ⟨x,hx,List.mem_map.mpr ⟨xs++b,ih xs hxs,rfl⟩⟩

theorem pool_product {X Y : Type} (L : List Y) (P : Y → List X) (Q : Nat)
    (h:∀ k,(P k).length=Q) : ((L.map P).map List.length).prod=Q^L.length := by
  induction L with
  | nil => rfl
  | cons a L ih => simp only [List.map_cons,List.prod_cons,List.length_cons,h,ih,Nat.pow_succ]; exact Nat.mul_comm _ _

theorem crossCover_length (r s : Token h) (P Q : Fin 3 → List X) (a b : Nat)
    (hP:∀ k,(P k).length=a) (hQ:∀ k,(Q k).length=b) :
    (crossCover (q:=q) (owner:=owner) (code:=code) r s P Q).length =
      a^(exposeSlots (q:=q) (owner:=owner) (code:=code) r s).length *
      b^(exposeSlots (q:=q) (owner:=owner) (code:=code) s r).length := by
  unfold crossCover
  rw [List.length_map,choices_length,List.map_append,List.prod_append,pool_product _ _ _ hP,pool_product _ _ _ hQ]

theorem cross_cover (H : Scheme p q owner code) (r s t u : Token h) (P Q : Fin 3 → List X)
    (hrt:SameType q r t) (hsu:SameType q s u) (ht:¬EmptyType q t) (hu:¬EmptyType q u)
    (htu:¬SameType q t u) (hP:∀ k,code t k∈P k) (hQ:∀ k,code u k∈Q k) :
    Inter (q:=q) (owner:=owner) (code:=code) t u∈crossCover (q:=q) (owner:=owner) (code:=code) r s P Q := by
  let L := exposeSlots (q:=q) (owner:=owner) (code:=code) r s
  let M := exposeSlots (q:=q) (owner:=owner) (code:=code) s r
  let a := L.map (code t)
  let b := M.map (code u)
  have ha : a∈choices (L.map P) := choices_select L P (code t) (fun k _ => hP k)
  have hb : b∈choices (M.map Q) := choices_select M Q (code u) (fun k _ => hQ k)
  have hr : ¬EmptyType q r := fun he => ht (fun i hf => he i ((hrt i).mpr hf))
  have hs : ¬EmptyType q s := fun he => hu (fun i hf => he i ((hsu i).mpr hf))
  have hA : ∀ x, x∈a ↔ InSlots code t x ∧ Full q u (owner x) := by
    intro x; constructor
    · intro hx
      obtain ⟨k,hk,hx⟩ := List.mem_map.mp hx
      have he := (exposeSlots_mem (q:=q) (owner:=owner) (code:=code) r s k).mp hk
      rw [H.type_positions r t hrt hr k,hx] at he
      exact ⟨⟨k,hx⟩,(hsu _).mp he⟩
    · rintro ⟨⟨k,hk⟩,hf⟩
      refine List.mem_map.mpr ⟨k,?_,hk⟩
      apply (exposeSlots_mem (q:=q) (owner:=owner) (code:=code) r s k).mpr
      rw [H.type_positions r t hrt hr k,hk]
      exact (hsu _).mpr hf
  have hB : ∀ x, x∈b ↔ InSlots code u x ∧ Full q t (owner x) := by
    intro x; constructor
    · intro hx
      obtain ⟨k,hk,hx⟩ := List.mem_map.mp hx
      have he := (exposeSlots_mem (q:=q) (owner:=owner) (code:=code) s r k).mp hk
      rw [H.type_positions s u hsu hs k,hx] at he
      exact ⟨⟨k,hx⟩,(hrt _).mp he⟩
    · rintro ⟨⟨k,hk⟩,hf⟩
      refine List.mem_map.mpr ⟨k,?_,hk⟩
      apply (exposeSlots_mem (q:=q) (owner:=owner) (code:=code) s r k).mpr
      rw [H.type_positions s u hsu hs k,hk]
      exact (hrt _).mpr hf
  apply List.mem_map.mpr
  refine ⟨a++b,choices_append _ _ _ _ ha hb,?_⟩
  funext x; apply propext
  unfold withPoints Inter
  change ((Full q r (owner x) ∧ Full q s (owner x)) ∨ x∈a++b) ↔ _
  rw [List.mem_append,hA x,hB x,hrt (owner x),hsu (owner x),cross_type_intersection H t u htu ht hu x]

-- Main points, one representative per nonempty type, and finite per-slot
-- pools suffice to enumerate every pair intersection with the claimed sizes.
noncomputable def intersectionCover (main : List X) (reps : List (Token h))
    (P : Token h → Fin 3 → List X) : List (X → Prop) :=
  smallSets main ++ reps.flatMap (fun r => sameCover (fun x => Full q r (owner x)) (P r)) ++
  reps.flatMap (fun r => reps.flatMap (fun s => crossCover (q:=q) (owner:=owner) (code:=code) r s (P r) (P s)))

theorem cover_all (H : Scheme p q owner code) (main : List X) (reps : List (Token h))
    (P : Token h → Fin 3 → List X)
    (hmain:∀ t,EmptyType q t → ∀ k,code t k∈main)
    (hreps:∀ t,¬EmptyType q t → ∃ r,r∈reps ∧ SameType q r t)
    (hP:∀ r t,r∈reps → SameType q r t → ∀ k,code t k∈P r k) :
    ∀ t u,t≠u → Inter (q:=q) (owner:=owner) (code:=code) t u∈intersectionCover (q:=q) (owner:=owner) (code:=code) main reps P := by
  classical
  intro t u hne
  by_cases ht : EmptyType q t
  · exact List.mem_append_left _ (List.mem_append_left _ (empty_cover H main hmain t u hne ht))
  by_cases hu : EmptyType q u
  · have he : Inter (q:=q) (owner:=owner) (code:=code) t u=Inter (q:=q) (owner:=owner) (code:=code) u t := by funext x; apply propext; exact and_comm
    rw [he]
    exact List.mem_append_left _ (List.mem_append_left _ (empty_cover H main hmain u t (Ne.symm hne) hu))
  obtain ⟨r,hr,hrt⟩ := hreps t ht
  by_cases htu : SameType q t u
  · have hru : SameType q r u := fun i => (hrt i).trans (htu i)
    exact List.mem_append_left _ (List.mem_append_right _ (List.mem_flatMap.mpr ⟨r,hr,same_cover H r t u (P r) hrt hru ht hne (hP r t hr hrt)⟩))
  · obtain ⟨s,hs,hsu⟩ := hreps u hu
    exact List.mem_append_right _ (List.mem_flatMap.mpr ⟨r,hr,List.mem_flatMap.mpr ⟨s,hs,cross_cover H r s t u (P r) (P s) hrt hsu ht hu htu (hP r t hr hrt) (hP s u hs hsu)⟩⟩)

def co {X : Type} (s : X → Prop) : X → Prop := fun x => ¬s x

theorem original_union_cover (H : Scheme p q owner code) (main : List X) (reps : List (Token h))
    (P : Token h → Fin 3 → List X)
    (hmain:∀ t,EmptyType q t → ∀ k,code t k∈main)
    (hreps:∀ t,¬EmptyType q t → ∃ r,r∈reps ∧ SameType q r t)
    (hP:∀ r t,r∈reps → SameType q r t → ∀ k,code t k∈P r k) :
    ∀ (a b : X → Prop),(∃ i,Fam q owner code i a) → (∃ j,Fam q owner code j b) → a≠b →
      (fun x => a x ∨ b x)∈(intersectionCover (q:=q) (owner:=owner) (code:=code) main reps P).map co := by
  rintro a b ⟨i,t,_,ht⟩ ⟨j,u,_,hu⟩ hne
  subst a; subst b
  have hn : t≠u := by intro e; subst u; exact hne rfl
  refine List.mem_map.mpr ⟨Inter (q:=q) (owner:=owner) (code:=code) t u,cover_all H main reps P hmain hreps hP t u hn,?_⟩
  funext x; apply propext
  unfold co Inter A
  grind

#print axioms exposeSlots_length_le
#print axioms exposeSlots_single
#print axioms choices_length
#print axioms crossCover_length
#print axioms cross_cover
#print axioms cover_all
#print axioms original_union_cover
#print axioms smallSets_length
#print axioms empty_cover
#print axioms sameCover_length
#print axioms same_cover
#print axioms fin3_surjective
#print axioms empty_missing_slot
#print axioms same_type_intersection
#print axioms cross_type_intersection
#print axioms full_recovered
#print axioms D_inj
#print axioms pair_families
#print axioms no_triple
#print axioms empty_transversal
#print axioms union_complement
end UnionUpper80
