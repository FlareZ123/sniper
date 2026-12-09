import Std

/-! Independent full heterogeneous L-Grundy substitution theorem.
Lists are stored newest first: a legal new choice x has a closed-neighborhood
witness not covered by any vertex in the tail.  Distinctness is explicit.
The upper bound is an amortized-credit proof, independent of the author's
static charge/removal construction. -/
namespace LSubstitution

universe u v
variable {X : Type u} {B : Type v}

def Closed (R : X → X → Prop) (x y : X) : Prop := x = y ∨ R x y

def Valid (W C : X → X → Prop) : List X → Prop
  | [] => True
  | x :: xs => x ∉ xs ∧ Valid W C xs ∧ ∃ y, W x y ∧ ∀ z ∈ xs, ¬ C z y

abbrev LSeq (R : X → X → Prop) := Valid (Closed R) R

theorem valid_nodup {W C : X → X → Prop} {S : List X} (h : Valid W C S) : S.Nodup := by
  induction S with
  | nil => exact List.nodup_nil
  | cons x xs ih => exact List.nodup_cons.mpr ⟨h.1, ih h.2.1⟩

/-- Source's literal distinct-list condition (oldest vertex first). -/
def Literal (W C : X → X → Prop) (S : List X) : Prop :=
  S.Nodup ∧ ∀ pre x post, S = pre ++ x :: post →
    ∃ y, W x y ∧ ∀ z ∈ pre, ¬ C z y

theorem valid_split {W C : X → X → Prop} {pre post : List X} {x : X}
    (h : Valid W C (pre ++ x :: post)) : ∃ y, W x y ∧ ∀ z ∈ post, ¬ C z y := by
  induction pre with
  | nil => exact h.2.2
  | cons a p ih => exact ih h.2.1

theorem nodup_rev (S : List X) : S.reverse.Nodup ↔ S.Nodup := by
  simp only [List.Nodup, List.pairwise_reverse]
  constructor <;> intro h <;> exact h.imp (fun q => Ne.symm q)

theorem valid_iff_reverse_literal (W C : X → X → Prop) (S : List X) :
    Valid W C S.reverse ↔ Literal W C S := by
  constructor
  · intro h
    constructor
    · exact (nodup_rev S).mp (valid_nodup h)
    · intro pre x post eq
      have hh : Valid W C (post.reverse ++ x :: pre.reverse) := by
        simpa [eq, List.reverse_append, List.reverse_cons, List.append_assoc] using h
      obtain ⟨y, hy, hz⟩ := valid_split hh
      exact ⟨y, hy, fun z zm => hz z (List.mem_reverse.mpr zm)⟩
  · intro h
    have aux (T : List X) (hT : T.Nodup)
        (hw : ∀ pre x post, T = pre ++ x :: post → ∃ y, W x y ∧ ∀ z ∈ post, ¬ C z y) :
        Valid W C T := by
      induction T with
      | nil => trivial
      | cons x xs ih =>
        exact ⟨(List.nodup_cons.mp hT).1,
          ih (List.nodup_cons.mp hT).2 (fun pre a post eq => hw (x::pre) a post (by simp [eq])),
          hw [] x xs rfl⟩
    apply aux S.reverse ((nodup_rev S).mpr h.1)
    intro pre x post eq
    have hh : S = post.reverse ++ x :: pre.reverse := by
      have := congrArg List.reverse eq
      simpa [List.reverse_append, List.reverse_cons, List.append_assoc] using this
    obtain ⟨y, hy, hz⟩ := h.2 post.reverse x pre.reverse hh
    exact ⟨y, hy, fun z zm => hz z (List.mem_reverse.mpr zm)⟩

/-- Base graph R and internal disjoint graph E.  The owner map partitions X. -/
structure Model (X : Type u) (B : Type v) where
  owner : X → B
  R : B → B → Prop
  E : X → X → Prop
  rIrrefl : ∀ b, ¬ R b b
  rSymm : ∀ {a b}, R a b → R b a
  eIrrefl : ∀ x, ¬ E x x
  eSymm : ∀ {x y}, E x y → E y x
  localEdge : ∀ {x y}, E x y → owner x = owner y
  nonempty : ∀ b, ∃ x, owner x = b

namespace Model
variable (M : Model X B)

def SubAdj (x y : X) : Prop := M.R (M.owner x) (M.owner y) ∨ M.E x y

theorem subAdj_irrefl (x : X) : ¬ M.SubAdj x x := by
  exact fun h => h.elim (M.rIrrefl _) (M.eIrrefl _)

theorem subAdj_symm {x y : X} (h : M.SubAdj x y) : M.SubAdj y x :=
  h.elim (fun h => Or.inl (M.rSymm h)) (fun h => Or.inr (M.eSymm h))

def Iso (b : B) : Prop := ∃ y, M.owner y = b ∧ ∀ x, ¬ M.E x y

def BCover (a b : B) : Prop := M.R a b ∨ (a = b ∧ ¬ M.Iso a)

abbrev BaseSeq := Valid (Closed M.R) M.BCover

def Sel (S : List X) (b : B) : Prop := ∃ x ∈ S, M.owner x = b

def Ext (S : List X) (b : B) : Prop := ∃ x ∈ S, M.R (M.owner x) b

