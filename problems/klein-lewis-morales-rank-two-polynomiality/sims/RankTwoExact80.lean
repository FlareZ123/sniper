import Lean
import Std
namespace RankTwoExact80
open Lean.Grind Std
set_option maxHeartbeats 5000000
set_option linter.unusedSectionVars false

variable {F : Type} [Field F]
abbrev Vec (F : Type) := F × F

def nz (a : Vec F) : Prop := a.1 ≠ 0 ∨ a.2 ≠ 0
def dot (a b : Vec F) : F := a.1*b.1 + a.2*b.2
def wedge (a b : Vec F) : F := a.1*b.2 - a.2*b.1
noncomputable def direction (a : Vec F) : Option F := by
  classical
  exact if a.1 = 0 then none else some (a.2/a.1)
noncomputable def kernel (a : Vec F) : Option F := direction (-a.2,a.1)

theorem direction_eq_iff (a b : Vec F) (ha:nz a) (hb:nz b) :
    direction a = direction b ↔ wedge a b = 0 := by
  classical
  rcases a with ⟨x,y⟩
  rcases b with ⟨z,w⟩
  simp only [direction, wedge, nz] at *
  by_cases hx:x=0 <;> by_cases hz:z=0 <;> simp [hx,hz]
  · grind
  · grind
  · grind
  · constructor <;> intro H <;> grind

theorem kernel_dot_iff (a b : Vec F) (ha:nz a) (hb:nz b) :
    kernel a=direction b ↔ dot a b=0 := by
  have hn : nz (-a.2,a.1) := by
    simp only [nz]; rcases ha with h|h
    · exact Or.inr h
    · exact Or.inl (by grind)
  unfold kernel
  rw [direction_eq_iff _ _ hn hb]
  unfold wedge dot
  grind

theorem kernel_eq_iff (a b : Vec F) (ha:nz a) (hb:nz b) :
    kernel a=kernel b ↔ wedge a b=0 := by
  have hn1 : nz (-a.2,a.1) := by unfold nz at *; grind
  have hn2 : nz (-b.2,b.1) := by unfold nz at *; grind
  unfold kernel
  rw [direction_eq_iff _ _ hn1 hn2]
  unfold wedge
  grind

def colRep : Option F → Vec F
  | none => (0,1)
  | some t => (1,t)
def rowRep : Option F → Vec F
  | none => (1,0)
  | some t => (-t,1)

theorem colRep_nz (c : Option F) : nz (colRep c) := by
  cases c <;> simp [colRep,nz] <;> grind

theorem rowRep_nz (c : Option F) : nz (rowRep c) := by
  cases c <;> simp [rowRep,nz] <;> grind

theorem colRep_direction (c : Option F) : direction (colRep c)=c := by
  classical
  cases c <;> simp [direction,colRep] <;> grind

theorem rowRep_kernel (c : Option F) : kernel (rowRep c)=c := by
  classical
  cases c <;> simp [kernel,direction,rowRep] <;> grind

-- Literal matrix rank two via minors, valid for rectangular matrices.
variable {R C : Type}
def det2 (M : R → C → F) (i j : R) (k l : C) : F :=
  M i k*M j l-M i l*M j k

def det3 (M : R → C → F) (i j a : R) (k l b : C) : F :=
  M i k*(M j l*M a b-M j b*M a l) -
  M i l*(M j k*M a b-M j b*M a k) +
  M i b*(M j k*M a l-M j l*M a k)

def RankTwo (M : R → C → F) : Prop :=
  (∃ i j k l, det2 M i j k l ≠ 0) ∧ (∀ i j a k l b, det3 M i j a k l b = 0)

def product (u : R → Vec F) (v : C → Vec F) (i : R) (j : C) : F := dot (u i) (v j)

theorem det2_product (u : R → Vec F) (v : C → Vec F) (i j : R) (k l : C) :
    det2 (product u v) i j k l = wedge (u i) (u j)*wedge (v k) (v l) := by
  unfold det2 product dot wedge
  grind

theorem det3_product (u : R → Vec F) (v : C → Vec F) (i j a : R) (k l b : C) :
    det3 (product u v) i j a k l b=0 := by
  unfold det3 product dot
  grind

theorem rankTwo_product (u : R → Vec F) (v : C → Vec F)
    (hu:∃ i j, wedge (u i) (u j)≠0) (hv:∃ k l, wedge (v k) (v l)≠0) :
    RankTwo (product u v) := by
  obtain ⟨i,j,hi⟩:=hu; obtain ⟨k,l,hk⟩:=hv
  refine ⟨⟨i,j,k,l,?_⟩,det3_product u v⟩
  rw [det2_product]
  grind

