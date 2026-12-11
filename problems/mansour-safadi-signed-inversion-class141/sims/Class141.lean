import Std

namespace Class141

inductive Letter where
  | U (v : Nat)
  | B (v : Nat)
  deriving DecidableEq, Repr
open Letter

def value : Letter → Nat
  | U v | B v => v

def Below (w : List Letter) (j : Nat) : Prop :=
  ∀ b, B b ∈ w → b < j

def Unused (w : List Letter) (u : Nat) : Prop := U u ∉ w

def BarCount : List Letter → Nat
  | [] => 0
  | U _ :: w => BarCount w
  | B _ :: w => BarCount w + 1

/-- Words are stored backwards. Good is precisely class A: each digit is
    bounded by its original position, every bar is smaller than every later
    digit, and unbarred values are distinct. -/
def Good : List Letter → Prop
  | [] => True
  | U v :: w => Good w ∧ v ≤ w.length ∧ Below w v ∧ Unused w v
  | B v :: w => Good w ∧ v ≤ w.length ∧ Below w v

/-- Move a marked unused U-value into the first eligible barred position
    (in forward order), carrying the barred values through the later bars. -/
def slide (u : Nat) : List Letter → Option (List Letter × Nat)
  | [] => none
  | U v :: w => (slide u w).map (fun (z,j) => (U v :: z,j))
  | B v :: w =>
    match slide u w with
    | some (z,j) => some (B j :: z,v)
    | none => if u ≤ v then some (U u :: w,v) else none

/-- Right-to-left inverse, with active barred mark j. -/
def unslide (j : Nat) : List Letter → Option (List Letter × Nat)
  | [] => none
  | U v :: z => if v ≤ j then some (B j :: z,v)
                  else (unslide j z).map (fun (w,u) => (U v :: w,u))
  | B v :: z => (unslide v z).map (fun (w,u) => (B j :: w,u))

theorem below_u (w : List Letter) (v j : Nat) :
    Below (U v :: w) j ↔ Below w j := by
  simp [Below]

theorem below_b (w : List Letter) (v j : Nat) :
    Below (B v :: w) j ↔ v < j ∧ Below w j := by
  simp [Below, forall_and, or_imp]

theorem unused_u (w : List Letter) (v u : Nat) :
    Unused (U v :: w) u ↔ u ≠ v ∧ Unused w u := by
  simp [Unused]

theorem unused_b (w : List Letter) (v u : Nat) :
    Unused (B v :: w) u ↔ Unused w u := by
  simp [Unused]

theorem below_mono {w : List Letter} {a b : Nat} (h : Below w a) (hab : a ≤ b) : Below w b := by
  intro v hv
  exact Nat.lt_of_lt_of_le (h v hv) hab

theorem good_value_bound {w : List Letter} (g : Good w) {a : Letter} (h : a ∈ w) : value a < w.length := by
  induction w with
  | nil => simp at h
  | cons x w ih =>
    cases x <;> simp only [Good] at g
    all_goals
      rw [List.mem_cons] at h
      rcases h with rfl | h
      · simp [value]; omega
      · have := ih g.1 h
        simp; omega

structure SlideSpec (u : Nat) (w z : List Letter) (j : Nat) : Prop where
  good : Good z
  len : z.length = w.length
  count : BarCount z + 1 = BarCount w
  umem : ∀ a, U a ∈ z ↔ a = u ∨ U a ∈ w
  below : Below z j
  member : B j ∈ w
  markle : u ≤ j
  maxbar : ∀ a, B a ∈ w → a ≤ j
  inverse : unslide j z = some (w,u)

/-- Complete forward correctness, including the exact failure domain. -/
theorem slide_spec (w : List Letter) (u : Nat) (g : Good w) (h : Unused w u) :
    match slide u w with
    | none => Below w u
    | some (z,j) => SlideSpec u w z j := by
  induction w with
  | nil => simp [slide, Below]
  | cons a w ih =>
    cases a with
    | U v =>
      rcases g with ⟨gw,hv,gb,gu⟩
      have hu := (unused_u w v u).mp h
      have H := ih gw hu.2
      cases hs : slide u w with
      | none =>
        simp [hs] at H
        simp [slide, hs, below_u, H]
      | some p =>
        rcases p with ⟨z,j⟩
        rw [hs] at H
        have hjv : j < v := gb j H.member
        have hlen := H.len
        have hmark := H.markle
        simp only [slide,hs,Option.map_some]
        refine ⟨?_,?_,?_,?_,?_,?_,H.markle,?_,?_⟩
        · refine ⟨H.good, ?_, below_mono H.below (Nat.le_of_lt hjv), ?_⟩
          · omega
          · intro hm
            rcases (H.umem v).mp hm with eq | hm'
            · omega
            · exact gu hm'
        · simp [H.len]
        · simpa [BarCount] using H.count
        · intro a
          simp only [List.mem_cons, Letter.U.injEq, H.umem]
          simp only [or_left_comm]
        · exact (below_u z v j).mpr H.below
        · exact List.mem_cons_of_mem _ H.member
        · intro a ha
          exact H.maxbar a (by simpa using ha)
        · simp [unslide, Nat.not_le.mpr hjv, H.inverse]
    | B v =>
      rcases g with ⟨gw,hv,gb⟩
      have hu := (unused_b w v u).mp h
      have H := ih gw hu
      cases hs : slide u w with
      | none =>
        rw [hs] at H
        by_cases huv : u ≤ v
        · simp only [slide,hs,ite_eq_left huv]
          refine ⟨?_,?_,?_,?_,?_,?_,huv,?_,?_⟩
          · exact ⟨gw, Nat.le_trans huv hv, H, hu⟩
          · rfl
          · rfl
          · intro a; simp
          · exact (below_u w u v).mpr gb
          · simp
          · intro a ha
            simp only [List.mem_cons, Letter.B.injEq] at ha
            rcases ha with rfl | ha
            · exact Nat.le_refl _
            · exact Nat.le_of_lt (gb _ ha)
          · simp [unslide,huv]
        · simp only [slide,hs,ite_eq_right huv]
          exact (below_b w v u).mpr ⟨Nat.lt_of_not_ge huv, H⟩
      | some p =>
        rcases p with ⟨z,j⟩
        rw [hs] at H
        have hjv := gb j H.member
        have hlen := H.len
        have hmark := H.markle
        have hcount := H.count
        simp only [slide,hs]
        refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
        · exact ⟨H.good, by omega, H.below⟩
        · simp [H.len]
        · simp [BarCount]; omega
        · intro a; simpa using H.umem a
        · exact (below_b z j v).mpr ⟨hjv, below_mono H.below (Nat.le_of_lt hjv)⟩
        · simp
        · omega
        · intro a ha
          simp only [List.mem_cons,Letter.B.injEq] at ha
          rcases ha with rfl | ha
          · exact Nat.le_refl _
          · exact Nat.le_of_lt (gb _ ha)
        · simp [unslide,H.inverse]

