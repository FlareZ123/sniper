import ColoredStarCounting
import Lean

namespace PaletteLiteralCounts38
open ColoredStarCounting

-- A binomial incidence identity, including all zero cases.
def markedBinom (L k : Nat) : Nat :=
  match L, k with
  | L+1,k+1 => binom L k
  | _,_ => 0

theorem binom_marked_succ (n k : Nat) :
    (n+1)*binom n k=(k+1)*binom (n+1) (k+1) := by
  induction n generalizing k with
  | zero => cases k <;> simp [binom]
  | succ n ih =>
    cases k with
    | zero =>
      have h := ih 0
      simp [binom] at h ⊢
      omega
    | succ k =>
      have h1 := ih k
      have h2 := ih (k+1)
      have hb : binom (n+1) (k+1)=binom n (k+1)+binom n k := rfl
      have hb2 : binom (n+2) (k+2)=binom (n+1) (k+2)+binom (n+1) (k+1) := rfl
      rw [hb2]
      calc
        (n+1+1)*binom (n+1) (k+1) =
          (n+1)*(binom n (k+1)+binom n k)+binom (n+1) (k+1) := by rw [Nat.add_mul, hb]; omega
        _ = (k+1+1)*(binom (n+1) (k+2)+binom (n+1) (k+1)) := by
          rw [Nat.mul_add,h1,h2]
          change (k+2)*binom (n+1) (k+2)+(k+1)*binom (n+1) (k+1)+binom (n+1) (k+1) = (k+2)*(binom (n+1) (k+2)+binom (n+1) (k+1))
          rw [Nat.mul_add]
          have h : (k+2)*binom (n+1) (k+1) = (k+1)*binom (n+1) (k+1)+binom (n+1) (k+1) := by rw [show k+2=k+1+1 by omega,Nat.add_mul,Nat.one_mul]
          omega

theorem marked_binom_identity (L k : Nat) : L*markedBinom L k=k*binom L k := by
  cases L with
  | zero => cases k <;> simp [markedBinom,binom]
  | succ L => cases k with
    | zero => simp [markedBinom]
    | succ k => exact binom_marked_succ L k

-- The exact count of size-k masks containing a specified available position.
theorem marked_masks_count (L k pos : Nat) (hp : pos<L) :
    ((masks L k).filter (selected pos)).length=markedBinom L k := by
  cases L with
  | zero => omega
  | succ L => cases k with
    | zero => exact zero_selected (L+1) pos
    | succ k => exact selected_length L k pos hp

-- A selected subset is an ordered sublist of the host's fixed vertex list.
theorem select_sublist {α : Type} (xs : List α) (bs : List Bool) :
    (selectVertices xs bs).Sublist xs := by
  induction xs generalizing bs with
  | nil => simp [selectVertices]
  | cons x xs ih =>
    cases bs with
    | nil => exact List.nil_sublist _
    | cons b bs =>
      cases b
      · exact List.Sublist.cons x (ih bs)
      · exact List.Sublist.cons_cons x (ih bs)

-- If the host's fixed vertex list has no repetitions, a distinguished
-- vertex is selected exactly when its bit is set at its unique position.
theorem selected_iff_mem {α : Type} (xs : List α) (bs : List Bool)
    (hn : xs.Nodup) (hl : bs.length=xs.length) (pos : Nat) (v : α)
    (hv : xs[pos]?=some v) : v ∈ selectVertices xs bs ↔ selected pos bs=true := by
  induction xs generalizing bs pos with
  | nil => simp at hv
  | cons x xs ih =>
    obtain ⟨hx,hxs⟩ := List.nodup_cons.mp hn
    cases bs with
    | nil => simp at hl
    | cons b bs =>
      have hl' : bs.length=xs.length := by simpa using hl
      cases pos with
      | zero =>
        have e : x=v := by simpa using hv
        subst v
        have ha : x ∉ selectVertices xs bs := fun hh => hx (select_mem xs bs hh)
        cases b <;> simp [selectVertices,ha]
      | succ pos =>
        have hv' : xs[pos]?=some v := by simpa using hv
        have hm : v∈xs := List.mem_iff_getElem?.mpr ⟨pos,hv'⟩
        have hne : v≠x := fun h => hx (h ▸ hm)
        cases b <;> simp [selectVertices,hne,ih bs hxs hl' pos hv']