-- Recover factors from a nonzero 2x2 pivot and all vanishing 3x3 minors.
theorem factorization (M : R → C → F) (h:RankTwo M) :
    ∃ (u : R → Vec F) (v : C → Vec F), (∀ i j, M i j=dot (u i) (v j)) ∧
      (∃ i j, wedge (u i) (u j)≠0) ∧ (∃ k l, wedge (v k) (v l)≠0) := by
  obtain ⟨⟨i,j,k,l,hd⟩,h3⟩ := h
  let d := det2 M i j k l
  let u : R → Vec F := fun a => (M a k,M a l)
  let v : C → Vec F := fun b => ((M i b*M j l-M i l*M j b)/d,(M i k*M j b-M i b*M j k)/d)
  have hd' : d≠0 := hd
  have huv : ∀ a b, M a b=dot (u a) (v b) := by
    intro a b
    have H := h3 i j a k l b
    unfold det3 at H
    simp [u,v,dot]
    have he : M a b*d = M a k*(M i b*M j l-M i l*M j b)+M a l*(M i k*M j b-M i b*M j k) := by
      dsimp [d,det2]
      grind
    grind
  refine ⟨u,v,huv,⟨i,j,?_⟩,⟨k,l,?_⟩⟩
  · exact hd
  · have H : det2 (product u v) i j k l=det2 M i j k l := by simp [det2,product,←huv]
    rw [det2_product] at H
    intro hz
    rw [hz] at H
    grind

def Active (Z : R → C → Prop) : Prop := (∀ i, ∃ j, ¬Z i j) ∧ (∀ j, ∃ i, ¬Z i j)
def Nonconstant {T A : Type} (f : T → A) : Prop := ∃ i j, f i≠f j

def ExactColor (Z : R → C → Prop) (rc : R → Option F) (cc : C → Option F) : Prop :=
  (∀ i j, Z i j ↔ rc i=cc j) ∧ Nonconstant rc ∧ Nonconstant cc

def ExactMatrix (Z : R → C → Prop) (M : R → C → F) : Prop :=
  RankTwo M ∧ (∀ i j, M i j=0 ↔ Z i j)

theorem rankTwo_exact_iff (Z : R → C → Prop) (ha:Active Z) :
    (∃ M : R → C → F, ExactMatrix Z M) ↔
    (∃ (rc : R → Option F) (cc : C → Option F), ExactColor Z rc cc) := by
  constructor
  · intro ⟨M,hr,hz⟩
    obtain ⟨u,v,hm,hu,hv⟩:=factorization M hr
    have un : ∀ i, nz (u i) := by
      intro i
      obtain ⟨j,hj⟩:=ha.1 i
      have hn : M i j≠0 := fun h=>hj ((hz i j).mp h)
      rw [hm] at hn
      unfold nz dot at *
      grind
    have vn : ∀ j, nz (v j) := by
      intro j
      obtain ⟨i,hi⟩:=ha.2 j
      have hn : M i j≠0 := fun h=>hi ((hz i j).mp h)
      rw [hm] at hn
      unfold nz dot at *
      grind
    refine ⟨fun i=>kernel (u i),fun j=>direction (v j),?_,?_,?_⟩
    · intro i j
      rw [kernel_dot_iff _ _ (un i) (vn j),←hm]
      exact (hz i j).symm
    · obtain ⟨i,j,hij⟩:=hu
      exact ⟨i,j,fun hh=>hij ((kernel_eq_iff _ _ (un i) (un j)).mp hh)⟩
    · obtain ⟨i,j,hij⟩:=hv
      exact ⟨i,j,fun hh=>hij ((direction_eq_iff _ _ (vn i) (vn j)).mp hh)⟩
  · intro ⟨rc,cc,hz,hr,hc⟩
    let u : R → Vec F := fun i=>rowRep (rc i)
    let v : C → Vec F := fun j=>colRep (cc j)
    have hu : ∃ i j, wedge (u i) (u j)≠0 := by
      obtain ⟨i,j,hij⟩:=hr
      refine ⟨i,j,?_⟩
      intro hh
      have he:kernel (u i)=kernel (u j):=(kernel_eq_iff _ _ (rowRep_nz _) (rowRep_nz _)).mpr hh
      exact hij (by simpa [u,rowRep_kernel] using he)
    have hv : ∃ i j, wedge (v i) (v j)≠0 := by
      obtain ⟨i,j,hij⟩:=hc
      refine ⟨i,j,?_⟩
      intro hh
      have he:direction (v i)=direction (v j):=(direction_eq_iff _ _ (colRep_nz _) (colRep_nz _)).mpr hh
      exact hij (by simpa [v,colRep_direction] using he)
    refine ⟨product u v,rankTwo_product u v hu hv,?_⟩
    intro i j
    unfold product
    rw [←kernel_dot_iff _ _ (rowRep_nz (rc i)) (colRep_nz (cc j))]
    simpa [u,v,rowRep_kernel,colRep_direction] using (hz i j).symm