def BExt (D : List B) (b : B) : Prop := ∃ a ∈ D, M.R a b

noncomputable def restrict (S : List X) (b : B) : List X :=
  S.filter (fun x => @decide (M.owner x = b) (Classical.propDecidable _))

theorem mem_local {x : X} {S : List X} {b : B} :
    x ∈ M.restrict S b ↔ x ∈ S ∧ M.owner x = b := by
  simp [restrict, List.mem_filter]

theorem local_cons_eq (x : X) (S : List X) (b : B) (h : M.owner x = b) :
    M.restrict (x::S) b = x :: M.restrict S b := by simp [restrict, h]

theorem local_cons_ne (x : X) (S : List X) (b : B) (h : M.owner x ≠ b) :
    M.restrict (x::S) b = M.restrict S b := by simp [restrict, h]

theorem sel_cons (x : X) (S : List X) (b : B) :
    M.Sel (x::S) b ↔ M.owner x = b ∨ M.Sel S b := by
  simp only [Sel, List.mem_cons]; constructor
  · rintro ⟨z, (rfl | hz), he⟩
    · exact Or.inl he
    · exact Or.inr ⟨z,hz,he⟩
  · rintro (he | ⟨z,hz,he⟩)
    · exact ⟨x,Or.inl rfl,he⟩
    · exact ⟨z,Or.inr hz,he⟩

theorem ext_cons (x : X) (S : List X) (b : B) :
    M.Ext (x::S) b ↔ M.R (M.owner x) b ∨ M.Ext S b := by
  simp only [Ext, List.mem_cons]; constructor
  · rintro ⟨z, (rfl | hz), he⟩
    · exact Or.inl he
    · exact Or.inr ⟨z,hz,he⟩
  · rintro (he | ⟨z,hz,he⟩)
    · exact ⟨x,Or.inl rfl,he⟩
    · exact ⟨z,Or.inr hz,he⟩

theorem sel_iff_local_nonempty {S : List X} {b : B} : M.Sel S b ↔ M.restrict S b ≠ [] := by
  constructor
  · rintro ⟨x,hx,hb⟩ hn
    have hm := (M.mem_local).mpr ⟨hx,hb⟩
    rw [hn] at hm
    exact List.not_mem_nil hm
  · intro h
    cases e : M.restrict S b with
    | nil => exact False.elim (h e)
    | cons x xs =>
      have hm : x ∈ M.restrict S b := by rw [e]; exact List.mem_cons_self
      obtain ⟨hx,hb⟩ := M.mem_local.mp hm
      exact ⟨x,hx,hb⟩

/-- Any uncovered module's internal selected list is a literal legal L-list. -/
theorem active_local_legal (S : List X) (b : B)
    (h : LSeq M.SubAdj S) (he : ¬ M.Ext S b) : LSeq M.E (M.restrict S b) := by
  induction S with
  | nil => simp [restrict, Valid]
  | cons x xs ih =>
    have he0 : ¬ M.Ext xs b := fun q => he ((M.ext_cons x xs b).mpr (Or.inr q))
    have hloc := ih h.2.1 he0
    by_cases hx : M.owner x = b
    · rw [M.local_cons_eq x xs b hx]
      constructor
      · intro hm; exact h.1 (M.mem_local.mp hm).1
      constructor
      · exact hloc
      · by_cases hs : M.Sel xs b
        · obtain ⟨y,hy,hu⟩ := h.2.2
          have hyb : M.owner y = b := by
            rcases hy with eq | hr | hi
            · simpa [← eq] using hx
            · obtain ⟨z,hz,hzb⟩ := hs
              exact False.elim (hu z hz (Or.inl (by rw [hzb, ← hx]; exact hr)))
            · rw [← M.localEdge hi, hx]
          refine ⟨y, ?_, ?_⟩
          · rcases hy with eq | hr | hi
            · exact Or.inl eq
            · exact False.elim (M.rIrrefl b (by simpa [hx,hyb] using hr))
            · exact Or.inr hi
          · intro z hz hzy
            exact hu z (M.mem_local.mp hz).1 (Or.inr hzy)
        · refine ⟨x, Or.inl rfl, ?_⟩
          intro z hz _
          obtain ⟨hz',hzb⟩ := M.mem_local.mp hz
          exact hs ⟨z,hz',hzb⟩
    · rw [M.local_cons_ne x xs b hx]
      exact hloc

/-- A second selection in a module already externally covered is impossible. -/
theorem no_repeat_covered (x : X) (S : List X)
    (h : LSeq M.SubAdj (x::S)) (hs : M.Sel S (M.owner x)) : ¬ M.Ext S (M.owner x) := by
  rintro ⟨e,he,her⟩
  obtain ⟨z,hz,hzr⟩ := hs
  obtain ⟨y,hy,hu⟩ := h.2.2
  rcases hy with eq | hr | hi
  · exact hu e he (Or.inl (by simpa [← eq] using her))
  · exact hu z hz (Or.inl (by simpa [hzr] using hr))
  · exact hu e he (Or.inl (by rw [← M.localEdge hi]; exact her))