theorem slide_none_iff (w : List Letter) (u : Nat) (g : Good w) (h : Unused w u) :
    slide u w = none ↔ Below w u := by
  have H := slide_spec w u g h
  cases hs : slide u w with
  | none =>
    rw [hs] at H
    simp [H]
  | some p =>
    rcases p with ⟨z,j⟩
    rw [hs] at H
    simp only [Option.some_ne_none, false_iff]
    intro hb
    exact Nat.not_lt_of_ge H.markle (hb j H.member)

structure InverseSpec (j : Nat) (z w : List Letter) (u : Nat) : Prop where
  good : Good w
  unused : Unused w u
  len : w.length = z.length
  member : B j ∈ w
  markle : u ≤ j
  maxbar : ∀ a, B a ∈ w → a ≤ j
  forward : slide u w = some (z,j)

/-- The inverse always succeeds on the full codomain, not just on examples
    known to lie in the image. -/
theorem unslide_spec (z : List Letter) (j : Nat) (g : Good z) (hb : Below z j)
    (hj : j < z.length) :
    ∃ w u, unslide j z = some (w,u) ∧ InverseSpec j z w u := by
  induction z generalizing j with
  | nil => simp at hj
  | cons a z ih =>
    cases a with
    | U v =>
      rcases g with ⟨gz,hv,gb,gu⟩
      have hb' := (below_u z v j).mp hb
      by_cases hvj : v ≤ j
      · refine ⟨B j :: z,v,?_,?_,?_,rfl,?_,hvj,?_,?_⟩
        · simp [unslide,hvj]
        · exact ⟨gz, by simpa using Nat.lt_succ_iff.mp hj, below_mono gb hvj⟩
        · exact (unused_b z j v).mpr gu
        · simp
        · intro a ha
          simp only [List.mem_cons,Letter.B.injEq] at ha
          rcases ha with rfl | ha
          · exact Nat.le_refl _
          · exact Nat.le_trans (Nat.le_of_lt (gb _ ha)) hvj
        · have hs := (slide_none_iff z v gz gu).mpr gb
          simp [slide,hs,hvj]
      · have hjv : j < v := Nat.lt_of_not_ge hvj
        obtain ⟨w,u,hs,H⟩ := ih j gz hb' (by omega)
        have hl := H.len
        have hu := H.markle
        have F := slide_spec w u H.good H.unused
        rw [H.forward] at F
        refine ⟨U v :: w,u,?_,?_,?_,?_,?_,hu,?_,?_⟩
        · simp [unslide,hvj,hs]
        · refine ⟨H.good, by omega, ?_, ?_⟩
          · intro a ha
            exact Nat.lt_of_le_of_lt (H.maxbar a ha) hjv
          · intro hm
            exact gu ((F.umem v).mpr (Or.inr hm))
        · exact (unused_u w v u).mpr ⟨by omega,H.unused⟩
        · simp [hl]
        · exact List.mem_cons_of_mem _ H.member
        · intro a ha
          exact H.maxbar a (by simpa using ha)
        · simp [slide,H.forward]
    | B v =>
      rcases g with ⟨gz,hv,gb⟩
      have hvj := ((below_b z v j).mp hb).1
      simp only [List.length_cons] at hj
      obtain ⟨w,u,hs,H⟩ := ih v gz gb (by omega)
      have hl := H.len
      have hu := H.markle
      refine ⟨B j :: w,u,?_,?_,?_,?_,?_,?_,?_,?_⟩
      · simp [unslide,hs]
      · refine ⟨H.good, by omega,?_⟩
        intro a ha
        exact Nat.lt_of_le_of_lt (H.maxbar a ha) hvj
      · exact (unused_b w j u).mpr H.unused
      · simp [hl]
      · simp
      · omega
      · intro a ha
        simp only [List.mem_cons,Letter.B.injEq] at ha
        rcases ha with rfl | ha
        · exact Nat.le_refl _
        · exact Nat.le_trans (H.maxbar a ha) (Nat.le_of_lt hvj)
      · simp [slide,H.forward]

/-- Both sides of the literal marked-word bijection. -/
def Domain (w : List Letter) (u : Nat) : Prop :=
  Good w ∧ Unused w u ∧ ∃ b, B b ∈ w ∧ u ≤ b

def Codomain (z : List Letter) (j : Nat) : Prop :=
  Good z ∧ Below z j ∧ j < z.length

theorem marked_forward (w : List Letter) (u : Nat) (h : Domain w u) :
    ∃ z j, slide u w = some (z,j) ∧ Codomain z j ∧
      z.length = w.length ∧ BarCount z + 1 = BarCount w ∧
      unslide j z = some (w,u) := by
  rcases h with ⟨g,hu,b,hb,hub⟩
  have H := slide_spec w u g hu
  cases hs : slide u w with
  | none =>
    rw [hs] at H
    exact False.elim (Nat.not_lt_of_ge hub (H b hb))
  | some p =>
    rcases p with ⟨z,j⟩
    rw [hs] at H
    have bound := good_value_bound g H.member
    change j < w.length at bound
    exact ⟨z,j,rfl,⟨H.good,H.below,H.len.symm ▸ bound⟩,H.len,H.count,H.inverse⟩

theorem marked_inverse (z : List Letter) (j : Nat) (h : Codomain z j) :
    ∃ w u, unslide j z = some (w,u) ∧ Domain w u ∧
      z.length = w.length ∧ BarCount z + 1 = BarCount w ∧
      slide u w = some (z,j) := by
  obtain ⟨w,u,hs,H⟩ := unslide_spec z j h.1 h.2.1 h.2.2
  have F := slide_spec w u H.good H.unused
  rw [H.forward] at F
  exact ⟨w,u,hs,⟨H.good,H.unused,j,H.member,H.markle⟩,F.len,F.count,H.forward⟩