-- In any exact coloring the zero relation has rectangular closure.
def Rectangular (Z : R → C → Prop) : Prop :=
  ∀ i j a b, Z i a → Z i b → Z j a → Z j b

theorem exactColor_rectangular {Z : R → C → Prop} {rc:R→Option F} {cc:C→Option F}
    (h:ExactColor Z rc cc) : Rectangular Z := by
  intro i j a b hia hib hja
  apply (h.1 j b).mpr
  exact ((h.1 j a).mp hja).trans (((h.1 i a).mp hia).symm.trans ((h.1 i b).mp hib))

theorem rankTwo_rectangular {Z : R → C → Prop} (ha:Active Z) (M:R→C→F)
    (h:ExactMatrix Z M) : Rectangular Z := by
  obtain ⟨rc,cc,hc⟩ := (rankTwo_exact_iff Z ha).mp ⟨M,h⟩
  exact exactColor_rectangular hc

-- Rectangular closure is also sufficient for the zero-relation color model
-- over an unbounded palette; isolated vertices receive private labels.
abbrev Palette (R C : Type) := Sum (C → Prop) (Sum R C)
noncomputable def canonicalRow (Z:R→C→Prop) (i:R) : Palette R C := by
  classical
  exact if ∃ j, Z i j then .inl (Z i) else .inr (.inl i)
noncomputable def canonicalCol (Z:R→C→Prop) (j:C) : Palette R C := by
  classical
  exact if ∃ i, Z i j then .inl (fun b=>∃ i, Z i j ∧ Z i b) else .inr (.inr j)

theorem rectangular_canonical (Z:R→C→Prop) (hr:Rectangular Z) (i:R) (j:C) :
    Z i j ↔ canonicalRow Z i=canonicalCol Z j := by
  classical
  constructor
  · intro hij
    simp only [canonicalRow,canonicalCol,ite_eq_left (show ∃ b,Z i b from ⟨j,hij⟩),
      ite_eq_left (show ∃ a,Z a j from ⟨i,hij⟩),Sum.inl.injEq]
    funext b
    apply propext
    constructor
    · intro hib; exact ⟨i,hij,hib⟩
    · intro ⟨a,haj,hab⟩; exact hr a i j b haj hab hij
  · intro he
    by_cases hi:∃ b,Z i b <;> by_cases hj:∃ a,Z a j <;> simp [canonicalRow,canonicalCol,hi,hj] at he
    obtain ⟨a,haj⟩:=hj
    have hb := congrFun he j
    exact hb.mpr ⟨a,haj,haj⟩

theorem rectangular_iff_color (Z:R→C→Prop) :
    Rectangular Z ↔ ∃ (r:R→Palette R C) (c:C→Palette R C), ∀ i j, Z i j ↔ r i=c j := by
  constructor
  · intro h; exact ⟨canonicalRow Z,canonicalCol Z,rectangular_canonical Z h⟩
  · intro ⟨r,c,h⟩ i j a b hia hib hja
    exact (h j b).mpr (((h j a).mp hja).trans (((h i a).mp hia).symm.trans ((h i b).mp hib)))

-- Collapse every nontrivial zero biclique to one representative on each side.
-- h is their number; a and b are the isolated row/column counts.
abbrev Side (h a : Nat) := Sum (Fin h) (Fin a)
def compZero {h a b : Nat} : Side h a → Side h b → Prop
  | .inl i, .inl j => i=j
  | _, _ => False

def GoodColor {h a b : Nat} {T:Type} (r:Side h a→T) (c:Side h b→T) : Prop :=
  (∀ i j, compZero i j ↔ r i=c j) ∧ Nonconstant r ∧ Nonconstant c

def need (h a:Nat) : Nat := if h≥2 then (if a=0 then 0 else 1) else 2-h

theorem need_le (h a:Nat) (ha:h+a≥2) : need h a≤a := by
  unfold need; split <;> (try split) <;> omega

theorem need_pos (h a:Nat) (ha:0<a) : 0<need h a := by
  unfold need; split <;> (try split) <;> omega

theorem need_bound (h a:Nat) (_ha:h+a≥2) : h+need h a≥2 := by
  unfold need; split <;> (try split) <;> omega

