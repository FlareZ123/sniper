import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind
attribute [local instance] Semiring.natCast
namespace BinaryEscape109
variable {F : Type} [Field F] [LE F] [LT F] [Std.IsLinearOrder F]
    [Std.LawfulOrderLT F] [OrderedRing F]

abbrev Edge (F : Type) := Bool × F
-- true is unary, false is binary. The second coordinate is L(child)-L(parent).
def drift : List (Edge F) → F
  | [] => 0
  | e :: l => e.2 + drift l

def allBinary (l : List (Edge F)) : Prop := ∀ e ∈ l, e.1 = false

def good (A delta : F) (e : Edge F) : Prop :=
  if e.1 then -A <= e.2 else delta <= e.2

theorem drift_nil : drift ([] : List (Edge F)) = 0 := rfl

theorem drift_cons (e : Edge F) (l : List (Edge F)) : drift (e :: l) = e.2 + drift l := rfl

theorem drift_append (l m : List (Edge F)) : drift (l ++ m) = drift l + drift m := by
  induction l with
  | nil => simp [drift]; grind
  | cons e l ih => simp [drift,ih]; grind

theorem firstUnary (l : List (Edge F)) :
  allBinary l ∨ ∃ pre u rest, l = pre ++ u :: rest ∧ allBinary pre ∧ u.1 = true := by
  induction l with
  | nil => exact Or.inl (by simp [allBinary])
  | cons e l ih =>
    cases h : e.1 with
    | true => exact Or.inr ⟨[], e, l, rfl, by simp [allBinary], h⟩
    | false =>
      rcases ih with hb | ⟨pre,u,rest,he,hb,hu⟩
      · exact Or.inl (by intro x hx; simp at hx; rcases hx with rfl | hx; exact h; exact hb x hx)
      · exact Or.inr ⟨e::pre,u,rest,by simp [he],by intro x hx; simp at hx; rcases hx with rfl | hx; exact h; exact hb x hx,hu⟩

theorem binary_nonneg (A delta : F) (hd : 0 <= delta) (l : List (Edge F))
    (hb : allBinary l) (hg : ∀ e ∈ l, good A delta e) : 0 <= drift l := by
  induction l with
  | nil => rw [drift_nil]; grind
  | cons e l ih =>
    have he := hb e (by simp)
    have hge := hg e (by simp)
    simp [good,he] at hge
    have hrest := ih (fun x hx => hb x (by simp [hx])) (fun x hx => hg x (by simp [hx]))
    rw [drift_cons]; grind

theorem unary_lower (A delta : F) (e : Edge F) (hu : e.1 = true) (h : good A delta e) : -A <= e.2 := by
  simpa [good,hu] using h

-- A fall of more than A forces an actual consecutive pair of unary edges
-- enclosing only binary edges with negative total signed drift.
def eBlock (u : Edge F) (mid : List (Edge F)) (v : Edge F) := u.2 + drift mid + v.2