#print axioms slide_spec
#print axioms unslide_spec
#print axioms marked_forward
#print axioms marked_inverse

/-- The literal inversion bound, independent of signs. -/
def Bound : List Letter → Prop
  | [] => True
  | a :: w => Bound w ∧ value a ≤ w.length

def BadA : Letter → Letter → Prop
  | later, B b => value later ≤ b
  | U v, U b => v = b
  | B _, U _ => False

def BadB : Letter → Letter → Prop
  | B v, B b => v ≠ b
  | U v, B b => v < b
  | B v, U b => b < v
  | U v, U b => v = b

/-- Arguments to BadA/BadB are in reverse (later, earlier) order.
    BadA expands exactly the four forbidden bar-starting comparisons
    and the unbarred equal-value pattern; BadB expands the five other
    forbidden comparisons, including both strict orders between bars. -/
theorem good_literal_A (w : List Letter) :
    Good w ↔ Bound w ∧ List.Pairwise (fun l e => ¬BadA l e) w := by
  induction w with
  | nil => simp [Good,Bound]
  | cons a w ih =>
    cases a with
    | U v =>
      rw [List.pairwise_cons]
      simp only [Good,Bound,value]
      constructor
      · rintro ⟨g,h,b,u⟩
        obtain ⟨bd,p⟩ := ih.mp g
        refine ⟨⟨bd,h⟩, ?_,p⟩
        intro e he
        cases e with
        | U x =>
          intro heq
          have hvx : v = x := heq
          subst x
          exact u he
        | B x =>
          exact Nat.not_le_of_lt (b x he)
      · rintro ⟨⟨bd,h⟩,p,q⟩
        refine ⟨ih.mpr ⟨bd,q⟩,h,?_,?_⟩
        · intro x hx
          exact Nat.lt_of_not_ge (p (B x) hx)
        · intro hx
          exact p (U v) hx rfl
    | B v =>
      rw [List.pairwise_cons]
      simp only [Good,Bound,value]
      constructor
      · rintro ⟨g,h,b⟩
        obtain ⟨bd,p⟩ := ih.mp g
        refine ⟨⟨bd,h⟩,?_,p⟩
        intro e he
        cases e with
        | U x => simp [BadA]
        | B x => exact Nat.not_le_of_lt (b x he)
      · rintro ⟨⟨bd,h⟩,p,q⟩
        refine ⟨ih.mpr ⟨bd,q⟩,h,?_⟩
        intro x hx
        exact Nat.lt_of_not_ge (p (B x) hx)

def GoodB : List Letter → Prop
  | [] => True
  | U v :: w => GoodB w ∧ v ≤ w.length ∧ Unused w v
  | B v :: w => GoodB w ∧ v = 0

theorem goodB_bar_zero {w : List Letter} (g : GoodB w) {v : Nat} (h : B v ∈ w) : v = 0 := by
  induction w with
  | nil => simp at h
  | cons a w ih =>
    cases a with
    | U x => exact ih g.1 (by simpa using h)
    | B x =>
      simp only [List.mem_cons,Letter.B.injEq] at h
      rcases h with rfl | h
      · exact g.2
      · exact ih g.1 h

theorem bound_zero_member (w : List Letter) (g : Bound w) (h : w ≠ []) :
    ∃ a, a ∈ w ∧ value a = 0 := by
  induction w with
  | nil => exact False.elim (h rfl)
  | cons a w ih =>
    cases w with
    | nil => exact ⟨a,by simp,by have := g.2; simp at this; exact this⟩
    | cons b w =>
      obtain ⟨x,hx,hz⟩ := ih g.1 (by simp)
      exact ⟨x,List.mem_cons_of_mem _ hx,hz⟩

theorem good_literal_B (w : List Letter) :
    GoodB w ↔ Bound w ∧ List.Pairwise (fun l e => ¬BadB l e) w := by
  induction w with
  | nil => simp [GoodB,Bound]
  | cons a w ih =>
    cases a with
    | U v =>
      rw [List.pairwise_cons]
      simp only [GoodB,Bound,value]
      constructor
      · rintro ⟨g,h,u⟩
        obtain ⟨bd,p⟩ := ih.mp g
        refine ⟨⟨bd,h⟩,?_,p⟩
        intro e he
        cases e with
        | U x =>
          intro heq
          have hvx : v = x := heq
          subst x
          exact u he
        | B x =>
          have hx := goodB_bar_zero g he
          simp [BadB,hx]
      · rintro ⟨⟨bd,h⟩,p,q⟩
        exact ⟨ih.mpr ⟨bd,q⟩,h,fun hu => p (U v) hu rfl⟩
    | B v =>
      rw [List.pairwise_cons]
      simp only [GoodB,Bound,value]
      constructor
      · rintro ⟨g,rfl⟩
        obtain ⟨bd,p⟩ := ih.mp g
        refine ⟨⟨bd,by omega⟩,?_,p⟩
        intro e he
        cases e with
        | U x => simp [BadB]
        | B x =>
          have hx := goodB_bar_zero g he
          simp [BadB,hx]
      · rintro ⟨⟨bd,h⟩,p,q⟩
        refine ⟨ih.mpr ⟨bd,q⟩,?_⟩
        by_cases hw : w = []
        · simpa [hw] using h
        · obtain ⟨e,he,hz⟩ := bound_zero_member w bd hw
          cases e with
          | U x =>
            simp [value] at hz
            have := p (U x) he
            simp [BadB,hz] at this
            exact this
          | B x =>
            simp [value] at hz
            have := p (B x) he
            simpa [BadB,hz] using this

def UVals : List Letter → List Nat
  | [] => []
  | U v :: w => v :: UVals w
  | B _ :: w => UVals w

theorem uvals_mem (w : List Letter) (v : Nat) : v ∈ UVals w ↔ U v ∈ w := by
  induction w with
  | nil => simp [UVals]
  | cons a w ih => cases a <;> simp [UVals,ih]

theorem bar_plus_unbar (w : List Letter) : (UVals w).length + BarCount w = w.length := by
  induction w with
  | nil => rfl
  | cons a w ih => cases a <;> simp [UVals,BarCount] <;> omega

theorem good_base {w : List Letter} (g : Good w) : Bound w ∧ (UVals w).Nodup := by
  induction w with
  | nil => simp [Bound,UVals]
  | cons a w ih =>
    cases a with
    | U v =>
      rcases g with ⟨g,h,b,u⟩
      obtain ⟨bd,nd⟩ := ih g
      refine ⟨⟨bd,h⟩,?_⟩
      exact List.nodup_cons.mpr ⟨fun hm => u ((uvals_mem w v).mp hm),nd⟩
    | B v => exact ⟨⟨(ih g.1).1,g.2.1⟩,(ih g.1).2⟩