-- A list of 'need' distinct isolate colors is forced by side rank.
theorem isolate_list {h a:Nat} {T:Type} (r:Side h a→T) (hn:Nonconstant r) :
    ∃ L:List T, L.Nodup ∧ L.length=need h a ∧ ∀ x∈L, ∃ i:Fin a,r (.inr i)=x := by
  by_cases hh:h≥2
  · by_cases ha:a=0
    · exact ⟨[],by simp,by simp [need,hh,ha],by simp⟩
    · let i:Fin a := ⟨0,by omega⟩
      refine ⟨[r (.inr i)],by simp,by simp [need,hh,ha],?_⟩
      intro x hx; exact ⟨i,(List.mem_singleton.mp hx).symm⟩
  · have hs:h=0 ∨ h=1:=by omega
    obtain ⟨i,j,hij⟩:=hn
    cases hs with
    | inl h0 =>
      subst h
      cases i with
      | inl i => exact Fin.elim0 i
      | inr i =>
        cases j with
        | inl j => exact Fin.elim0 j
        | inr j =>
          refine ⟨[r (.inr i),r (.inr j)],by simpa using hij,by simp [need],?_⟩
          intro x hx
          simp at hx
          rcases hx with hx|hx
          · exact ⟨i,hx.symm⟩
          · exact ⟨j,hx.symm⟩
    | inr h1 =>
      subst h
      cases i with
      | inr i =>
        refine ⟨[r (.inr i)],by simp,by simp [need],?_⟩
        intro x hx; exact ⟨i,(List.mem_singleton.mp hx).symm⟩
      | inl i =>
        cases j with
        | inr j =>
          refine ⟨[r (.inr j)],by simp,by simp [need],?_⟩
          intro x hx; exact ⟨j,(List.mem_singleton.mp hx).symm⟩
        | inl j =>
          have he:i=j:=Fin.ext (by have hi:=i.isLt; have hj:=j.isLt; omega)
          exact False.elim (hij (congrArg (fun z=>r (.inl z)) he))

theorem fin_color_lower {h a b t:Nat} (r:Side h a→Fin t) (c:Side h b→Fin t)
    (H:GoodColor r c) : h+need h a+need h b≤t := by
  obtain ⟨LR,hrn,hrl,hrmem⟩:=isolate_list r H.2.1
  obtain ⟨LC,hcn,hcl,hcmem⟩:=isolate_list c H.2.2
  let LM := (List.finRange h).map (fun i=>r (.inl i))
  have he (i:Fin h) : r (.inl i)=c (.inl i) := (H.1 _ _).mp rfl
  have hinj (i j:Fin h) : i≠j → r (.inl i)≠r (.inl j) := by
    intro hij eq
    exact hij ((H.1 _ _).mpr (eq.trans (he j)))
  have hmn : LM.Nodup := by
    apply List.Pairwise.map (fun i=>r (.inl i)) hinj (List.nodup_finRange h)
  have hmr : ∀ x∈LM, ∀ y∈LR, x≠y := by
    intro x hx y hy eq
    obtain ⟨i,_,hi⟩:=List.mem_map.mp hx
    obtain ⟨j,hj⟩:=hrmem y hy
    have hh : r (.inr j)=c (.inl i):=hj.trans (eq.symm.trans (hi.symm.trans (he i)))
    exact (H.1 _ _).mpr hh
  have hmc : ∀ x∈LM, ∀ y∈LC, x≠y := by
    intro x hx y hy eq
    obtain ⟨i,_,hi⟩:=List.mem_map.mp hx
    obtain ⟨j,hj⟩:=hcmem y hy
    have hh : r (.inl i)=c (.inr j):=hi.trans (eq.trans hj.symm)
    exact (H.1 _ _).mpr hh
  have hrc : ∀ x∈LR, ∀ y∈LC, x≠y := by
    intro x hx y hy eq
    obtain ⟨i,hi⟩:=hrmem x hx
    obtain ⟨j,hj⟩:=hcmem y hy
    exact (H.1 _ _).mpr (hi.trans (eq.trans hj.symm))
  have hnodup : (LM++LR++LC).Nodup := by
    apply List.nodup_append.mpr
    refine ⟨List.nodup_append.mpr ⟨hmn,hrn,hmr⟩,hcn,?_⟩
    intro x hx y hy
    rcases List.mem_append.mp hx with hx|hx
    · exact hmc x hx y hy
    · exact hrc x hx y hy
  have hs : LM++LR++LC ⊆ List.finRange t := fun x _=>List.mem_finRange x
  have hlen := hnodup.length_le_of_subset hs
  simpa [LM,hrl,hcl,Nat.add_assoc] using hlen

-- Sufficiency: assign the mixed classes initial distinct labels, and use
-- disjoint consecutive private palettes of the minimum necessary sizes.
def privateIndex (h a:Nat) (i:Fin a) : Nat := min i.val (need h a-1)

theorem private_lt (h a:Nat) (i:Fin a) : privateIndex h a i<need h a := by
  have hp:=need_pos h a (by have hi:=i.isLt; omega)
  unfold privateIndex
  have hm:=Nat.min_le_right i.val (need h a-1)
  omega