theorem findBlock (A delta : F) (hA : 0 <= A) (hd : 0 <= delta)
    (l : List (Edge F)) (hg : ∀ e ∈ l, good A delta e) (hf : drift l < -A) :
    ∃ pre u mid v post, l = pre ++ u :: (mid ++ v :: post) ∧
      u.1 = true ∧ v.1 = true ∧ allBinary mid ∧ eBlock u mid v < 0 := by
  rcases firstUnary l with hb | ⟨pre,u,rest,he,hb,hu⟩
  · have hn := binary_nonneg A delta hd l hb hg
    grind
  · have hpre : ∀ e ∈ pre, good A delta e := by
      intro e he'
      apply hg e
      rw [he]
      simp [he']
    have hrest : ∀ e ∈ rest, good A delta e := by
      intro e he'
      apply hg e
      rw [he]
      simp [he']
    have hgu : good A delta u := hg u (by rw [he]; simp)
    have hulo := unary_lower A delta u hu hgu
    have hpn := binary_nonneg A delta hd pre hb hpre
    rcases firstUnary rest with hr | ⟨mid,v,post,hr,hmb,hv⟩
    · have hnr := binary_nonneg A delta hd rest hr hrest
      rw [he,drift_append,drift_cons] at hf
      grind
    · have hfull : l = pre ++ u :: (mid ++ v :: post) := by rw [he,hr]
      have hpost : ∀ e ∈ post, good A delta e := by
        intro e hmem
        apply hrest e
        rw [hr]
        simp [hmem]
      by_cases hblock : eBlock u mid v < 0
      · exact ⟨pre,u,mid,v,post,hfull,hu,hv,hmb,hblock⟩
      · rw [hfull,drift_append,drift_cons,drift_append,drift_cons] at hf
        have hs : drift post < -A := by simp [eBlock] at hblock; grind
        have hlength : post.length < l.length := by rw [hfull]; simp; omega
        obtain ⟨pre',u',mid',v',post',he',hu',hv',hmb',hblock'⟩ :=
          findBlock A delta hA hd post hpost hs
        refine ⟨pre ++ [u] ++ mid ++ [v] ++ pre',u',mid',v',post',?_,hu',hv',hmb',hblock'⟩
        simp [hfull,he',List.append_assoc]
termination_by l.length

noncomputable def posPart (x : F) : F := by classical exact if 0 <= x then x else 0

noncomputable def posCost : List (Edge F) → F
  | [] => 0
  | e :: l => posPart e.2 + posCost l

theorem pos_le_shift (A x : F) (hA : 0 <= A) (hx : -A <= x) : posPart x <= x + A := by
  unfold posPart
  split <;> grind

theorem binary_cost (A delta : F) (hd : 0 <= delta) (l : List (Edge F))
    (hb : allBinary l) (hg : ∀ e ∈ l, good A delta e) :
    posCost l = drift l ∧ delta * (l.length : F) <= drift l := by
  induction l with
  | nil => simp [posCost, drift, Semiring.natCast_zero]; grind
  | cons e l ih =>
    have he := hb e (by simp)
    have hge := hg e (by simp)
    simp [good,he] at hge
    have he0 : 0 <= e.2 := by grind
    have ⟨hcost,hbound⟩ := ih (fun x hx => hb x (by simp [hx])) (fun x hx => hg x (by simp [hx]))
    simp [posCost, posPart, he0, drift, hcost, Semiring.natCast_succ]
    grind

-- A stronger, signed-drift selection principle than a scalar averaging
-- certificate: the actual contiguous sublist is returned and its interior
-- length and total positive drift are strictly bounded by 2A.
theorem escapeBlock (A delta : F) (hA : 0 <= A) (hd : 0 <= delta)
    (l : List (Edge F)) (hg : ∀ e ∈ l, good A delta e) (hf : drift l < -A) :
    ∃ pre u mid v post, l = pre ++ u :: (mid ++ v :: post) ∧
      u.1 = true ∧ v.1 = true ∧ allBinary mid ∧ eBlock u mid v < 0 ∧
      posPart u.2 + posCost mid + posPart v.2 < 2*A ∧
      delta * (mid.length : F) < 2*A := by
  obtain ⟨pre,u,mid,v,post,he,hu,hv,hmb,hblock⟩ := findBlock A delta hA hd l hg hf
  have hgu := hg u (by rw [he]; simp)
  have hgv := hg v (by rw [he]; simp)
  have hmid : ∀ e ∈ mid, good A delta e := by
    intro e hmem
    apply hg e
    rw [he]
    simp [hmem]
  have hlu := unary_lower A delta u hu hgu
  have hlv := unary_lower A delta v hv hgv
  have hcu := pos_le_shift A u.2 hA hlu
  have hcv := pos_le_shift A v.2 hA hlv
  have ⟨hcm,hbm⟩ := binary_cost A delta hd mid hmb hmid
  refine ⟨pre,u,mid,v,post,he,hu,hv,hmb,hblock,?_,?_⟩
  · unfold eBlock at hblock
    grind
  · unfold eBlock at hblock
    grind

#print axioms firstUnary
#print axioms binary_nonneg
#print axioms findBlock
#print axioms binary_cost
#print axioms escapeBlock
end BinaryEscape109