-- The bitmask representation is a unique representative of each unordered
-- vertex subset, not merely of a list with an arbitrary ordering.
theorem mask_extensional {α : Type} (xs : List α) (b c : List Bool)
    (hn : xs.Nodup) (hb : b.length=xs.length) (hc : c.length=xs.length)
    (hs : ∀ v, v∈selectVertices xs b ↔ v∈selectVertices xs c) : b=c := by
  induction xs generalizing b c with
  | nil => cases b <;> cases c <;> simp_all
  | cons x xs ih =>
    obtain ⟨hx,hxs⟩ := List.nodup_cons.mp hn
    cases b with
    | nil => simp at hb
    | cons p b =>
      cases c with
      | nil => simp at hc
      | cons q c =>
        have hb' : b.length=xs.length := by simpa using hb
        have hc' : c.length=xs.length := by simpa using hc
        have hxb : x∉selectVertices xs b := fun h => hx (select_mem xs b h)
        have hxc : x∉selectVertices xs c := fun h => hx (select_mem xs c h)
        have hpq : p=q := by
          have h := hs x
          cases p <;> cases q <;> simp_all [selectVertices]
        subst q
        have hh : ∀ v, v∈selectVertices xs b ↔ v∈selectVertices xs c := by
          intro v
          have h := hs v
          by_cases e : v=x
          · subst v; simp [hxb,hxc]
          · cases p <;> simpa [selectVertices,e] using h
        rw [ih b c hxs hb' hc' hh]

-- A literal core copy is represented by q, including its selected edges.
-- The chosen isolates in the distinguished color are an unordered mask;
-- other colors are independent masks with fixed available/required sizes.
abbrev Ext (β : Type) := β × List Bool × List (List Bool)

def localExt {β : Type} (q : β) (L k : Nat) (rest : List (Nat×Nat)) : List (Ext β) :=
  (masks L k).flatMap (fun b => (choices rest).map (fun c => (q,b,c)))

def allExt {β : Type} (cores : List β) (L k : Nat) (rest : List (Nat×Nat)) : List (Ext β) :=
  cores.flatMap (fun q => localExt q L k rest)

def otherFactor (rest : List (Nat×Nat)) : Nat := (rest.map (fun p => binom p.1 p.2)).prod

def totalFactor (L k : Nat) (rest : List (Nat×Nat)) : Nat := binom L k * otherFactor rest

def markedFactor (L k : Nat) (rest : List (Nat×Nat)) : Nat := markedBinom L k * otherFactor rest

def hasV {β : Type} (inCore : β→Bool) (pos : β→Nat) (e : Ext β) : Bool :=
  inCore e.1 || selected (pos e.1) e.2.1

theorem localExt_length {β : Type} (q : β) (L k : Nat) (rest : List (Nat×Nat)) :
    (localExt q L k rest).length=totalFactor L k rest := by
  rw [localExt,flatMap_const_length _ _ (choices rest).length (by simp),masks_length,choices_length]
  rfl

theorem allExt_length {β : Type} (cores : List β) (L k : Nat) (rest : List (Nat×Nat)) :
    (allExt cores L k rest).length=cores.length*totalFactor L k rest := by
  exact flatMap_const_length cores _ _ (fun q _ => localExt_length q L k rest)

-- The list of literal extension records is duplicate-free whenever the
-- literal core list is. Isolate masks do not introduce automorphism factors.
theorem nodup_map_inj {α β : Type} (f : α→β) (l : List α) (h : l.Nodup)
    (hf : ∀ x y, f x=f y → x=y) : (l.map f).Nodup := by
  exact List.Pairwise.map f (fun a b hn he => hn (hf a b he)) h

