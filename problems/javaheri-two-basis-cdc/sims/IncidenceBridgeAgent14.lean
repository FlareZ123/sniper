import Std

namespace CdcIncidence

set_option linter.unusedSectionVars false

-- Boolean sum in F_2. Repeated entries count with their multiplicity.
def parity {A : Type} (p : A → Bool) : List A → Bool
  | [] => false
  | a :: as => xor (p a) (parity p as)

theorem parity_congr {A : Type} (l : List A) (p q : A → Bool)
    (h : ∀ a ∈ l, p a = q a) : parity p l = parity q l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [parity]
    rw [h a (by simp), ih (fun b hb => h b (by simp [hb]))]

theorem parity_xor {A : Type} (l : List A) (p q : A → Bool) :
    parity (fun a => xor (p a) (q a)) l = xor (parity p l) (parity q l) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [parity, ih]
    cases p a <;> cases q a <;> cases parity p l <;> cases parity q l <;> rfl

theorem parity_false {A : Type} (l : List A) : parity (fun _ => false) l = false := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [parity, ih]

theorem parity_swap {A B : Type} (l : List A) (m : List B) (p : A → B → Bool) :
    parity (fun a => parity (p a) m) l = parity (fun b => parity (fun a => p a b) l) m := by
  induction l with
  | nil => simp [parity, parity_false]
  | cons a l ih =>
    simp only [parity]
    rw [parity_xor, ih]

theorem parity_perm {A : Type} (p : A → Bool) {l m : List A} (h : l.Perm m) :
    parity p l = parity p m := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [parity, ih]
  | swap a b l =>
    simp only [parity]
    cases p a <;> cases p b <;> cases parity p l <;> rfl
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem parity_filter {A : Type} (p q : A → Bool) (l : List A) :
    parity p (l.filter q) = parity (fun a => p a && q a) l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    cases h : q a <;> simp [h, parity, ih]

-- A face label is a duplicate-free finite list of indices. The incident
-- faces of each edge are either one face or two distinct faces.
variable {F E V I : Type} [DecidableEq F] [DecidableEq E] [DecidableEq I]

def coverIndices (label : F → List I) (fs : List F) : List I :=
  match fs with
  | [f] => label f
  | [f,g] => (label f).filter (fun i => decide (i ∉ label g)) ++
             (label g).filter (fun i => decide (i ∉ label f))
  | _ => []

theorem coverIndices_single (label : F → List I) (f : F) (i : I) :
    i ∈ coverIndices label [f] ↔ parity (fun g => decide (i ∈ label g)) [f] = true := by
  simp [coverIndices, parity]

theorem coverIndices_pair (label : F → List I) (f g : F) (i : I) :
    i ∈ coverIndices label [f,g] ↔ parity (fun h => decide (i ∈ label h)) [f,g] = true := by
  by_cases hf : i ∈ label f <;> by_cases hg : i ∈ label g <;> simp [coverIndices, parity, hf, hg]

theorem coverIndices_pair_nodup (label : F → List I) (f g : F)
    (hf : (label f).Nodup) (hg : (label g).Nodup) :
    (coverIndices label [f,g]).Nodup := by
  simp only [coverIndices, List.nodup_append]
  refine ⟨hf.filter _, hg.filter _, ?_⟩
  intro x hx y hy hxy
  subst y
  have hx' : x ∈ label f := (List.mem_filter.mp hx).1
  have hy' : x ∉ label f := of_decide_eq_true (List.mem_filter.mp hy).2
  exact hy' hx'

-- Each coordinate has a finite list of supporting faces, exactly once.
-- The selected faces containing an edge and the incident faces carrying
-- its coordinate are the same finite set (not just equal parity).
theorem parity_support (label : F → List I) (faceEdges : F → List E)
    (edgeFaces : E → List F) (support : I → List F)
    (inc : ∀ e f, e ∈ faceEdges f ↔ f ∈ edgeFaces e)
    (hs : ∀ i f, f ∈ support i ↔ i ∈ label f)
    (hn : ∀ i, (support i).Nodup) (he : ∀ e, (edgeFaces e).Nodup)
    (i : I) (e : E) :
    parity (fun f => decide (e ∈ faceEdges f)) (support i) =
      parity (fun f => decide (i ∈ label f)) (edgeFaces e) := by
  have hp : ((support i).filter (fun f => decide (e ∈ faceEdges f))).Perm
    ((edgeFaces e).filter (fun f => decide (i ∈ label f))) := by
    apply (List.perm_ext_iff_of_nodup ((hn i).filter _) ((he e).filter _)).mpr
    intro f
    simp [hs i f, inc e f, and_comm]
  have h := parity_perm (fun _ : F => true) hp
  rw [parity_filter, parity_filter] at h
  simpa using h

-- The actual edge indicator of the cycle associated to i is the odd
-- incidence sum of its finitely many labelled faces.
def cycleBit (faceEdges : F → List E) (support : I → List F) (i : I) (e : E) : Bool :=
  parity (fun f => decide (e ∈ faceEdges f)) (support i)