theorem goodB_base {w : List Letter} (g : GoodB w) : Bound w ∧ (UVals w).Nodup := by
  induction w with
  | nil => simp [Bound,UVals]
  | cons a w ih =>
    cases a with
    | U v =>
      rcases g with ⟨g,h,u⟩
      obtain ⟨bd,nd⟩ := ih g
      exact ⟨⟨bd,h⟩,List.nodup_cons.mpr ⟨fun hm => u ((uvals_mem w v).mp hm),nd⟩⟩
    | B v =>
      rcases g with ⟨g,rfl⟩
      exact ⟨⟨(ih g).1,Nat.zero_le _⟩,(ih g).2⟩

theorem bound_value_lt {w : List Letter} (g : Bound w) {a : Letter} (h : a ∈ w) : value a < w.length := by
  induction w with
  | nil => simp at h
  | cons x w ih =>
    rw [List.mem_cons] at h
    rcases h with rfl | h
    · have := g.2; simp; omega
    · have := ih g.1 h; simp; omega

def Avail (w : List Letter) : List Nat :=
  (List.range (w.length+1)).filter (fun v => !(UVals w).contains v)

theorem avail_mem (w : List Letter) (v : Nat) : v ∈ Avail w ↔ v ≤ w.length ∧ Unused w v := by
  simp [Avail, List.mem_filter, List.mem_range, Unused, uvals_mem, Nat.lt_succ_iff]

theorem avail_nodup (w : List Letter) : (Avail w).Nodup :=
  List.Nodup.sublist List.filter_sublist List.nodup_range

theorem filter_complement_len {α : Type} (p : α → Bool) (l : List α) :
    (l.filter p).length + (l.filter (fun a => !p a)).length = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases hp : p a <;> simp [hp] <;> omega

theorem avail_length (w : List Letter) (g : Bound w) (nd : (UVals w).Nodup) :
    (Avail w).length = BarCount w + 1 := by
  let r := List.range (w.length+1)
  let p := fun v => (UVals w).contains v
  have hn : (r.filter p).Nodup := List.Nodup.sublist List.filter_sublist List.nodup_range
  have perm : (r.filter p).Perm (UVals w) := by
    apply (List.perm_ext_iff_of_nodup hn nd).mpr
    intro v
    simp only [List.mem_filter,r,p,List.mem_range,List.contains_iff_mem]
    constructor
    · exact And.right
    · intro h
      have b := bound_value_lt g ((uvals_mem w v).mp h)
      change v < w.length at b
      exact ⟨by omega,h⟩
  have he := perm.length_eq
  have hf := filter_complement_len p r
  change (r.filter p).length + (Avail w).length = r.length at hf
  have hr : r.length = w.length+1 := List.length_range
  have hc := bar_plus_unbar w
  omega

theorem get_idx_of_mem (l : List Nat) (v : Nat) (h : v ∈ l) : l[l.idxOf v]? = some v := by
  have b := List.idxOf_lt_length_iff.mpr h
  rw [List.getElem?_eq_getElem b, List.getElem_idxOf b]

theorem get_mem_of_some (l : List Nat) (r v : Nat) (h : l[r]? = some v) : v ∈ l := by
  obtain ⟨b,hb⟩ := List.getElem?_eq_some_iff.mp h
  rw [← hb]
  exact List.getElem_mem b

theorem idx_of_get (l : List Nat) (r v : Nat) (nd : l.Nodup) (h : l[r]? = some v) : l.idxOf v = r := by
  have hm := get_mem_of_some l r v h
  have hb := List.idxOf_lt_length_iff.mpr hm
  apply (List.Nodup.getElem?_inj hb nd).mp
  exact (get_idx_of_mem l v hm).trans h.symm

theorem get_exists (l : List Nat) (r : Nat) (h : r < l.length) : ∃ v, l[r]? = some v := by
  exact ⟨l[r],List.getElem?_eq_getElem h⟩

def belowBool (w : List Letter) (j : Nat) : Bool :=
  w.all (fun a => match a with | U _ => true | B v => decide (v < j))

theorem belowBool_iff (w : List Letter) (j : Nat) : belowBool w j = true ↔ Below w j := by
  rw [belowBool,List.all_eq_true]
  constructor
  · intro h v hv
    simpa using h (B v) hv
  · intro h a ha
    cases a with
    | U v => rfl
    | B v => simpa using h v ha

#print axioms good_literal_A
#print axioms good_literal_B
#print axioms avail_length

/-- A fresh bar has code none; an existing-block choice has a zero-based
    rank in the increasing list of unused unbarred values. -/
def ChoiceOK (w : List Letter) : Option Nat → Prop
  | none => True
  | some r => r < BarCount w + 1

def increment : Option Nat → Nat
  | none => 1
  | some _ => 0

def stepA (w : List Letter) : Option Nat → Option (List Letter)
  | none => some (B w.length :: w)
  | some r =>
    match (Avail w)[r]? with
    | none => none
    | some u => if belowBool w u then some (U u :: w)
                else (slide u w).map (fun (z,j) => B j :: z)

def unstepA : List Letter → Option (List Letter × Option Nat)
  | [] => none
  | U u :: w => some (w,some ((Avail w).idxOf u))
  | B j :: z => if j = z.length then some (z,none)
                else (unslide j z).map (fun (w,u) => (w,some ((Avail w).idxOf u)))

def stepB (w : List Letter) : Option Nat → Option (List Letter)
  | none => some (B 0 :: w)
  | some r => (Avail w)[r]?.map (fun u => U u :: w)

def unstepB : List Letter → Option (List Letter × Option Nat)
  | [] => none
  | U u :: w => some (w,some ((Avail w).idxOf u))
  | B _ :: w => some (w,none)

structure StepSpec (G : List Letter → Prop) (back : List Letter → Option (List Letter × Option Nat))
    (w : List Letter) (c : Option Nat) (v : List Letter) : Prop where
  good : G v
  len : v.length = w.length+1
  count : BarCount v = BarCount w + increment c
  inverse : back v = some (w,c)