/-- Local maxima, with both a witness list and a universal bound. -/
def LocalMax (l : B → Nat) : Prop := ∀ b,
  (∃ S : List X, LSeq M.E S ∧ (∀ x ∈ S, M.owner x = b) ∧ S.length = l b) ∧
  (∀ S : List X, LSeq M.E S → (∀ x ∈ S, M.owner x = b) → S.length ≤ l b)

variable (l : B → Nat)

theorem localMax_pos (hl : M.LocalMax l) (b : B) : 1 ≤ l b := by
  obtain ⟨x,hx⟩ := M.nonempty b
  apply (hl b).2 [x]
  · simp [Valid, Closed]
  · intro z hz; simp at hz; simpa [hz] using hx

theorem localMax_bound_active (hl : M.LocalMax l) (S : List X) (b : B)
    (h : LSeq M.SubAdj S) (he : ¬ M.Ext S b) : (M.restrict S b).length ≤ l b :=
  (hl b).2 _ (M.active_local_legal S b h he) (fun x hx => (M.mem_local.mp hx).2)

noncomputable def creditAt (S : List X) (b : B) : Nat :=
  if @decide (M.Sel S b ∧ ¬ M.Ext S b) (Classical.propDecidable _) then
    l b - (M.restrict S b).length else 0

noncomputable def weight : List B → Nat
  | [] => 0
  | b::D => weight D + (if @decide (M.BExt D b) (Classical.propDecidable _) then 1 else l b)

/-- The accounting lemma uses a genuine finite, duplicate-free list of all base vertices. -/
noncomputable def credit (enum : List B) (S : List X) : Nat :=
  (enum.map (M.creditAt l S)).sum

theorem sum_le_of_pointwise {f g : B → Nat} (xs : List B)
    (h : ∀ b ∈ xs, g b ≤ f b) : (xs.map g).sum ≤ (xs.map f).sum := by
  induction xs with
  | nil => simp
  | cons b ys ih =>
    have hb := h b List.mem_cons_self
    have hy := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    simp only [List.map_cons, List.sum_cons]
    omega

theorem sum_one_delta {f g : B → Nat} (xs : List B) (b : B) (d e : Nat)
    (hn : xs.Nodup) (hb : b ∈ xs)
    (hother : ∀ a, a ≠ b → g a ≤ f a) (hpoint : g b + d ≤ f b + e) :
    (xs.map g).sum + d ≤ (xs.map f).sum + e := by
  induction xs with
  | nil => contradiction
  | cons a ys ih =>
    by_cases eq : a = b
    · subst a
      have hm := (List.nodup_cons.mp hn).1
      have hsum := sum_le_of_pointwise ys (fun z hz => hother z (fun he => hm (he ▸ hz)))
      simp only [List.map_cons, List.sum_cons]
      omega
    · have htail : b ∈ ys := by
        rcases List.mem_cons.mp hb with he | ht
        · exact False.elim (eq he.symm)
        · exact ht
      have hh := ih (List.nodup_cons.mp hn).2 htail
      have ha := hother a eq
      simp only [List.map_cons, List.sum_cons]
      omega

/-- Other modules' unspent credits can only decrease on a new selection. -/
theorem credit_other (S : List X) (x : X) (b : B) (h : M.owner x ≠ b) :
    M.creditAt l (x::S) b ≤ M.creditAt l S b := by
  have hsel : M.Sel (x::S) b ↔ M.Sel S b := by rw [M.sel_cons]; simp [h]
  have hext : M.Ext S b → M.Ext (x::S) b := fun he => (M.ext_cons x S b).mpr (Or.inr he)
  have hloc := M.local_cons_ne x S b h
  by_cases hn : M.Sel (x::S) b ∧ ¬ M.Ext (x::S) b
  · have ho : M.Sel S b ∧ ¬ M.Ext S b := ⟨hsel.mp hn.1, fun he => hn.2 (hext he)⟩
    simp [creditAt, hn, ho, hloc]
  · simp [creditAt, hn]


theorem credit_inactive_sel (S : List X) (b : B) (hs : ¬ M.Sel S b) :
    M.creditAt l S b = 0 := by simp [creditAt, hs]

theorem credit_inactive_ext (S : List X) (b : B) (he : M.Ext S b) :
    M.creditAt l S b = 0 := by simp [creditAt, he]

theorem credit_active (S : List X) (b : B) (hs : M.Sel S b) (he : ¬ M.Ext S b) :
    M.creditAt l S b = l b - (M.restrict S b).length := by simp [creditAt, hs, he]

theorem ext_same_owner (x : X) (S : List X) (he : ¬ M.Ext S (M.owner x)) :
    ¬ M.Ext (x::S) (M.owner x) := by
  intro h; rcases (M.ext_cons x S _).mp h with hr | ht
  · exact M.rIrrefl _ hr
  · exact he ht

theorem restrict_nil_of_not_sel (S : List X) (b : B) (hs : ¬ M.Sel S b) :
    M.restrict S b = [] := by
  classical
  apply Classical.byContradiction
  intro h
  exact hs (M.sel_iff_local_nonempty.mpr h)