theorem side_nonconstant {h a:Nat} {T:Type} (f:Side h a→T) (ha:h+a≥2)
    (hM:∀ i j:Fin h,i≠j→f (.inl i)≠f (.inl j))
    (hI:∀ i:Fin h,∀ j:Fin a,f (.inl i)≠f (.inr j))
    (hP:∀ i j:Fin a,privateIndex h a i≠privateIndex h a j→f (.inr i)≠f (.inr j)) : Nonconstant f := by
  by_cases h2:h≥2
  · let i:Fin h:=⟨0,by omega⟩; let j:Fin h:=⟨1,by omega⟩
    exact ⟨.inl i,.inl j,hM i j (by intro eq; have e:=congrArg Fin.val eq; simp [i,j] at e)⟩
  · by_cases h1:h=1
    · let i:Fin h:=⟨0,by omega⟩; let j:Fin a:=⟨0,by omega⟩
      exact ⟨.inl i,.inr j,hI i j⟩
    · have h0:h=0:=by omega
      let i:Fin a:=⟨0,by omega⟩; let j:Fin a:=⟨1,by omega⟩
      refine ⟨.inr i,.inr j,hP i j ?_⟩
      simp [privateIndex,need,h0,i,j]

def rowColor {h a b t:Nat} (ht:h+need h a+need h b≤t) : Side h a→Fin t
  | .inl i=>⟨i.val,by have hi:=i.isLt; omega⟩
  | .inr i=>⟨h+privateIndex h a i,by have hi:=private_lt h a i; omega⟩
def colColor {h a b t:Nat} (ht:h+need h a+need h b≤t) : Side h b→Fin t
  | .inl i=>⟨i.val,by have hi:=i.isLt; omega⟩
  | .inr i=>⟨h+need h a+privateIndex h b i,by have hi:=private_lt h b i; omega⟩

theorem fin_color_upper {h a b t:Nat} (ha:h+a≥2) (hb:h+b≥2)
    (ht:h+need h a+need h b≤t) : GoodColor (rowColor ht) (colColor ht) := by
  refine ⟨?_,?_,?_⟩
  · intro i j
    cases i with
    | inl i=>
      cases j with
      | inl j=>
        simp [compZero,rowColor,colColor,Fin.ext_iff]
      | inr j=>
        simp [compZero,rowColor,colColor,Fin.ext_iff]
        have hi:=i.isLt; omega
    | inr i=>
      cases j with
      | inl j=>
        simp [compZero,rowColor,colColor,Fin.ext_iff]
        have hj:=j.isLt; omega
      | inr j=>
        simp [compZero,rowColor,colColor,Fin.ext_iff]
        have hi:=private_lt h a i; omega
  · apply side_nonconstant _ ha
    · intro i j hn he; exact hn (Fin.ext (congrArg (fun z:Fin t=>z.val) he))
    · intro i j he; have hv:=congrArg Fin.val he; have hi:=i.isLt; simp [rowColor] at hv; omega
    · intro i j hn he; have hv:=congrArg Fin.val he; simp [rowColor] at hv; omega
  · apply side_nonconstant _ hb
    · intro i j hn he; exact hn (Fin.ext (congrArg (fun z:Fin t=>z.val) he))
    · intro i j he; have hv:=congrArg Fin.val he; have hi:=i.isLt; simp [colColor] at hv; omega
    · intro i j hn he; have hv:=congrArg Fin.val he; simp [colColor] at hv; omega

theorem finite_palette_exact {h a b t:Nat} (ha:h+a≥2) (hb:h+b≥2) :
    (∃ (r:Side h a→Fin t) (c:Side h b→Fin t),GoodColor r c) ↔ h+need h a+need h b≤t := by
  constructor
  · intro ⟨r,c,H⟩; exact fin_color_lower r c H
  · intro ht; exact ⟨rowColor ht,colColor ht,fin_color_upper ha hb ht⟩

-- Every rank-two matrix has exactly one factorization for each independent
-- choice of the two row factors at a fixed nonzero minor. This is the
-- literal GL(2) fiber bijection, not merely an assumed division factor.
def solve (a b : Vec F) (s t:F) : Vec F :=
  ((s*b.2-a.2*t)/wedge a b,(a.1*t-s*b.1)/wedge a b)

theorem solve_dots (a b:Vec F) (s t:F) (h:wedge a b≠0) :
    dot a (solve a b s t)=s ∧ dot b (solve a b s t)=t := by
  unfold solve dot wedge at *
  constructor <;> grind

theorem dot_unique (a b x y:Vec F) (h:wedge a b≠0)
    (ha:dot a x=dot a y) (hb:dot b x=dot b y) : x=y := by
  apply Prod.ext
  · unfold dot wedge at *; grind
  · unfold dot wedge at *; grind

theorem dot_symm (a b:Vec F) : dot a b=dot b a := by unfold dot; grind