theorem cycle_finite (faceEdges : F → List E) (support : I → List F) (i : I) :
    ∃ l : List E, ∀ e, cycleBit faceEdges support i e = true → e ∈ l := by
  refine ⟨(support i).flatMap faceEdges, ?_⟩
  intro e h
  by_cases hn : e ∈ (support i).flatMap faceEdges
  · exact hn
  exfalso
  have hf : ∀ f ∈ support i, decide (e ∈ faceEdges f) = false := by
    intro f hmem
    apply decide_eq_false
    intro he
    exact hn (List.mem_flatMap.mpr ⟨f, hmem, he⟩)
  unfold cycleBit at h
  rw [parity_congr (support i) _ (fun _ => false) hf, parity_false] at h
  contradiction

-- incident v lists edge *ends*: a loop appears twice. A finite face is
-- even precisely when this Boolean parity vanishes for every vertex.
theorem cycle_even (faceEdges : F → List E) (support : I → List F)
    (incident : V → List E)
    (faceEven : ∀ f v, parity (fun e => decide (e ∈ faceEdges f)) (incident v) = false)
    (i : I) (v : V) : parity (cycleBit faceEdges support i) (incident v) = false := by
  unfold cycleBit
  rw [parity_swap]
  rw [parity_congr (support i) _ (fun _ => false) (fun f _ => faceEven f v), parity_false]

-- Full abstract incidence bridge: finite supports, evenness, and exactly
-- two DISTINCT indexed occurrences covering each edge (equal cycles as
-- edge sets remain different indices). No connectedness assumed here.
theorem finite_even_double_cover
    (label : F → List I) (faceEdges : F → List E) (edgeFaces : E → List F)
    (support : I → List F) (incident : V → List E)
    (inc : ∀ e f, e ∈ faceEdges f ↔ f ∈ edgeFaces e)
    (hs : ∀ i f, f ∈ support i ↔ i ∈ label f)
    (hn : ∀ i, (support i).Nodup)
    (hl : ∀ f, (label f).Nodup)
    (faceEven : ∀ f v, parity (fun e => decide (e ∈ faceEdges f)) (incident v) = false)
    (edgeTypes : ∀ e, (∃ f, edgeFaces e = [f] ∧ (label f).length = 2) ∨
      (∃ f g, f ≠ g ∧ edgeFaces e = [f,g] ∧ (coverIndices label [f,g]).length = 2)) :
    (∀ i, ∃ l : List E, ∀ e, cycleBit faceEdges support i e = true → e ∈ l) ∧
    (∀ i v, parity (cycleBit faceEdges support i) (incident v) = false) ∧
    (∀ e, ∃ a b : I, a ≠ b ∧ ∀ i, cycleBit faceEdges support i e = true ↔ i = a ∨ i = b) := by
  refine ⟨cycle_finite faceEdges support, cycle_even faceEdges support incident faceEven, ?_⟩
  intro e
  have hp := parity_support label faceEdges edgeFaces support inc hs hn (fun e => by
    rcases edgeTypes e with ⟨f, h, _⟩ | ⟨f,g,hfg,h,_⟩
    · simp [h]
    · simp [h, hfg])
  have hh : (coverIndices label (edgeFaces e)).Nodup ∧ (coverIndices label (edgeFaces e)).length = 2 := by
    rcases edgeTypes e with ⟨f,h,hf⟩ | ⟨f,g,hfg,h,hfg'⟩
    · rw [h]; exact ⟨hl f,hf⟩
    · rw [h]; exact ⟨coverIndices_pair_nodup label f g (hl f) (hl g), hfg'⟩
  have hc : ∀ i, cycleBit faceEdges support i e = true ↔ i ∈ coverIndices label (edgeFaces e) := by
    intro i
    unfold cycleBit
    rw [hp i e]
    rcases edgeTypes e with ⟨f,h,_⟩ | ⟨f,g,_,h,_⟩
    · rw [h]; exact (coverIndices_single label f i).symm
    · rw [h]; exact (coverIndices_pair label f g i).symm
  generalize _h : coverIndices label (edgeFaces e) = l at hh hc
  rcases l with _ | ⟨a, l⟩
  · simp at hh
  rcases l with _ | ⟨b, l⟩
  · simp at hh
  rcases l with _ | ⟨_, _⟩
  · refine ⟨a,b,?_,?_⟩
    · simpa using hh.1
    · intro i; simpa using hc i
  · simp at hh

-- Ordinary endpoint degree parity, with loops counted twice in incident.
theorem parity_countP {A : Type} (p : A → Bool) (l : List A) :
    parity p l = true ↔ l.countP p % 2 = 1 := by
  induction l with
  | nil => simp [parity]
  | cons a l ih =>
    cases ha : p a <;> cases hp : parity p l <;>
      simp_all [parity] <;> omega