theorem credit_repeat (hl : M.LocalMax l) (x : X) (S : List X)
    (h : LSeq M.SubAdj (x::S)) (hs : M.Sel S (M.owner x)) :
    M.creditAt l (x::S) (M.owner x) + 1 = M.creditAt l S (M.owner x) := by
  have he := M.no_repeat_covered x S h hs
  have he' := M.ext_same_owner x S he
  have hs' : M.Sel (x::S) (M.owner x) := (M.sel_cons x S _).mpr (Or.inl rfl)
  have hb := M.localMax_bound_active l hl (x::S) (M.owner x) h he'
  rw [M.credit_active l _ _ hs' he', M.credit_active l _ _ hs he,
    M.local_cons_eq x S _ rfl] at *
  simp only [List.length_cons] at *
  omega

theorem credit_new_free (hl : M.LocalMax l) (x : X) (S : List X)
    (hs : ¬ M.Sel S (M.owner x)) (he : ¬ M.Ext S (M.owner x)) :
    M.creditAt l (x::S) (M.owner x) + 1 ≤ M.creditAt l S (M.owner x) + l (M.owner x) := by
  have hp := M.localMax_pos l hl (M.owner x)
  have he' := M.ext_same_owner x S he
  have hs' : M.Sel (x::S) (M.owner x) := (M.sel_cons x S _).mpr (Or.inl rfl)
  rw [M.credit_active l _ _ hs' he', M.credit_inactive_sel l _ _ hs,
    M.local_cons_eq x S _ rfl, M.restrict_nil_of_not_sel S _ hs]
  simp
  omega

theorem credit_new_covered (x : X) (S : List X) (he : M.Ext S (M.owner x)) :
    M.creditAt l (x::S) (M.owner x) = M.creditAt l S (M.owner x) := by
  rw [M.credit_inactive_ext l S _ he,
    M.credit_inactive_ext l (x::S) _ ((M.ext_cons x S _).mpr (Or.inr he))]

/-- An open-uncovered vertex in a selected, externally uncovered, isolate-free
module certifies at least one unused unit of local L capacity. -/
theorem credit_from_witness (hl : M.LocalMax l) (S : List X) (y : X)
    (h : LSeq M.SubAdj S) (hs : M.Sel S (M.owner y))
    (hi : ¬ M.Iso (M.owner y)) (hu : ∀ z ∈ S, ¬ M.SubAdj z y) :
    1 ≤ M.creditAt l S (M.owner y) := by
  classical
  have he : ¬ M.Ext S (M.owner y) := by
    rintro ⟨z,hz,hzy⟩; exact hu z hz (Or.inl hzy)
  have hn : ∃ z, M.E z y := by
    apply Classical.byContradiction
    intro hno
    exact hi ⟨y,rfl,fun z hz => hno ⟨z,hz⟩⟩
  obtain ⟨z,hzy⟩ := hn
  have hzb : M.owner z = M.owner y := M.localEdge hzy
  have hl' : LSeq M.E (z :: M.restrict S (M.owner y)) := by
    refine ⟨?_, M.active_local_legal S _ h he, y, Or.inr hzy, ?_⟩
    · intro hz; exact hu z (M.mem_local.mp hz).1 (Or.inr hzy)
    · intro w hw hwy; exact hu w (M.mem_local.mp hw).1 (Or.inr hwy)
  have hb := (hl (M.owner y)).2 _ hl' (by
    intro w hw
    rcases List.mem_cons.mp hw with eq | ht
    · simpa [eq] using hzb
    · exact (M.mem_local.mp ht).2)
  rw [M.credit_active l S _ hs he]
  simp only [List.length_cons] at hb
  omega

theorem weight_cons_min (hl : M.LocalMax l) (b : B) (D : List B) :
    M.weight l D + 1 ≤ M.weight l (b::D) := by
  have hp := M.localMax_pos l hl b
  by_cases h : M.BExt D b <;> simp [weight, h] <;> omega

theorem baseExt_from_sel (S : List X) (D : List B) (hsub : ∀ b ∈ D, M.Sel S b)
    (b : B) : M.BExt D b → M.Ext S b := by
  rintro ⟨a,ha,hab⟩
  obtain ⟨z,hz,hza⟩ := hsub a ha
  exact ⟨z,hz,by simpa [hza] using hab⟩