theorem localExt_nodup {β : Type} (q : β) (L k : Nat) (rest : List (Nat×Nat)) :
    (localExt q L k rest).Nodup := by
  unfold localExt
  have h := masks_nodup L k
  generalize masks L k = bs at h ⊢
  induction bs with
  | nil => simp
  | cons b bs ih =>
    obtain ⟨hn,hb⟩ := List.nodup_cons.mp h
    rw [List.flatMap_cons,List.nodup_append]
    refine ⟨nodup_map_inj _ _ (choices_nodup rest) (by intro x y he; simpa using he),ih hb,?_⟩
    intro u hu v hv he
    obtain ⟨c,_,rfl⟩ := List.mem_map.mp hu
    obtain ⟨b',hb',hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨c',_,rfl⟩ := List.mem_map.mp hv
    have hb'' : b=b' := congrArg (fun e : Ext β => e.2.1) he
    exact hn (hb'' ▸ hb')

theorem allExt_nodup {β : Type} (cores : List β) (L k : Nat) (rest : List (Nat×Nat))
    (hc : cores.Nodup) : (allExt cores L k rest).Nodup := by
  induction cores with
  | nil => simp [allExt]
  | cons q qs ih =>
    obtain ⟨hn,hqs⟩ := List.nodup_cons.mp hc
    rw [allExt,List.flatMap_cons,List.nodup_append]
    refine ⟨localExt_nodup q L k rest,ih hqs,?_⟩
    intro u hu v hv he
    obtain ⟨b,_,hu⟩ := List.mem_flatMap.mp hu
    obtain ⟨c,_,rfl⟩ := List.mem_map.mp hu
    obtain ⟨q',hq',hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨b',_,hv⟩ := List.mem_flatMap.mp hv
    obtain ⟨c',_,rfl⟩ := List.mem_map.mp hv
    have hq : q=q' := congrArg (fun e : Ext β => e.1) he
    exact hn (hq ▸ hq')

-- The distinguished position is valid precisely when v is not already
-- selected by the core. It may be arbitrary when v is in the core.
theorem localExt_incidence {β : Type} (q : β) (L k : Nat) (rest : List (Nat×Nat))
    (inCore : β→Bool) (pos : β→Nat) (hp : inCore q=false → pos q<L) :
    (localExt q L k rest).countP (hasV inCore pos)=
      if inCore q then totalFactor L k rest else markedFactor L k rest := by
  cases hq : inCore q with
  | true =>
    simp only [ite_true]
    have he : (localExt q L k rest).countP (hasV inCore pos)=(localExt q L k rest).length := by
      apply List.countP_eq_length.mpr
      intro e he
      obtain ⟨b,_,he⟩ := List.mem_flatMap.mp he
      obtain ⟨c,_,rfl⟩ := List.mem_map.mp he
      simp [hasV,hq]
    rw [he,localExt_length]
  | false =>
    simp only [Bool.false_eq_true, ite_false]
    have hf : (localExt q L k rest).filter (hasV inCore pos)=
      ((masks L k).filter (selected (pos q))).flatMap (fun b => (choices rest).map (fun c => (q,b,c))) := by
      unfold localExt
      induction masks L k with
      | nil => simp
      | cons b bs ih =>
        rw [List.flatMap_cons,List.filter_append,List.filter_cons]
        cases hb : selected (pos q) b <;> simp [List.filter_map,Function.comp_def,hasV,hq,hb,ih,List.flatMap_cons]
    rw [List.countP_eq_length_filter,hf,flatMap_const_length _ _ (choices rest).length (by simp),marked_masks_count L k (pos q) (hp hq),choices_length]
    rfl

-- Sum the contribution over all literal core copies. We express absence
-- as an independent count rather than truncated subtraction.
theorem allExt_incidence {β : Type} (cores : List β) (L k : Nat) (rest : List (Nat×Nat))
    (inCore : β→Bool) (pos : β→Nat) (hp : ∀ q∈cores, inCore q=false → pos q<L) :
    (allExt cores L k rest).countP (hasV inCore pos)=
      (cores.countP inCore)*totalFactor L k rest +
      (cores.countP (fun q => !(inCore q)))*markedFactor L k rest := by
  induction cores with
  | nil => simp [allExt]
  | cons q qs ih =>
    have hp' : ∀ q∈qs, inCore q=false → pos q<L := fun x hx => hp x (by simp [hx])
    rw [allExt,List.flatMap_cons,List.countP_append,localExt_incidence q L k rest inCore pos (hp q (by simp)),← allExt,ih hp']
    rw [List.countP_cons,List.countP_cons]
    cases hq : inCore q <;> simp [Nat.add_mul] <;> omega

theorem countP_complement {β : Type} (l : List β) (p : β→Bool) :
    l.countP p + l.countP (fun x => !(p x))=l.length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    rw [List.countP_cons,List.countP_cons]
    cases hx : p x <;> simp <;> omega

theorem factor_identity (L k : Nat) (rest : List (Nat×Nat)) :
    L*markedFactor L k rest=k*totalFactor L k rest := by
  unfold markedFactor totalFactor
  rw [← Nat.mul_assoc,marked_binom_identity,Nat.mul_assoc]

-- Equation (1) of the manuscript, without division or nonzero assumptions.
-- S=number of literal core copies, D=number containing v, A=extensions/core.
-- L D_F + k A D = L A D + k A S.
theorem affine_cleared {β : Type} (cores : List β) (L k : Nat) (rest : List (Nat×Nat))
    (inCore : β→Bool) (pos : β→Nat) (hp : ∀ q∈cores, inCore q=false → pos q<L) :
    L*((allExt cores L k rest).countP (hasV inCore pos))+
      k*totalFactor L k rest*(cores.countP inCore)=
    L*totalFactor L k rest*(cores.countP inCore)+k*totalFactor L k rest*cores.length := by
  rw [allExt_incidence cores L k rest inCore pos hp]
  have he := factor_identity L k rest
  have hc := countP_complement cores inCore
  grind

#print axioms binom_marked_succ
#print axioms marked_binom_identity
#print axioms marked_masks_count
#print axioms selected_iff_mem
#print axioms mask_extensional
#print axioms allExt_nodup
#print axioms allExt_length
#print axioms allExt_incidence
#print axioms affine_cleared
end PaletteLiteralCounts38