structure Factor (M:R→C→F) where
  u : R→Vec F
  v : C→Vec F
  equation : ∀ r c,M r c=dot (u r) (v c)

theorem factor_wedges (M:R→C→F) (f:Factor M) (i j:R) (k l:C)
    (hd:det2 M i j k l≠0) : wedge (f.u i) (f.u j)≠0 ∧ wedge (f.v k) (f.v l)≠0 := by
  have he:det2 M i j k l=det2 (product f.u f.v) i j k l := by simp [det2,product,f.equation]
  rw [det2_product] at he
  constructor <;> intro H <;> rw [H] at he <;> grind

theorem factor_pivot_unique (M:R→C→F) (i j:R) (k l:C) (hd:det2 M i j k l≠0)
    (f g:Factor M) (hi:f.u i=g.u i) (hj:f.u j=g.u j) : f=g := by
  have hw:=factor_wedges M f i j k l hd
  have hv : f.v=g.v := by
    funext c
    apply dot_unique (f.u i) (f.u j) _ _ hw.1
    · rw [←f.equation,hi,←g.equation]
    · rw [←f.equation,hj,←g.equation]
  have hu : f.u=g.u := by
    funext r
    apply dot_unique (f.v k) (f.v l) _ _ hw.2
    · rw [dot_symm (f.v k),←f.equation,dot_symm (f.v k),hv,←g.equation]
    · rw [dot_symm (f.v l),←f.equation,dot_symm (f.v l),hv,←g.equation]
  cases f; cases g; simp_all

theorem factor_pivot_surj (M:R→C→F) (i j:R) (k l:C) (hd:det2 M i j k l≠0)
    (h3:∀ r s t a b c,det3 M r s t a b c=0) (a b:Vec F) (hab:wedge a b≠0) :
    ∃ f:Factor M,f.u i=a ∧ f.u j=b := by
  let v : C→Vec F := fun c=>solve a b (M i c) (M j c)
  have hv (c:C) : dot a (v c)=M i c ∧ dot b (v c)=M j c := solve_dots a b _ _ hab
  have hp : det2 M i j k l=wedge a b*wedge (v k) (v l) := by
    unfold det2
    rw [←(hv k).1,←(hv l).2,←(hv l).1,←(hv k).2]
    unfold wedge dot
    grind
  have hvl:wedge (v k) (v l)≠0 := by intro H; rw [H] at hp; grind
  let u : R→Vec F := fun r=>solve (v k) (v l) (M r k) (M r l)
  have hu (r:R) : dot (u r) (v k)=M r k ∧ dot (u r) (v l)=M r l := by
    rw [dot_symm (u r) (v k),dot_symm (u r) (v l)]
    exact solve_dots _ _ _ _ hvl
  have hi:u i=a := by
    apply dot_unique (v k) (v l) _ _ hvl
    · rw [dot_symm (v k),dot_symm (v k), (hu i).1,(hv k).1]
    · rw [dot_symm (v l),dot_symm (v l), (hu i).2,(hv l).1]
  have hj:u j=b := by
    apply dot_unique (v k) (v l) _ _ hvl
    · rw [dot_symm (v k),dot_symm (v k), (hu j).1,(hv k).2]
    · rw [dot_symm (v l),dot_symm (v l), (hu j).2,(hv l).2]
  have heq : ∀ r c,M r c=dot (u r) (v c) := by
    intro r c
    have H:=h3 i j r k l c
    have H2:=det3_product u v i j r k l c
    unfold det3 product at H2
    rw [hi,hj,(hv k).1,(hv l).1,(hv c).1,(hv k).2,(hv l).2,(hv c).2,(hu r).1,(hu r).2] at H2
    unfold det3 at H
    unfold det2 at hd
    have H4:(M i k*M j l-M i l*M j k)*(M r c-dot (u r) (v c))=0 := by grind
    grind
  exact ⟨⟨u,v,heq⟩,hi,hj⟩

theorem rankTwo_pivot_bijection (M:R→C→F) (i j:R) (k l:C) (hd:det2 M i j k l≠0)
    (h3:∀ r s t a b c,det3 M r s t a b c=0) (a b:Vec F) (hab:wedge a b≠0) :
    ∃ f:Factor M,f.u i=a ∧ f.u j=b ∧ ∀ g:Factor M,g.u i=a→g.u j=b→g=f := by
  obtain ⟨f,hi,hj⟩:=factor_pivot_surj M i j k l hd h3 a b hab
  exact ⟨f,hi,hj,fun g gi gj=>factor_pivot_unique M i j k l hd g f (gi.trans hi.symm) (gj.trans hj.symm)⟩

-- A positive falling-factorial expansion for exact-support counts. In the
-- formula x=q-1, the normalized term is x^m (x)_(k-2).
def falling (x:Int) : Nat→Int
  | 0=>1
  | k+1=>falling x k*(x-(k:Int))