/-- Upper bound via a prefix-by-prefix invariant.  The unspent credits of all
selected, externally uncovered modules pay for a bad nonfree first selection
without including it in the retained base list.  Covered modules never gain
credit.  This handles arbitrary interleaving, not just block sequences. -/
theorem upper_invariant (hl : M.LocalMax l) (enum : List B) (hen : enum.Nodup)
    (hAll : ∀ b, b ∈ enum) (S : List X) (h : LSeq M.SubAdj S) :
    ∃ D, M.BaseSeq D ∧ (∀ b ∈ D, M.Sel S b) ∧
      S.length + M.credit l enum S ≤ M.weight l D := by
  classical
  induction S with
  | nil =>
    refine ⟨[], trivial, by simp, ?_⟩
    have hz : ∀ b, M.creditAt l [] b = 0 := fun b => M.credit_inactive_sel l [] b (by simp [Sel])
    have zz : ∀ e : List B, (e.map (M.creditAt l [])).sum = 0 := by
      intro e; induction e <;> simp [*]
    simp [credit, weight, zz]
  | cons x S ih =>
    obtain ⟨D,hD,hsub,hbound⟩ := ih h.2.1
    let b := M.owner x
    have hsub' : ∀ a ∈ D, M.Sel (x::S) a :=
      fun a ha => (M.sel_cons x S a).mpr (Or.inr (hsub a ha))
    by_cases hs : M.Sel S b
    · -- repeated module: consume exactly one unit of its local credit
      have hp := M.credit_repeat l hl x S h hs
      have hc : M.credit l enum (x::S) + 1 ≤ M.credit l enum S := by
        unfold credit
        exact sum_one_delta enum b 1 0 hen (hAll b)
          (fun a ha => M.credit_other l S x a (Ne.symm ha)) (by
            change M.creditAt l (x::S) (M.owner x) + 1 ≤ M.creditAt l S (M.owner x) + 0
            omega)
      refine ⟨D,hD,hsub',?_⟩
      simp only [List.length_cons]
      omega
    · have hnotD : b ∉ D := fun hb => hs (hsub b hb)
      have hsubCons : ∀ a ∈ b::D, M.Sel (x::S) a := by
        intro a ha
        rcases List.mem_cons.mp ha with eq | hm
        · exact (M.sel_cons x S a).mpr (Or.inl eq.symm)
        · exact hsub' a hm
      by_cases he : M.Ext S b
      · -- first selection but externally covered: its witness is outside its module
        obtain ⟨y,hy,hu⟩ := h.2.2
        obtain ⟨z,hz,hzb⟩ := he
        have hr : M.R b (M.owner y) := by
          rcases hy with eq | hr | hloc
          · exact False.elim (hu z hz (Or.inl (by rw [← eq]; exact hzb)))
          · exact hr
          · exact False.elim (hu z hz (Or.inl (by rw [← M.localEdge hloc]; exact hzb)))
        let w := M.owner y
        have hnExt : ¬ M.Ext S w := by
          rintro ⟨q,hq,hqw⟩
          exact hu q hq (Or.inl hqw)
        have hnoninc : ∀ a, M.creditAt l (x::S) a ≤ M.creditAt l S a := by
          intro a
          by_cases eq : a = b
          · rw [eq]; exact Nat.le_of_eq (M.credit_new_covered l x S ⟨z,hz,hzb⟩)
          · exact M.credit_other l S x a (Ne.symm eq)
        by_cases hg : ¬ M.Sel S w ∨ M.Iso w
        · -- good first selection: its literal witness works in the retained base
          have hDnew : M.BaseSeq (b::D) := by
            refine ⟨hnotD,hD,w,Or.inr hr,?_⟩
            intro a ha hc
            rcases hc with hR | ⟨heq,hiso⟩
            · exact hnExt (M.baseExt_from_sel S D hsub w ⟨a,ha,hR⟩)
            · rcases hg with hNS | hI
              · exact hNS (heq ▸ hsub a ha)
              · exact hiso (heq.symm ▸ hI)
          have hc : M.credit l enum (x::S) ≤ M.credit l enum S :=
            sum_le_of_pointwise enum (fun a _ => hnoninc a)
          have hw := M.weight_cons_min l hl b D
          refine ⟨b::D,hDnew,hsubCons,?_⟩
          simp only [List.length_cons]
          omega
        · -- bad first selection: charge one unused unit to its witness module
          have hsw : M.Sel S w := by
            apply Classical.byContradiction
            intro h'; exact hg (Or.inl h')
          have hIso : ¬ M.Iso w := fun hh => hg (Or.inr hh)
          have hc0 := M.credit_from_witness l hl S y h.2.1 hsw hIso hu
          have hc1 : M.creditAt l (x::S) w = 0 :=
            M.credit_inactive_ext l _ _ ((M.ext_cons x S w).mpr (Or.inl hr))
          have hc : M.credit l enum (x::S) + 1 ≤ M.credit l enum S := by
            unfold credit
            exact sum_one_delta enum w 1 0 hen (hAll w) (fun a _ => hnoninc a) (by
              rw [hc1]
              exact hc0)
          refine ⟨D,hD,hsub',?_⟩
          simp only [List.length_cons]
          omega
      · -- first free module: receive its entire local budget
        have hnb : ¬ M.BExt D b := fun he' => he (M.baseExt_from_sel S D hsub b he')
        have hDnew : M.BaseSeq (b::D) := by
          refine ⟨hnotD,hD,b,Or.inl rfl,?_⟩
          intro a ha hc
          rcases hc with hR | ⟨eq,_⟩
          · exact hnb ⟨a,ha,hR⟩
          · exact hnotD (eq ▸ ha)
        have hp := M.credit_new_free l hl x S hs he
        have hc : M.credit l enum (x::S) + 1 ≤ M.credit l enum S + l b := by
          unfold credit
          exact sum_one_delta enum b 1 (l b) hen (hAll b)
            (fun a ha => M.credit_other l S x a (Ne.symm ha)) hp
        have hw : M.weight l (b::D) = M.weight l D + l b := by simp [weight,hnb]
        refine ⟨b::D,hDnew,hsubCons,?_⟩
        simp only [List.length_cons,hw]
        omega