structure UnstepSpec (G : List Letter → Prop) (fwd : List Letter → Option Nat → Option (List Letter))
    (v w : List Letter) (c : Option Nat) : Prop where
  good : G w
  choice : ChoiceOK w c
  len : v.length = w.length+1
  count : BarCount v = BarCount w + increment c
  forward : fwd w c = some v

theorem choice_iff_len (w : List Letter) (r : Nat) (g : Bound w) (nd : (UVals w).Nodup) :
    ChoiceOK w (some r) ↔ r < (Avail w).length := by
  rw [avail_length w g nd]
  rfl

theorem stepA_correct (w : List Letter) (c : Option Nat) (g : Good w) (hc : ChoiceOK w c) :
    ∃ v, stepA w c = some v ∧ StepSpec Good unstepA w c v := by
  cases c with
  | none =>
    refine ⟨B w.length :: w,rfl,?_,rfl,rfl,?_⟩
    · refine ⟨g,Nat.le_refl _,?_⟩
      intro b hb
      exact good_value_bound g hb
    · simp [unstepA]
  | some r =>
    obtain ⟨bd,nd⟩ := good_base g
    have hr := (choice_iff_len w r bd nd).mp hc
    obtain ⟨u,hu⟩ := get_exists (Avail w) r hr
    obtain ⟨hu',unused⟩ := (avail_mem w u).mp (get_mem_of_some _ _ _ hu)
    have hi := idx_of_get (Avail w) r u (avail_nodup w) hu
    cases hb : belowBool w u with
    | true =>
      have below := (belowBool_iff w u).mp hb
      refine ⟨U u :: w,by simp [stepA,hu,hb],⟨g,hu',below,unused⟩,rfl,?_,?_⟩
      · simp [BarCount,increment]
      · simp [unstepA,hi]
    | false =>
      have F := slide_spec w u g unused
      cases hs : slide u w with
      | none =>
        rw [hs] at F
        have := (belowBool_iff w u).mpr F
        simp [hb] at this
      | some p =>
        rcases p with ⟨z,j⟩
        rw [hs] at F
        have hj := good_value_bound g F.member
        change j < w.length at hj
        have hlen := F.len
        have hcount := F.count
        refine ⟨B j :: z,by simp [stepA,hu,hb,hs],?_,?_,?_,?_⟩
        · exact ⟨F.good,by omega,F.below⟩
        · simp [hlen]
        · simp [BarCount,increment]; omega
        · have hne : j ≠ z.length := by omega
          simp [unstepA,hne,F.inverse,hi]