def evalFall (x:Int) : List (Nat×Nat)→Int
  | []=>0
  | (k,c)::l=>(c:Int)*falling x k+evalFall x l

def mulX : List (Nat×Nat)→List (Nat×Nat)
  | []=>[]
  | (k,c)::l=>(k+1,c)::(k,k*c)::mulX l

theorem falling_recurrence (x:Int) (k:Nat) : x*falling x k=falling x (k+1)+(k:Int)*falling x k := by
  simp only [falling]; grind

theorem mulX_eval (x:Int) (l:List (Nat×Nat)) : evalFall x (mulX l)=x*evalFall x l := by
  induction l with
  | nil=>simp [evalFall,mulX]
  | cons a l ih=>
    rcases a with ⟨k,c⟩
    simp only [mulX,evalFall,ih,Int.natCast_mul]
    have he:=falling_recurrence x k
    grind

def powTimes (m k:Nat) : List (Nat×Nat) :=
  match m with
  | 0=>[(k,1)]
  | m+1=>mulX (powTimes m k)

theorem powTimes_eval (x:Int) (m k:Nat) : evalFall x (powTimes m k)=x^m*falling x k := by
  induction m with
  | zero=>simp [powTimes,evalFall]
  | succ m ih=>rw [powTimes,mulX_eval,ih,Int.pow_succ]; grind

-- All coefficients are natural by construction. Multiplicities can be
-- incorporated simply by repeating a term; addition concatenates lists.
theorem evalFall_append (x:Int) (a b:List (Nat×Nat)) : evalFall x (a++b)=evalFall x a+evalFall x b := by
  induction a with
  | nil=>simp [evalFall]
  | cons p a ih=>rcases p with ⟨k,c⟩; simp [evalFall,ih,Int.add_assoc]

def exactTerms (x:Int) : List (Nat×Nat)→Int
  | []=>0
  | (m,k)::l=>x^m*falling x k+exactTerms x l

def expandTerms : List (Nat×Nat)→List (Nat×Nat)
  | []=>[]
  | (m,k)::l=>powTimes m k++expandTerms l

theorem positive_falling_expansion (l:List (Nat×Nat)) : ∃ cs:List (Nat×Nat),∀ x:Int,exactTerms x l=evalFall x cs := by
  refine ⟨expandTerms l,?_⟩
  intro x
  induction l with
  | nil=>rfl
  | cons a l ih=>rcases a with ⟨m,k⟩; simp [expandTerms,exactTerms,evalFall_append,powTimes_eval,ih]

-- Bridge from arbitrary support rows/columns to the compressed zero
-- biclique layout. A layout is a partition of the nontrivial components
-- and a bijective enumeration of isolated vertices on each side.
structure Layout (Z:R→C→Prop) (h a b:Nat) where
  row : R→Side h a
  col : C→Side h b
  row_surj : Function.Surjective row
  col_surj : Function.Surjective col
  row_isolate : ∀ i j k, row i=.inr k→row j=.inr k→i=j
  col_isolate : ∀ i j k, col i=.inr k→col j=.inr k→i=j
  zero : ∀ i j, Z i j↔compZero (row i) (col j)

def ZColor {T:Type} (Z:R→C→Prop) (r:R→T) (c:C→T) : Prop :=
  (∀ i j,Z i j↔r i=c j) ∧ Nonconstant r ∧ Nonconstant c