/-- All full-product sequence lengths are bounded by some admissible base
list's stated weight. -/
theorem substitution_upper (hl : M.LocalMax l) (enum : List B) (hen : enum.Nodup)
    (hAll : ∀ b, b ∈ enum) (S : List X) (h : LSeq M.SubAdj S) :
    ∃ D, M.BaseSeq D ∧ S.length ≤ M.weight l D := by
  obtain ⟨D,hD,_,hB⟩ := M.upper_invariant l hl enum hen hAll S h
  exact ⟨D,hD,by omega⟩

/-- A legal internal block in a fresh, externally uncovered module can be
appended to a full-product list without invalidating any witness. -/
theorem append_local (T S : List X) (b : B)
    (ht : LSeq M.E T) (hown : ∀ x ∈ T, M.owner x = b)
    (hs : LSeq M.SubAdj S) (hNS : ¬ M.Sel S b) (he : ¬ M.Ext S b) :
    LSeq M.SubAdj (T ++ S) := by
  induction T with
  | nil => exact hs
  | cons x T ih =>
    have hx : M.owner x = b := hown x List.mem_cons_self
    have hT : ∀ a ∈ T, M.owner a = b := fun a ha => hown a (List.mem_cons_of_mem _ ha)
    obtain ⟨y,hy,hu⟩ := ht.2.2
    have hyb : M.owner y = b := by
      rcases hy with eq | hed
      · simpa [← eq] using hx
      · rw [← M.localEdge hed, hx]
    change LSeq M.SubAdj (x :: (T ++ S))
    refine ⟨?_,ih ht.2.1 hT,y,?_,?_⟩
    · intro hm
      rcases List.mem_append.mp hm with hm | hm
      · exact ht.1 hm
      · exact hNS ⟨x,hm,hx⟩
    · rcases hy with eq | hed
      · exact Or.inl eq
      · exact Or.inr (Or.inr hed)
    · intro z hz hzy
      rcases List.mem_append.mp hz with hz | hz
      · rcases hzy with hr | hed
        · exact M.rIrrefl b (by simpa [hT z hz,hyb] using hr)
        · exact hu z hz hed
      · rcases hzy with hr | hed
        · exact he ⟨z,hz,by simpa [hyb] using hr⟩
        · exact hNS ⟨z,hz,by rw [M.localEdge hed,hyb]⟩

theorem sel_append (T S : List X) (b : B) :
    M.Sel (T ++ S) b ↔ M.Sel T b ∨ M.Sel S b := by
  constructor
  · rintro ⟨x,hx,hb⟩
    rcases List.mem_append.mp hx with hx | hx
    · exact Or.inl ⟨x,hx,hb⟩
    · exact Or.inr ⟨x,hx,hb⟩
  · rintro (⟨x,hx,hb⟩ | ⟨x,hx,hb⟩)
    · exact ⟨x,List.mem_append.mpr (Or.inl hx),hb⟩
    · exact ⟨x,List.mem_append.mpr (Or.inr hx),hb⟩

/-- Every admissible weighted base list expands to a full legal list of
exactly the stated weight.  Selection sets agree, not merely lengths. -/
theorem lower_invariant (hl : M.LocalMax l) (D : List B) (hD : M.BaseSeq D) :
    ∃ S : List X, LSeq M.SubAdj S ∧ (∀ b, M.Sel S b ↔ b ∈ D) ∧
      S.length = M.weight l D := by
  classical
  induction D with
  | nil => exact ⟨[],trivial,by simp [Sel],rfl⟩
  | cons b D ih =>
    obtain ⟨S,hS,hsel,hLen⟩ := ih hD.2.1
    have hNS : ¬ M.Sel S b := fun hs => hD.1 ((hsel b).mp hs)
    have hxEquiv (a : B) : M.Ext S a ↔ M.BExt D a := by
      constructor
      · rintro ⟨z,hz,hr⟩
        exact ⟨M.owner z,(hsel _).mp ⟨z,hz,rfl⟩,hr⟩
      · exact M.baseExt_from_sel S D (fun a ha => (hsel a).mpr ha) a
    by_cases hExt : M.BExt D b
    · -- nonfree: one new vertex, using the base witness outside its module
      obtain ⟨w,hw,hu⟩ := hD.2.2
      have hnExt : ¬ M.BExt D w := by
        rintro ⟨a,ha,hr⟩; exact hu a ha (Or.inl hr)
      have hr : M.R b w := by
        rcases hw with eq | hr
        · exact False.elim (hnExt (eq ▸ hExt))
        · exact hr
      have hy : ∃ y, M.owner y = w ∧ ∀ z ∈ S, ¬ M.E z y := by
        by_cases hm : w ∈ D
        · have hi : M.Iso w := by
            apply Classical.byContradiction
            intro hno; exact hu w hm (Or.inr ⟨rfl,hno⟩)
          obtain ⟨y,hy,hiso⟩ := hi
          exact ⟨y,hy,fun z _ => hiso z⟩
        · obtain ⟨y,hy⟩ := M.nonempty w
          refine ⟨y,hy,?_⟩
          intro z hz hed
          exact hm ((hsel w).mp ⟨z,hz,by rw [M.localEdge hed,hy]⟩)
      obtain ⟨y,hy,hyu⟩ := hy
      obtain ⟨x,hx⟩ := M.nonempty b
      refine ⟨x::S,?_,?_,?_⟩
      · refine ⟨fun hm => hNS ⟨x,hm,hx⟩,hS,y,Or.inr (Or.inl (by rw [hx,hy]; exact hr)),?_⟩
        intro z hz hzy
        rcases hzy with hR | hE
        · exact hnExt ((hxEquiv w).mp ⟨z,hz,by simpa [hy] using hR⟩)
        · exact hyu z hz hE
      · intro a; rw [M.sel_cons,hx,hsel a,List.mem_cons]; simp [eq_comm]
      · simp [weight,hExt,hLen]
    · -- free: expand a maximum legal list of the corresponding module
      have he : ¬ M.Ext S b := fun he => hExt ((hxEquiv b).mp he)
      obtain ⟨T,hT,hown,hTL⟩ := (hl b).1
      have hp := M.localMax_pos l hl b
      have hnonempty : ∃ x ∈ T, M.owner x = b := by
        cases e : T with
        | nil => simp [e] at hTL; omega
        | cons x ts => exact ⟨x,List.mem_cons_self,hown x (by rw [e]; exact List.mem_cons_self)⟩
      refine ⟨T ++ S,M.append_local T S b hT hown hS hNS he,?_,?_⟩
      · intro a
        rw [M.sel_append,hsel a,List.mem_cons]
        have ht : M.Sel T a ↔ a = b := by
          constructor
          · rintro ⟨x,hx,hxa⟩; exact hxa.symm.trans (hown x hx)
          · intro eq; subst a; exact hnonempty
        rw [ht]
      · simp [weight,hExt,hTL,hLen,Nat.add_comm]