theorem unstepA_correct (v : List Letter) (g : Good v) (hn : v ≠ []) :
    ∃ w c, unstepA v = some (w,c) ∧ UnstepSpec Good stepA v w c := by
  cases v with
  | nil => exact False.elim (hn rfl)
  | cons a z =>
    cases a with
    | U u =>
      rcases g with ⟨gz,hu,hb,unused⟩
      have hm := (avail_mem z u).mpr ⟨hu,unused⟩
      obtain ⟨bd,nd⟩ := good_base gz
      let r := (Avail z).idxOf u
      have hr : r < (Avail z).length := List.idxOf_lt_length_iff.mpr hm
      have hc := (choice_iff_len z r bd nd).mpr hr
      have hg := get_idx_of_mem (Avail z) u hm
      have hb' := (belowBool_iff z u).mpr hb
      refine ⟨z,some r,rfl,gz,hc,rfl,?_,?_⟩
      · simp [BarCount,increment]
      · simp [stepA,r,hg,hb']
    | B j =>
      rcases g with ⟨gz,hj,hb⟩
      by_cases he : j = z.length
      · subst j
        exact ⟨z,none,by simp [unstepA],gz,True.intro,rfl,rfl,rfl⟩
      · have hj' : j < z.length := by omega
        obtain ⟨w,u,hs,dom,hlen,hcnt,hf⟩ := marked_inverse z j ⟨gz,hb,hj'⟩
        rcases dom with ⟨gw,unused,b,hmem,hub⟩
        have hbound := good_value_bound gw hmem
        change b < w.length at hbound
        have hm := (avail_mem w u).mpr ⟨by omega,unused⟩
        obtain ⟨bd,nd⟩ := good_base gw
        let r := (Avail w).idxOf u
        have hr : r < (Avail w).length := List.idxOf_lt_length_iff.mpr hm
        have hc := (choice_iff_len w r bd nd).mpr hr
        have hg := get_idx_of_mem (Avail w) u hm
        have hb' : belowBool w u = false := by
          cases hx : belowBool w u with
          | false => rfl
          | true =>
            have := (belowBool_iff w u).mp hx b hmem
            omega
        refine ⟨w,some r,?_,gw,hc,?_,?_,?_⟩
        · simp [unstepA,he,hs,r]
        · simp [hlen]
        · simp [BarCount,increment]; omega
        · simp [stepA,r,hg,hb',hf]

theorem stepB_correct (w : List Letter) (c : Option Nat) (g : GoodB w) (hc : ChoiceOK w c) :
    ∃ v, stepB w c = some v ∧ StepSpec GoodB unstepB w c v := by
  cases c with
  | none => exact ⟨B 0 :: w,rfl,⟨g,rfl⟩,rfl,rfl,rfl⟩
  | some r =>
    obtain ⟨bd,nd⟩ := goodB_base g
    have hr := (choice_iff_len w r bd nd).mp hc
    obtain ⟨u,hu⟩ := get_exists (Avail w) r hr
    obtain ⟨hu',unused⟩ := (avail_mem w u).mp (get_mem_of_some _ _ _ hu)
    have hi := idx_of_get (Avail w) r u (avail_nodup w) hu
    refine ⟨U u :: w,by simp [stepB,hu],⟨g,hu',unused⟩,rfl,?_,?_⟩
    · simp [BarCount,increment]
    · simp [unstepB,hi]

theorem unstepB_correct (v : List Letter) (g : GoodB v) (hn : v ≠ []) :
    ∃ w c, unstepB v = some (w,c) ∧ UnstepSpec GoodB stepB v w c := by
  cases v with
  | nil => exact False.elim (hn rfl)
  | cons a w =>
    cases a with
    | B j =>
      rcases g with ⟨g,rfl⟩
      exact ⟨w,none,rfl,g,True.intro,rfl,rfl,rfl⟩
    | U u =>
      rcases g with ⟨g,hu,unused⟩
      have hm := (avail_mem w u).mpr ⟨hu,unused⟩
      obtain ⟨bd,nd⟩ := goodB_base g
      let r := (Avail w).idxOf u
      have hr : r < (Avail w).length := List.idxOf_lt_length_iff.mpr hm
      have hc := (choice_iff_len w r bd nd).mpr hr
      have hg := get_idx_of_mem (Avail w) u hm
      exact ⟨w,some r,rfl,g,hc,rfl,by simp [BarCount,increment],by simp [stepB,r,hg]⟩

#print axioms stepA_correct
#print axioms unstepA_correct
#print axioms stepB_correct
#print axioms unstepB_correct

/-- Transfer a growth history from one word class to the other, using
    the two mutually inverse step encodings. Fuel is exactly word length. -/
def transfer (back : List Letter → Option (List Letter × Option Nat))
    (fwd : List Letter → Option Nat → Option (List Letter)) :
    Nat → List Letter → Option (List Letter)
  | 0, w => if w.isEmpty then some [] else none
  | n+1, w => do
    let (w',c) ← back w
    let z' ← transfer back fwd n w'
    fwd z' c

theorem transfer_correct
    (G H : List Letter → Prop) (_g0 : G []) (h0 : H [])
    (sg sh : List Letter → Option Nat → Option (List Letter))
    (ug uh : List Letter → Option (List Letter × Option Nat))
    (_gstep : ∀ w c, G w → ChoiceOK w c → ∃ v, sg w c = some v ∧ StepSpec G ug w c v)
    (gunstep : ∀ v, G v → v ≠ [] → ∃ w c, ug v = some (w,c) ∧ UnstepSpec G sg v w c)
    (hstep : ∀ w c, H w → ChoiceOK w c → ∃ v, sh w c = some v ∧ StepSpec H uh w c v)
    (n : Nat) (w : List Letter) (gw : G w) (hw : w.length = n) :
    ∃ z, transfer ug sh n w = some z ∧ H z ∧ z.length = w.length ∧
      BarCount z = BarCount w ∧ transfer uh sg n z = some w := by
  induction n generalizing w with
  | zero =>
    have he : w = [] := List.length_eq_zero_iff.mp hw
    subst w
    exact ⟨[],rfl,h0,rfl,rfl,rfl⟩
  | succ n ih =>
    have hn : w ≠ [] := by intro e; simp [e] at hw
    obtain ⟨w',c,hu,U⟩ := gunstep w gw hn
    have hl := U.len
    obtain ⟨z',ht,gz',hz',hc',hr⟩ := ih w' U.good (by omega)
    have hc : ChoiceOK z' c := by
      cases c with
      | none => trivial
      | some r =>
        have := U.choice
        change r < BarCount w'+1 at this
        change r < BarCount z'+1
        omega
    obtain ⟨z,hs,S⟩ := hstep z' c gz' hc
    refine ⟨z,?_,S.good,?_,?_,?_⟩
    · simp [transfer,hu,ht,hs]
    · have hsl := S.len; omega
    · have h₁ := S.count
      have h₂ := U.count
      omega
    · simp [transfer,S.inverse,hr,U.forward]

def AtoB (w : List Letter) : Option (List Letter) :=
  transfer unstepA stepB w.length w

def BtoA (w : List Letter) : Option (List Letter) :=
  transfer unstepB stepA w.length w

theorem AtoB_correct (w : List Letter) (g : Good w) :
    ∃ z, AtoB w = some z ∧ GoodB z ∧ z.length = w.length ∧
      BarCount z = BarCount w ∧ BtoA z = some w := by
  obtain ⟨z,h,hg,hl,hc,hi⟩ := transfer_correct Good GoodB True.intro True.intro
    stepA stepB unstepA unstepB stepA_correct unstepA_correct stepB_correct w.length w g rfl
  exact ⟨z,h,hg,hl,hc,by simpa [BtoA,hl] using hi⟩

theorem BtoA_correct (w : List Letter) (g : GoodB w) :
    ∃ z, BtoA w = some z ∧ Good z ∧ z.length = w.length ∧
      BarCount z = BarCount w ∧ AtoB z = some w := by
  obtain ⟨z,h,hg,hl,hc,hi⟩ := transfer_correct GoodB Good True.intro True.intro
    stepB stepA unstepB unstepA stepB_correct unstepB_correct stepA_correct w.length w g rfl
  exact ⟨z,h,hg,hl,hc,by simpa [AtoB,hl] using hi⟩

/-- Literal signed-pattern bijections, with no arbitrary length bound. -/
theorem literal_forward (w : List Letter) (b : Bound w)
    (a : List.Pairwise (fun l e => ¬BadA l e) w) :
    ∃ z, AtoB w = some z ∧ Bound z ∧ List.Pairwise (fun l e => ¬BadB l e) z ∧
      z.length = w.length ∧ BarCount z = BarCount w ∧ BtoA z = some w := by
  obtain ⟨z,h,g,hl,hc,hi⟩ := AtoB_correct w ((good_literal_A w).mpr ⟨b,a⟩)
  obtain ⟨hb,ha⟩ := (good_literal_B z).mp g
  exact ⟨z,h,hb,ha,hl,hc,hi⟩

theorem literal_inverse (w : List Letter) (b : Bound w)
    (a : List.Pairwise (fun l e => ¬BadB l e) w) :
    ∃ z, BtoA w = some z ∧ Bound z ∧ List.Pairwise (fun l e => ¬BadA l e) z ∧
      z.length = w.length ∧ BarCount z = BarCount w ∧ AtoB z = some w := by
  obtain ⟨z,h,g,hl,hc,hi⟩ := BtoA_correct w ((good_literal_B w).mpr ⟨b,a⟩)
  obtain ⟨hb,ha⟩ := (good_literal_A z).mp g
  exact ⟨z,h,hb,ha,hl,hc,hi⟩

#print axioms transfer_correct
#print axioms literal_forward
#print axioms literal_inverse

/-- Explicit duplicate-free finite enumeration of the literal inversion
    sequences; used only to state their cardinality inside the kernel. -/
def alphabet (n : Nat) : List Letter :=
  (List.range n).map U ++ (List.range n).map B

def allWords : Nat → List (List Letter)
  | 0 => [[]]
  | n+1 => (allWords n).flatMap (fun w => (alphabet (n+1)).map (fun a => a :: w))

theorem alphabet_mem (n : Nat) (a : Letter) : a ∈ alphabet n ↔ value a < n := by
  cases a <;> simp [alphabet,value]

theorem alphabet_nodup (n : Nat) : (alphabet n).Nodup := by
  apply List.nodup_append.mpr
  refine ⟨?_,?_,?_⟩
  · apply List.Pairwise.map U (fun a b h eq => h (Letter.U.inj eq)) List.nodup_range
  · apply List.Pairwise.map B (fun a b h eq => h (Letter.B.inj eq)) List.nodup_range
  · intro a ha b hb
    obtain ⟨x,hx,rfl⟩ := List.mem_map.mp ha
    obtain ⟨y,hy,rfl⟩ := List.mem_map.mp hb
    simp

theorem allWords_mem (n : Nat) (w : List Letter) :
    w ∈ allWords n ↔ w.length = n ∧ Bound w := by
  induction n generalizing w with
  | zero =>
    cases w <;> simp [allWords,Bound]
  | succ n ih =>
    constructor
    · intro h
      rw [allWords,List.mem_flatMap] at h
      obtain ⟨v,hv,hm⟩ := h
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hm
      obtain ⟨hl,hd⟩ := (ih v).mp hv
      have hb := (alphabet_mem _ _).mp ha
      exact ⟨by simp [hl],hd,by omega⟩
    · rintro ⟨hl,hd⟩
      cases w with
      | nil => simp at hl
      | cons a v =>
        have hlen : v.length = n := by simp at hl; omega
        rw [allWords,List.mem_flatMap]
        exact ⟨v,(ih v).mpr ⟨hlen,hd.1⟩,List.mem_map.mpr ⟨a,(alphabet_mem _ _).mpr (by have := hd.2; omega),rfl⟩⟩

theorem allWords_nodup (n : Nat) : (allWords n).Nodup := by
  induction n with
  | zero => simp [allWords]
  | succ n ih =>
    rw [allWords]
    apply List.pairwise_flatMap.mpr
    refine ⟨?_,?_⟩
    · intro w hw
      exact List.Pairwise.map (fun a => a :: w) (fun a b h eq => h (List.cons.inj eq).1) (alphabet_nodup _)
    · apply ih.imp
      intro w v h x hx y hy eq
      obtain ⟨a,ha,rfl⟩ := List.mem_map.mp hx
      obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hy
      exact h (List.cons.inj eq).2

def goodTestA : List Letter → Bool
  | [] => true
  | U v :: w => goodTestA w && decide (v ≤ w.length) && belowBool w v && decide (U v ∉ w)
  | B v :: w => goodTestA w && decide (v ≤ w.length) && belowBool w v

def goodTestB : List Letter → Bool
  | [] => true
  | U v :: w => goodTestB w && decide (v ≤ w.length) && decide (U v ∉ w)
  | B v :: w => goodTestB w && decide (v = 0)

theorem goodTestA_iff (w : List Letter) : goodTestA w = true ↔ Good w := by
  induction w with
  | nil => simp [goodTestA,Good]
  | cons a w ih =>
    cases a <;> simp [goodTestA,Good,ih,belowBool_iff,Unused,and_assoc]

theorem goodTestB_iff (w : List Letter) : goodTestB w = true ↔ GoodB w := by
  induction w with
  | nil => simp [goodTestB,GoodB]
  | cons a w ih =>
    cases a <;> simp [goodTestB,GoodB,ih,Unused,and_assoc]

def EnumA (n k : Nat) : List (List Letter) :=
  (allWords n).filter (fun w => goodTestA w && decide (BarCount w = k))

def EnumB (n k : Nat) : List (List Letter) :=
  (allWords n).filter (fun w => goodTestB w && decide (BarCount w = k))

theorem enumA_mem (n k : Nat) (w : List Letter) :
    w ∈ EnumA n k ↔ Good w ∧ w.length = n ∧ BarCount w = k := by
  simp only [EnumA,List.mem_filter,allWords_mem,Bool.and_eq_true,goodTestA_iff,decide_eq_true_eq]
  constructor
  · rintro ⟨⟨hl,hb⟩,g,hc⟩; exact ⟨g,hl,hc⟩
  · rintro ⟨g,hl,hc⟩; exact ⟨⟨hl,(good_base g).1⟩,g,hc⟩

theorem enumB_mem (n k : Nat) (w : List Letter) :
    w ∈ EnumB n k ↔ GoodB w ∧ w.length = n ∧ BarCount w = k := by
  simp only [EnumB,List.mem_filter,allWords_mem,Bool.and_eq_true,goodTestB_iff,decide_eq_true_eq]
  constructor
  · rintro ⟨⟨hl,hb⟩,g,hc⟩; exact ⟨g,hl,hc⟩
  · rintro ⟨g,hl,hc⟩; exact ⟨⟨hl,(goodB_base g).1⟩,g,hc⟩

theorem enumA_nodup (n k : Nat) : (EnumA n k).Nodup :=
  List.Nodup.sublist List.filter_sublist (allWords_nodup n)

theorem enumB_nodup (n k : Nat) : (EnumB n k).Nodup :=
  List.Nodup.sublist List.filter_sublist (allWords_nodup n)

theorem filterMap_total_length {α β : Type} (f : α → Option β) (l : List α)
    (h : ∀ a ∈ l, ∃ b, f a = some b) : (l.filterMap f).length = l.length := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    obtain ⟨b,hb⟩ := h a (by simp)
    rw [List.filterMap_cons_some hb,List.length_cons,List.length_cons,ih]
    intro x hx
    exact h x (List.mem_cons_of_mem _ hx)

theorem filterMap_inverse_nodup {α β : Type} (f : α → Option β) (g : β → Option α) (l : List α)
    (nd : l.Nodup) (h : ∀ a ∈ l, ∀ b, f a = some b → g b = some a) : (l.filterMap f).Nodup := by
  induction l with
  | nil => simp
  | cons a l ih =>
    have nd' := List.nodup_cons.mp nd
    have H := ih nd'.2 (fun x hx y => h x (List.mem_cons_of_mem _ hx) y)
    cases hf : f a with
    | none => simpa [List.filterMap_cons_none hf] using H
    | some b =>
      rw [List.filterMap_cons_some hf]
      apply List.nodup_cons.mpr
      refine ⟨?_,H⟩
      intro hb
      obtain ⟨a',ha',hf'⟩ := List.mem_filterMap.mp hb
      have h₁ := h a (by simp) b hf
      have h₂ := h a' (List.mem_cons_of_mem _ ha') b hf'
      have eq := Option.some.inj (h₁.symm.trans h₂)
      exact nd'.1 (eq.symm ▸ ha')

/-- The bijection has exactly the full source and full target as enumerated
    sets, separately at every n and every number of barred letters k. -/
theorem enum_bijection (n k : Nat) : (EnumA n k).filterMap AtoB |>.Perm (EnumB n k) := by
  have nd : ((EnumA n k).filterMap AtoB).Nodup := by
    apply filterMap_inverse_nodup AtoB BtoA _ (enumA_nodup n k)
    intro w hw z hz
    obtain ⟨z',h,g,hl,hc,hi⟩ := AtoB_correct w ((enumA_mem n k w).mp hw).1
    have eq := Option.some.inj (hz.symm.trans h)
    simpa [eq] using hi
  apply (List.perm_ext_iff_of_nodup nd (enumB_nodup n k)).mpr
  intro z
  rw [List.mem_filterMap]
  constructor
  · rintro ⟨w,hw,hz⟩
    obtain ⟨g,hl,hc⟩ := (enumA_mem n k w).mp hw
    obtain ⟨z',h,g',hl',hc',hi⟩ := AtoB_correct w g
    have eq := Option.some.inj (hz.symm.trans h)
    subst z'
    exact (enumB_mem n k z).mpr ⟨g',hl'.trans hl,hc'.trans hc⟩
  · intro hz
    obtain ⟨g,hl,hc⟩ := (enumB_mem n k z).mp hz
    obtain ⟨w,h,g',hl',hc',hi⟩ := BtoA_correct z g
    exact ⟨w,(enumA_mem n k w).mpr ⟨g',hl'.trans hl,hc'.trans hc⟩,hi⟩

/-- Final kernel theorem: equality of the literal refined cardinalities for
    ALL natural lengths and bar counts, including the empty cases. -/
theorem wilf_refined (n k : Nat) : (EnumA n k).length = (EnumB n k).length := by
  have h := (enum_bijection n k).length_eq
  have hl := filterMap_total_length AtoB (EnumA n k) (fun w hw => by
    obtain ⟨z,h,_,_,_,_⟩ := AtoB_correct w ((enumA_mem n k w).mp hw).1
    exact ⟨z,h⟩)
  exact hl.symm.trans h

#print axioms allWords_mem
#print axioms allWords_nodup
#print axioms enumA_mem
#print axioms enumB_mem
#print axioms enum_bijection
#print axioms wilf_refined

/-- Unrefined enumerations for the precise printed Wilf question. -/
def EnumAllA (n : Nat) : List (List Letter) := (allWords n).filter goodTestA
def EnumAllB (n : Nat) : List (List Letter) := (allWords n).filter goodTestB

theorem enumAllA_mem (n : Nat) (w : List Letter) :
    w ∈ EnumAllA n ↔ w.length = n ∧ Bound w ∧ List.Pairwise (fun l e => ¬BadA l e) w := by
  simp only [EnumAllA,List.mem_filter,allWords_mem,goodTestA_iff,good_literal_A]
  constructor
  · intro h; exact ⟨h.1.1,h.2.1,h.2.2⟩
  · intro h; exact ⟨⟨h.1,h.2.1⟩,h.2.1,h.2.2⟩

theorem enumAllB_mem (n : Nat) (w : List Letter) :
    w ∈ EnumAllB n ↔ w.length = n ∧ Bound w ∧ List.Pairwise (fun l e => ¬BadB l e) w := by
  simp only [EnumAllB,List.mem_filter,allWords_mem,goodTestB_iff,good_literal_B]
  constructor
  · intro h; exact ⟨h.1.1,h.2.1,h.2.2⟩
  · intro h; exact ⟨⟨h.1,h.2.1⟩,h.2.1,h.2.2⟩

theorem enumAllA_nodup (n : Nat) : (EnumAllA n).Nodup :=
  List.Nodup.sublist List.filter_sublist (allWords_nodup n)

theorem enumAllB_nodup (n : Nat) : (EnumAllB n).Nodup :=
  List.Nodup.sublist List.filter_sublist (allWords_nodup n)

theorem enum_total_bijection (n : Nat) : ((EnumAllA n).filterMap AtoB).Perm (EnumAllB n) := by
  have nd : ((EnumAllA n).filterMap AtoB).Nodup := by
    apply filterMap_inverse_nodup AtoB BtoA _ (enumAllA_nodup n)
    intro w hw z hz
    obtain ⟨_,hb,ha⟩ := (enumAllA_mem n w).mp hw
    obtain ⟨z',h,_,_,_,_,hi⟩ := literal_forward w hb ha
    have eq := Option.some.inj (hz.symm.trans h)
    simpa [eq] using hi
  apply (List.perm_ext_iff_of_nodup nd (enumAllB_nodup n)).mpr
  intro z
  rw [List.mem_filterMap]
  constructor
  · rintro ⟨w,hw,hz⟩
    obtain ⟨hl,hb,ha⟩ := (enumAllA_mem n w).mp hw
    obtain ⟨z',h,hb',ha',hl',_,_⟩ := literal_forward w hb ha
    have eq := Option.some.inj (hz.symm.trans h)
    subst z'
    exact (enumAllB_mem n z).mpr ⟨hl'.trans hl,hb',ha'⟩
  · intro hz
    obtain ⟨hl,hb,ha⟩ := (enumAllB_mem n z).mp hz
    obtain ⟨w,_,hb',ha',hl',_,hi⟩ := literal_inverse z hb ha
    exact ⟨w,(enumAllA_mem n w).mpr ⟨hl'.trans hl,hb',ha'⟩,hi⟩

/-- Theorem 1's remaining Class 141 equivalence, in the literal original
    interpretation, for every natural length, not a finite census. -/
theorem wilf_total (n : Nat) : (EnumAllA n).length = (EnumAllB n).length := by
  have h := (enum_total_bijection n).length_eq
  have hl := filterMap_total_length AtoB (EnumAllA n) (fun w hw => by
    obtain ⟨_,hb,ha⟩ := (enumAllA_mem n w).mp hw
    obtain ⟨z,h,_,_,_,_,_⟩ := literal_forward w hb ha
    exact ⟨z,h⟩)
  exact hl.symm.trans h

#print axioms enumAllA_mem
#print axioms enumAllB_mem
#print axioms enum_total_bijection
#print axioms wilf_total

end Class141