theorem layout_color_iff {Z:R→C→Prop} {h a b:Nat} (L:Layout Z h a b) (T:Type) :
    (∃ (r:R→T) (c:C→T),ZColor Z r c) ↔
    (∃ (r:Side h a→T) (c:Side h b→T),GoodColor r c) := by
  constructor
  · intro ⟨r,c,H⟩
    classical
    let ri : Side h a→R := fun i=>Classical.choose (L.row_surj i)
    let ci : Side h b→C := fun i=>Classical.choose (L.col_surj i)
    have hr (i:Side h a):L.row (ri i)=i := Classical.choose_spec (L.row_surj i)
    have hc (i:Side h b):L.col (ci i)=i := Classical.choose_spec (L.col_surj i)
    have hre (i j:R) (hij:L.row i=L.row j) : r i=r j := by
      cases E:L.row i with
      | inl k=>
        let c0:=ci (.inl k)
        have h1:compZero (L.row i) (L.col c0) := by rw [E,hc]; rfl
        have h2:compZero (L.row j) (L.col c0) := by rw [←hij]; exact h1
        exact ((H.1 i c0).mp ((L.zero i c0).mpr h1)).trans (((H.1 j c0).mp ((L.zero j c0).mpr h2)).symm)
      | inr k=>exact congrArg r (L.row_isolate i j k E (hij.symm.trans E))
    have hce (i j:C) (hij:L.col i=L.col j) : c i=c j := by
      cases E:L.col i with
      | inl k=>
        let r0:=ri (.inl k)
        have h1:compZero (L.row r0) (L.col i) := by rw [E,hr]; rfl
        have h2:compZero (L.row r0) (L.col j) := by rw [←hij]; exact h1
        exact (((H.1 r0 i).mp ((L.zero r0 i).mpr h1)).symm).trans ((H.1 r0 j).mp ((L.zero r0 j).mpr h2))
      | inr k=>exact congrArg c (L.col_isolate i j k E (hij.symm.trans E))
    refine ⟨fun i=>r (ri i),fun j=>c (ci j),?_,?_,?_⟩
    · intro i j
      have he:compZero i j↔Z (ri i) (ci j) := by rw [L.zero,hr,hc]
      exact he.trans (H.1 _ _)
    · obtain ⟨i,j,hij⟩:=H.2.1
      refine ⟨L.row i,L.row j,?_⟩
      intro eq
      exact hij ((hre i _ (hr _).symm).trans (eq.trans (hre _ j (hr _))))
    · obtain ⟨i,j,hij⟩:=H.2.2
      refine ⟨L.col i,L.col j,?_⟩
      intro eq
      exact hij ((hce i _ (hc _).symm).trans (eq.trans (hce _ j (hc _))))
  · intro ⟨r,c,H⟩
    refine ⟨fun i=>r (L.row i),fun j=>c (L.col j),?_,?_,?_⟩
    · intro i j; exact (L.zero i j).trans (H.1 _ _)
    · obtain ⟨i,j,hij⟩:=H.2.1
      obtain ⟨i0,hi⟩:=L.row_surj i
      obtain ⟨j0,hj⟩:=L.row_surj j
      exact ⟨i0,j0,by simpa [hi,hj] using hij⟩
    · obtain ⟨i,j,hij⟩:=H.2.2
      obtain ⟨i0,hi⟩:=L.col_surj i
      obtain ⟨j0,hj⟩:=L.col_surj j
      exact ⟨i0,j0,by simpa [hi,hj] using hij⟩

theorem color_relabel {A B:Type} (Z:R→C→Prop) (f:A→B) (hf:Function.Injective f)
    (r:R→A) (c:C→A) (H:ZColor Z r c) : ZColor Z (fun i=>f (r i)) (fun j=>f (c j)) := by
  refine ⟨?_,?_,?_⟩
  · intro i j; exact (H.1 i j).trans ⟨congrArg f,fun he=>hf he⟩
  · obtain ⟨i,j,hij⟩:=H.2.1; exact ⟨i,j,fun e=>hij (hf e)⟩
  · obtain ⟨i,j,hij⟩:=H.2.2; exact ⟨i,j,fun e=>hij (hf e)⟩

-- A finite field of order q has exactly q+1 projective directions. Supply
-- any bijection as a pair of injective maps; their actual names do not matter.
-- Thus this result is independent of the field characteristic or representation.
theorem exact_support_threshold {Z:R→C→Prop} {h a b q:Nat} (L:Layout Z h a b)
    (ha:Active Z) (hr:h+a≥2) (hc:h+b≥2)
    (f:Option F→Fin (q+1)) (g:Fin (q+1)→Option F)
    (hf:Function.Injective f) (hg:Function.Injective g) :
    (∃ M:R→C→F,ExactMatrix Z M) ↔ h+need h a+need h b≤q+1 := by
  rw [rankTwo_exact_iff Z ha]
  constructor
  · intro ⟨r,c,H⟩
    have H0:ZColor Z r c:=H
    have H1:∃ (r:R→Fin (q+1)) (c:C→Fin (q+1)),ZColor Z r c:=⟨_,_,color_relabel Z f hf r c H0⟩
    exact (finite_palette_exact hr hc).mp ((layout_color_iff L _).mp H1)
  · intro ht
    obtain ⟨r,c,H⟩:=(layout_color_iff L (Fin (q+1))).mpr ((finite_palette_exact hr hc).mpr ht)
    exact ⟨_,_,color_relabel Z g hg r c H⟩

#print axioms direction_eq_iff
#print axioms kernel_dot_iff
#print axioms det2_product
#print axioms det3_product
#print axioms factorization
#print axioms rankTwo_exact_iff
#print axioms rankTwo_rectangular
#print axioms rectangular_iff_color
#print axioms fin_color_lower
#print axioms fin_color_upper
#print axioms finite_palette_exact
#print axioms factor_pivot_unique
#print axioms factor_pivot_surj
#print axioms rankTwo_pivot_bijection
#print axioms powTimes_eval
#print axioms positive_falling_expansion
#print axioms layout_color_iff
#print axioms exact_support_threshold
end RankTwoExact80