theorem substitution_lower (hl : M.LocalMax l) (D : List B) (hD : M.BaseSeq D) :
    ∃ S : List X, LSeq M.SubAdj S ∧ S.length = M.weight l D := by
  obtain ⟨S,hS,_,he⟩ := M.lower_invariant l hl D hD
  exact ⟨S,hS,he⟩

/-- Bounded nonempty sets of natural numbers have a largest element. -/
theorem exists_max_nat (P : Nat → Prop) (h0 : P 0) (N : Nat)
    (hb : ∀ n, P n → n ≤ N) : ∃ m, P m ∧ ∀ n, P n → n ≤ m := by
  classical
  induction N with
  | zero => exact ⟨0,h0,hb⟩
  | succ N ih =>
    by_cases h : P (N+1)
    · exact ⟨N+1,h,hb⟩
    · apply ih
      intro n hn
      have hh := hb n hn
      have hne : n ≠ N+1 := fun e => h (e ▸ hn)
      omega

theorem list_finite_bound (enumX : List X) (hAllX : ∀ x, x ∈ enumX)
    (S : List X) (hn : S.Nodup) : S.length ≤ enumX.length :=
  hn.length_le_of_subset (fun x _ => hAllX x)

/-- The local optimum function exists; it need not be supplied as an oracle. -/
theorem local_max_exists (enumX : List X) (hAllX : ∀ x, x ∈ enumX) :
    ∃ l : B → Nat, M.LocalMax l := by
  classical
  have h (b : B) : ∃ n : Nat,
      (∃ S : List X, LSeq M.E S ∧ (∀ x ∈ S, M.owner x = b) ∧ S.length = n) ∧
      (∀ S : List X, LSeq M.E S → (∀ x ∈ S, M.owner x = b) → S.length ≤ n) := by
    let P : Nat → Prop := fun n => ∃ S : List X, LSeq M.E S ∧ (∀ x ∈ S, M.owner x = b) ∧ S.length = n
    have h0 : P 0 := ⟨[],trivial,by simp,rfl⟩
    obtain ⟨n,hn,hMax⟩ := exists_max_nat P h0 enumX.length (by
      intro n hn
      obtain ⟨S,hS,_,he⟩ := hn
      rw [← he]; exact list_finite_bound enumX hAllX S (valid_nodup hS))
    exact ⟨n,hn,fun S hS ho => hMax S.length ⟨S,hS,ho,rfl⟩⟩
  exact ⟨fun b => Classical.choose (h b),fun b => Classical.choose_spec (h b)⟩

/-- Literal maximum length in chronological order, including distinctness. -/
def LiteralMax (R : X → X → Prop) (n : Nat) : Prop :=
  (∃ S : List X, Literal (Closed R) R S ∧ S.length = n) ∧
  ∀ S : List X, Literal (Closed R) R S → S.length ≤ n

/-- Literal maximum of the weighted hybrid base lists. -/
def BaseMax (n : Nat) : Prop :=
  (∃ D : List B, Literal (Closed M.R) M.BCover D ∧ M.weight l D.reverse = n) ∧
  ∀ D : List B, Literal (Closed M.R) M.BCover D → M.weight l D.reverse ≤ n