-- A bounded-support witness need not be an exact or duplicate-free list.
-- This explicit normalization keeps the bridge faithful to LayerWall's
-- finite-support conclusion, without assuming a global finite face set.
def dedup {A : Type} [DecidableEq A] : List A → List A
  | [] => []
  | a :: l => if a ∈ dedup l then dedup l else a :: dedup l

theorem dedup_mem {A : Type} [DecidableEq A] (a : A) (l : List A) :
    a ∈ dedup l ↔ a ∈ l := by
  induction l generalizing a with
  | nil => simp [dedup]
  | cons b l ih =>
    by_cases h : b ∈ dedup l
    · have h' : b ∈ l := (ih b).mp h
      simp [dedup, h, ih a]
      intro hab
      simpa [hab] using h'
    · simp [dedup, h, ih a]

theorem dedup_nodup {A : Type} [DecidableEq A] (l : List A) : (dedup l).Nodup := by
  induction l with
  | nil => simp [dedup]
  | cons a l ih =>
    by_cases h : a ∈ dedup l <;> simp [dedup, h, ih]

theorem finite_even_double_cover_of_bounded_support
    (label : F → List I) (faceEdges : F → List E) (edgeFaces : E → List F)
    (incident : V → List E)
    (inc : ∀ e f, e ∈ faceEdges f ↔ f ∈ edgeFaces e)
    (bound : ∀ i, ∃ l : List F, ∀ f, i ∈ label f → f ∈ l)
    (hl : ∀ f, (label f).Nodup)
    (faceEven : ∀ f v, (incident v).countP (fun e => decide (e ∈ faceEdges f)) % 2 = 0)
    (edgeTypes : ∀ e, (∃ f, edgeFaces e = [f] ∧ (label f).length = 2) ∨
      (∃ f g, f ≠ g ∧ edgeFaces e = [f,g] ∧ (coverIndices label [f,g]).length = 2)) :
    ∃ Z : I → E → Bool,
      (∀ i, ∃ l : List E, ∀ e, Z i e = true → e ∈ l) ∧
      (∀ i v, (incident v).countP (Z i) % 2 = 0) ∧
      (∀ e, ∃ a b : I, a ≠ b ∧ ∀ i, Z i e = true ↔ i = a ∨ i = b) := by
  let support : I → List F := fun i => dedup ((Classical.choose (bound i)).filter (fun f => decide (i ∈ label f)))
  have hs : ∀ i f, f ∈ support i ↔ i ∈ label f := by
    intro i f
    simp only [support, dedup_mem, List.mem_filter, decide_eq_true_eq]
    exact ⟨fun h => h.2, fun h => ⟨Classical.choose_spec (bound i) f h, h⟩⟩
  have hn : ∀ i, (support i).Nodup := fun i => dedup_nodup _
  have he : ∀ f v, parity (fun e => decide (e ∈ faceEdges f)) (incident v) = false := by
    intro f v
    cases h : parity (fun e => decide (e ∈ faceEdges f)) (incident v)
    · rfl
    · have hh := (parity_countP _ _).mp h
      rw [faceEven f v] at hh
      contradiction
  obtain ⟨hf, hev, hc⟩ := finite_even_double_cover label faceEdges edgeFaces support incident inc hs hn hl he edgeTypes
  refine ⟨cycleBit faceEdges support, hf, ?_, hc⟩
  intro i v
  have h := hev i v
  have hh : ¬ (incident v).countP (cycleBit faceEdges support i) % 2 = 1 := by
    intro hp
    have ht := (parity_countP _ _).mpr hp
    rw [h] at ht
    contradiction
  omega

-- Empty coordinates may be discarded, without collapsing different
-- occurrences that happen to have identical edge sets.
theorem discard_empty (Z : I → E → Bool)
    (cover : ∀ e, ∃ a b : I, a ≠ b ∧ ∀ i, Z i e = true ↔ i = a ∨ i = b) :
    ∀ e, ∃ a b : {i : I // ∃ e, Z i e = true}, a ≠ b ∧
      ∀ i : {i : I // ∃ e, Z i e = true}, Z i.val e = true ↔ i = a ∨ i = b := by
  intro e
  obtain ⟨a,b,hab,hc⟩ := cover e
  let a' : {i : I // ∃ e, Z i e = true} := ⟨a,e,(hc a).mpr (Or.inl rfl)⟩
  let b' : {i : I // ∃ e, Z i e = true} := ⟨b,e,(hc b).mpr (Or.inr rfl)⟩
  refine ⟨a',b',?_,?_⟩
  · intro h
    exact hab (congrArg Subtype.val h)
  · intro i
    rw [hc i.val]
    constructor
    · intro h
      exact h.elim (fun h => Or.inl (Subtype.ext h)) (fun h => Or.inr (Subtype.ext h))
    · intro h
      exact h.elim (fun h => Or.inl (congrArg Subtype.val h)) (fun h => Or.inr (congrArg Subtype.val h))

#print axioms discard_empty
#print axioms parity_countP
#print axioms finite_even_double_cover
#print axioms finite_even_double_cover_of_bounded_support
end CdcIncidence