/-- Exact, finite, all-parameter theorem for any genuine local optimum function.
Both sides are attained maxima, and the theorem uses the literal source-list
condition rather than only a relaxed or computational surrogate. -/
theorem exact_for_given_local_max (hl : M.LocalMax l)
    (enum : List B) (hen : enum.Nodup) (hAll : ∀ b, b ∈ enum)
    (enumX : List X) (hAllX : ∀ x, x ∈ enumX) :
    ∃ n : Nat, LiteralMax M.SubAdj n ∧ M.BaseMax l n := by
  classical
  let P : Nat → Prop := fun n => ∃ S : List X, LSeq M.SubAdj S ∧ S.length = n
  have h0 : P 0 := ⟨[],trivial,rfl⟩
  obtain ⟨n,⟨S,hS,hLen⟩,hMax⟩ := exists_max_nat P h0 enumX.length (by
    intro n hn
    obtain ⟨S,hS,he⟩ := hn
    rw [← he]; exact list_finite_bound enumX hAllX S (valid_nodup hS))
  obtain ⟨D,hD,hBound⟩ := M.substitution_upper l hl enum hen hAll S hS
  obtain ⟨T,hT,hTL⟩ := M.substitution_lower l hl D hD
  have hBound' : M.weight l D ≤ n := by
    rw [← hTL]; exact hMax _ ⟨T,hT,rfl⟩
  have hEqual : M.weight l D = n := by omega
  refine ⟨n,⟨⟨S.reverse,?_,by simpa using hLen⟩,?_⟩,⟨⟨D.reverse,?_,by simpa using hEqual⟩,?_⟩⟩
  · apply (valid_iff_reverse_literal _ _ _).mp
    simpa using hS
  · intro U hU
    have hValid := (valid_iff_reverse_literal _ _ _).mpr hU
    have hh := hMax U.reverse.length ⟨U.reverse,hValid,rfl⟩
    simpa using hh
  · apply (valid_iff_reverse_literal _ _ _).mp
    simpa using hD
  · intro U hU
    have hValid := (valid_iff_reverse_literal _ _ _).mpr hU
    obtain ⟨V,hV,hVL⟩ := M.substitution_lower l hl U.reverse hValid
    rw [← hVL]; exact hMax V.length ⟨V,hV,rfl⟩

/-- No unproved maxima-existence assumption: enumerations are the usual
finiteness hypotheses, and every module is nonempty by Model. -/
theorem exact_finite (enum : List B) (hen : enum.Nodup) (hAll : ∀ b, b ∈ enum)
    (enumX : List X) (hAllX : ∀ x, x ∈ enumX) :
    ∃ l : B → Nat, ∃ n : Nat, M.LocalMax l ∧ LiteralMax M.SubAdj n ∧ M.BaseMax l n := by
  obtain ⟨l,hl⟩ := M.local_max_exists enumX hAllX
  obtain ⟨n,hf,hb⟩ := M.exact_for_given_local_max l hl enum hen hAll enumX hAllX
  exact ⟨l,n,hl,hf,hb⟩

/-- The local optima are exactly those defined using the literal source order,
with every listed vertex belonging to the indicated module. -/
def LocalLiteralMax : Prop := ∀ b,
  (∃ S : List X, Literal (Closed M.E) M.E S ∧
      (∀ x ∈ S, M.owner x = b) ∧ S.length = l b) ∧
  ∀ S : List X, Literal (Closed M.E) M.E S →
      (∀ x ∈ S, M.owner x = b) → S.length ≤ l b

theorem local_literal_iff : M.LocalMax l ↔ M.LocalLiteralMax l := by
  constructor
  · intro h b
    obtain ⟨S,hS,ho,hLen⟩ := (h b).1
    refine ⟨⟨S.reverse,?_,?_,by simpa using hLen⟩,?_⟩
    · apply (valid_iff_reverse_literal _ _ _).mp
      simpa using hS
    · intro x hx; exact ho x (List.mem_reverse.mp hx)
    · intro T hT ht
      have hb := (h b).2 T.reverse ((valid_iff_reverse_literal _ _ _).mpr hT)
        (fun x hx => ht x (List.mem_reverse.mp hx))
      simpa using hb
  · intro h b
    obtain ⟨S,hS,ho,hLen⟩ := (h b).1
    refine ⟨⟨S.reverse,(valid_iff_reverse_literal _ _ _).mpr hS,?_,by simpa using hLen⟩,?_⟩
    · intro x hx; exact ho x (List.mem_reverse.mp hx)
    · intro T hT ht
      have hLiteral : Literal (Closed M.E) M.E T.reverse := by
        apply (valid_iff_reverse_literal _ _ _).mp
        simpa using hT
      have hb := (h b).2 T.reverse hLiteral (fun x hx => ht x (List.mem_reverse.mp hx))
      simpa using hb

/-- The all-parameter statement in chronological, literal source semantics. -/
theorem literal_exact_finite (enum : List B) (hen : enum.Nodup) (hAll : ∀ b, b ∈ enum)
    (enumX : List X) (hAllX : ∀ x, x ∈ enumX) :
    ∃ l : B → Nat, ∃ n : Nat, M.LocalLiteralMax l ∧ LiteralMax M.SubAdj n ∧ M.BaseMax l n := by
  obtain ⟨l,n,hl,hf,hb⟩ := M.exact_finite enum hen hAll enumX hAllX
  exact ⟨l,n,(M.local_literal_iff l).mp hl,hf,hb⟩

end Model

#print axioms valid_iff_reverse_literal
#print axioms Model.substitution_upper
#print axioms Model.substitution_lower
#print axioms Model.literal_exact_finite
end LSubstitution
