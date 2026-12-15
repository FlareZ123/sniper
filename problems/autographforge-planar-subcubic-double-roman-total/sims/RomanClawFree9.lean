import RomanTotal123
import RomanPeel9

namespace RomanClawFree9
open RomanPeel9 RomanTotal123
set_option linter.unusedSectionVars false

variable {V : Type} [DecidableEq V]

def weight (vs : List V) (f : V → Nat) : Nat := (vs.map f).sum

theorem weight_congr (vs : List V) (f g : V → Nat) (h : ∀ x∈vs, f x=g x) : weight vs f=weight vs g := by
  induction vs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [weight,List.map_cons,List.sum_cons]
    rw [hx]
    exact congrArg (fun n => g x+n) ht

theorem weight_erase (vs : List V) (f : V → Nat) (v : V) (hv : v∈vs) :
    weight vs f = f v+weight (vs.erase v) f := by
  induction vs with
  | nil => simp at hv
  | cons x xs ih =>
    by_cases h : x=v
    · subst x; simp [weight]
    · have htail : v∈xs := by simpa [Ne.symm h] using hv
      have he := ih htail
      rw [List.erase_cons_tail (by simpa using h)]
      change f x+weight xs f=f v+(f x+weight (xs.erase v) f)
      omega

theorem normalization_step (vs : List V) (hn : vs.Nodup) (f : V → Nat) (v w : V)
    (hv : v∈vs) (hw : w∈vs) (hne : v≠w) (hfv : f v=1) (hfw : 2≤f w) :
    let g := fun x => if x=v then 0 else if x=w then 3 else f x
    weight vs g ≤ weight vs f ∧
      (vs.filter (fun x => decide (g x=1))).length < (vs.filter (fun x => decide (f x=1))).length := by
  classical
  dsimp only
  let g := fun x => if x=v then 0 else if x=w then 3 else f x
  have gv : g v=0 := by simp [g]
  have gw : g w=3 := by simp [g,Ne.symm hne]
  have hwm : w∈vs.erase v := (hn.mem_erase_iff).2 ⟨hne.symm,hw⟩
  let rem := (vs.erase v).erase w
  have hrest : weight rem g=weight rem f := by
    apply weight_congr
    intro x hx
    obtain ⟨hxw,hx0⟩ := ((hn.erase v).mem_erase_iff).1 hx
    obtain ⟨hxv,_⟩ := hn.mem_erase_iff.1 hx0
    simp [g,hxv,hxw]
  have ff := weight_erase vs f v hv
  have ff' := weight_erase (vs.erase v) f w hwm
  have gg := weight_erase vs g v hv
  have gg' := weight_erase (vs.erase v) g w hwm
  change weight vs g ≤ weight vs f ∧ _
  constructor
  · change weight (vs.erase v) f=f w+weight rem f at ff'
    change weight (vs.erase v) g=g w+weight rem g at gg'
    omega
  · let old := vs.filter (fun x => decide (f x=1))
    let new := vs.filter (fun x => decide (g x=1))
    have no : old.Nodup := List.Nodup.sublist List.filter_sublist hn
    have nn : new.Nodup := List.Nodup.sublist List.filter_sublist hn
    have vm : v∈old := List.mem_filter.2 ⟨hv,by simp [hfv]⟩
    have sub : new ⊆ old.erase v := by
      intro x hx
      obtain ⟨hm,hxg⟩ := List.mem_filter.1 hx
      have hg1 : g x=1 := of_decide_eq_true hxg
      have hxv : x≠v := by intro h; subst x; omega
      have hxw : x≠w := by intro h; subst x; omega
      have hxf : f x=1 := by simpa [g,hxv,hxw] using hg1
      exact no.mem_erase_iff.2 ⟨hxv,List.mem_filter.2 ⟨hm,by simp [hxf]⟩⟩
    have len := nn.length_le_of_subset sub
    have er := List.length_erase_of_mem vm
    have pos := List.length_pos_of_mem vm
    change new.length<old.length
    omega

-- All 1-labels eliminated using A123's exact DR predicate and local lemma.
-- The well-founded measure is the number of literal 1-labels in a complete
-- finite vertex list, not the weight, which may remain unchanged.
theorem normalizeDR (E : V → V → Prop) (loop : ∀ v, ¬ E v v)
    (vs : List V) (hn : vs.Nodup) (hc : ∀ v : V, v∈vs) (f : V → Nat) (hf : DR E f) :
    ∃ g : V → Nat, DR E g ∧ (∀ v, g v≠1) ∧ weight vs g ≤ weight vs f := by
  classical
  by_cases h : ∃ v, f v=1
  · obtain ⟨v,hv⟩ := h
    obtain ⟨w,he,hw⟩ := hf.2.2 v hv
    have hne : v≠w := fun h => loop v (h.symm ▸ he)
    let g := fun x => if x=v then 0 else if x=w then 3 else f x
    have hg : DR E g := eliminateOne E f hf v w hne hv hw he
    have hstep := normalization_step vs hn f v w (hc v) (hc w) hne hv hw
    have hle : weight vs g≤weight vs f := hstep.1
    have hlt : (vs.filter (fun x => decide (g x=1))).length < (vs.filter (fun x => decide (f x=1))).length := hstep.2
    obtain ⟨q,hq,hq1,hqw⟩ := normalizeDR E loop vs hn hc g hg
    exact ⟨q,hq,hq1,Nat.le_trans hqw hle⟩
  · exact ⟨f,hf,fun v hv => h ⟨v,hv⟩,Nat.le_refl _⟩
termination_by (vs.filter (fun x => decide (f x=1))).length

theorem normalized_weight (vs : List V) (f : V → Nat)
    (h : ∀ v, f v=0 ∨ f v=2 ∨ f v=3) :
    weight vs f = 2*(vs.filter (fun x => decide (f x=2))).length +
      3*(vs.filter (fun x => decide (f x=3))).length := by
  induction vs with
  | nil => simp [weight]
  | cons x xs ih =>
    rcases h x with hx|hx|hx <;> simp [weight,hx] at ih ⊢ <;> omega

theorem filterSplit (xs : List V) (p : V → Prop) [DecidablePred p] :
    (xs.filter (fun x => decide (p x))).length + (xs.filter (fun x => decide (¬p x))).length=xs.length := by
  induction xs with
  | nil => simp
  | cons x xs ih => by_cases h : p x <;> simp [h] at ih ⊢ <;> omega

def HasPos (E : V → V → Prop) (f : V → Nat) (x : V) : Prop := ∃ y, E x y ∧ 2≤f y

-- The actual initial DR reduction, including all selected vertices' open
-- neighborhoods. No abstract pair-system hypothesis is left over.
theorem normalizedClawCover (E : V → V → Prop) (sym : ∀ u v, E u v → E v u)
    (claw : TypedOddCycle9.ClawFree E) (noiso : ∀ v, ∃ w, E v w)
    (vs : List V) (hn : vs.Nodup) (hc : ∀ v : V, v∈vs)
    (f : V → Nat) (hf : DR E f) (onefree : ∀ v, f v≠1) :
    ∃ S : List V, 3*S.length ≤ 2*weight vs f ∧ ∀ x, Covers E S x := by
  classical
  have range : ∀ x, f x=0 ∨ f x=2 ∨ f x=3 := by
    intro x; have hb := hf.1 x; have ho := onefree x; omega
  let A := vs.filter (fun x => decide (f x=2))
  let B := vs.filter (fun x => decide (f x=3))
  let G := A.filter (fun x => decide (HasPos E f x))
  let U := A.filter (fun x => decide (¬ HasPos E f x))
  let Z := vs.filter (fun z => decide (f z=0 ∧ ¬ ∃ y∈B++G, E z y))
  have ma : ∀ x, x∈A ↔ f x=2 := by intro x; simp [A,hc x]
  have mb : ∀ x, x∈B ↔ f x=3 := by intro x; simp [B,hc x]
  have mg : ∀ x, x∈G ↔ f x=2 ∧ HasPos E f x := by intro x; simp [G,ma x]
  have mu : ∀ x, x∈U ↔ f x=2 ∧ ¬ HasPos E f x := by intro x; simp [U,ma x]
  have mz : ∀ x, x∈Z ↔ f x=0 ∧ ¬ ∃ y∈B++G, E x y := by intro x; simp [Z,hc x]
  have hAn : A.Nodup := List.Nodup.sublist List.filter_sublist hn
  have hUn : U.Nodup := List.Nodup.sublist List.filter_sublist hAn
  have split : G.length+U.length=A.length := filterSplit A (HasPos E f)
  have hw : weight vs f=2*A.length+3*B.length := normalized_weight vs f range
  let next : V → V := fun x => Classical.choose (noiso x)
  let P := (B++G)++B.map next
  have nextAdj : ∀ x, E x (next x) := fun x => Classical.choose_spec (noiso x)
  have psize : P.length=2*B.length+G.length := by simp [P]; omega
  have positiveMem : ∀ x, (f x=3 ∨ f x=2 ∧ HasPos E f x) → x∈B++G := by
    intro x h
    rcases h with h|h
    · exact List.mem_append.2 (Or.inl ((mb x).2 h))
    · exact List.mem_append.2 (Or.inr ((mg x).2 h))
  have pair : PairSystem E U Z := by
    constructor
    · intro a ha hz
      have h1 := ((mu a).1 ha).1
      have h2 := ((mz a).1 hz).1
      omega
    · intro z hz
      obtain ⟨hz0,hno⟩ := (mz z).1 hz
      rcases hf.2.1 z hz0 with ⟨y,he,hy⟩|⟨u,v,huv,heu,hev,hu,hv⟩
      · exact False.elim (hno ⟨y,positiveMem y (Or.inl hy),he⟩)
      · have huU : u∈U := (mu u).2 ⟨hu,fun h => hno ⟨u,positiveMem u (Or.inr ⟨hu,h⟩),heu⟩⟩
        have hvU : v∈U := (mu v).2 ⟨hv,fun h => hno ⟨v,positiveMem v (Or.inr ⟨hv,h⟩),hev⟩⟩
        refine ⟨u,v,huU,hvU,huv,?_⟩
        intro x hx
        constructor
        · intro he
          by_cases hxu : x=u
          · exact Or.inl hxu
          · by_cases hxv : x=v
            · exact Or.inr hxv
            · have hfx := ((mu x).1 hx).1
              rcases claw z u v x heu hev he huv (fun h => hxu h.symm) (fun h => hxv h.symm) with hh|hh|hh
              · exact False.elim (((mu u).1 huU).2 ⟨v,hh,by omega⟩)
              · exact False.elim (((mu u).1 huU).2 ⟨x,hh,by omega⟩)
              · exact False.elim (((mu v).1 hvU).2 ⟨x,hh,by omega⟩)
        · intro h
          rcases h with h|h
          · exact h.symm ▸ heu
          · exact h.symm ▸ hev
  obtain ⟨S,hS,cov⟩ := pairSystemCover E sym claw noiso U Z hUn pair
  refine ⟨P++S,?_,?_⟩
  · rw [List.length_append]; omega
  · intro x
    have fromPos : ∀ y, y∈B++G → E x y → Covers E (P++S) x := by
      intro y hy he
      exact ⟨y,List.mem_append.2 (Or.inl (List.mem_append.2 (Or.inl hy))),he⟩
    have fromRes : x∈U ∨ x∈Z → Covers E (P++S) x := by
      intro hx
      obtain ⟨y,hy,he⟩ := cov x hx
      exact ⟨y,List.mem_append.2 (Or.inr hy),he⟩
    rcases range x with hx|hx|hx
    · by_cases h : ∃ y∈B++G, E x y
      · obtain ⟨y,hy,he⟩ := h; exact fromPos y hy he
      · exact fromRes (Or.inr ((mz x).2 ⟨hx,h⟩))
    · by_cases h : HasPos E f x
      · obtain ⟨y,he,hy⟩ := h
        have hy' := hf.1 y
        have hh : f y=2 ∨ f y=3 := by omega
        rcases hh with hh|hh
        · exact fromPos y (positiveMem y (Or.inr ⟨hh,x,sym _ _ he,by omega⟩)) he
        · exact fromPos y (positiveMem y (Or.inl hh)) he
      · exact fromRes (Or.inl ((mu x).2 ⟨hx,h⟩))
    · have hmem : next x∈B.map next := List.mem_map.2 ⟨x,(mb x).2 hx,rfl⟩
      exact ⟨next x,List.mem_append.2 (Or.inl (List.mem_append.2 (Or.inr hmem))),nextAdj x⟩

-- Turn a list into a distinct-vertex list with exactly its support, without
-- assuming a Mathlib finset or a cardinality API.
theorem distinctSupport (xs : List V) : ∃ ys : List V, ys.Nodup ∧ ys.length≤xs.length ∧
    ∀ x, x∈ys ↔ x∈xs := by
  classical
  induction xs with
  | nil => exact ⟨[],by simp,by simp,by simp⟩
  | cons x xs ih =>
    obtain ⟨ys,hn,hlen,hm⟩ := ih
    by_cases h : x∈ys
    · refine ⟨ys,hn,by simp; omega,?_⟩
      intro y
      constructor
      · intro hy; exact List.mem_cons.2 (Or.inr ((hm y).1 hy))
      · intro hy
        rcases List.mem_cons.1 hy with hy|hy
        · exact hy.symm ▸ h
        · exact (hm y).2 hy
    · refine ⟨x::ys,List.nodup_cons.2 ⟨h,hn⟩,by simp; omega,?_⟩
      intro y; simp [hm y]

-- End-to-end source-strength statement: for EVERY ordinary DR function on
-- a finite simple isolate-free claw-free graph, construct an actual finite
-- total dominating vertex SET (Nodup list) with 3|S| <= 2 weight(f).
-- E is an arbitrary symmetric irreflexive adjacency, not a graph class model.
theorem clawFreeDRtoTotal (E : V → V → Prop) (sym : ∀ u v, E u v → E v u)
    (loop : ∀ v, ¬ E v v) (claw : TypedOddCycle9.ClawFree E)
    (noiso : ∀ v, ∃ w, E v w) (vs : List V) (hn : vs.Nodup) (hc : ∀ v : V, v∈vs)
    (f : V → Nat) (hf : DR E f) :
    ∃ S : List V, S.Nodup ∧ 3*S.length ≤ 2*weight vs f ∧ Total E (fun x => x∈S) := by
  obtain ⟨g,hg,hg1,hgw⟩ := normalizeDR E loop vs hn hc f hf
  obtain ⟨P,hP,hcov⟩ := normalizedClawCover E sym claw noiso vs hn hc g hg hg1
  obtain ⟨S,hs,hle,hm⟩ := distinctSupport P
  refine ⟨S,hs,by omega,?_⟩
  intro x
  obtain ⟨y,hy,he⟩ := hcov x
  exact ⟨y,(hm y).2 hy,he⟩

-- Minima are characterized by attained feasible values and lower bounds on
-- every feasible value. This uses exactly ordinary total domination and
-- ordinary double Roman domination, without redefining either parameter.
def IsGammaT (E : V → V → Prop) (k : Nat) : Prop :=
  (∃ S : List V, S.Nodup ∧ S.length=k ∧ Total E (fun x => x∈S)) ∧
  ∀ S : List V, S.Nodup → Total E (fun x => x∈S) → k≤S.length

def IsGammaDR (E : V → V → Prop) (vs : List V) (k : Nat) : Prop :=
  (∃ f : V → Nat, DR E f ∧ weight vs f=k) ∧
  ∀ f : V → Nat, DR E f → k≤weight vs f

theorem leastWitness (P : Nat → Prop) (n : Nat) (hn : P n) :
    ∃ m, P m ∧ ∀ k, P k → m≤k := by
  classical
  by_cases h : ∃ m, m<n ∧ P m
  · obtain ⟨m,hm,hpm⟩ := h
    exact leastWitness P m hpm
  · refine ⟨n,hn,?_⟩
    intro k hk
    by_cases hh : n≤k
    · exact hh
    · exact False.elim (h ⟨k,by omega,hk⟩)
termination_by n

theorem finiteGammaTExists (E : V → V → Prop) (noiso : ∀ v, ∃ w, E v w)
    (vs : List V) (hn : vs.Nodup) (hc : ∀ v : V, v∈vs) : ∃ k, IsGammaT E k := by
  let P : Nat → Prop := fun k => ∃ S : List V, S.Nodup ∧ S.length=k ∧ Total E (fun x => x∈S)
  have hP : P vs.length := by
    refine ⟨vs,hn,rfl,?_⟩
    intro x; obtain ⟨w,he⟩ := noiso x; exact ⟨w,hc w,he⟩
  obtain ⟨k,hk,hmin⟩ := leastWitness P vs.length hP
  exact ⟨k,hk,fun S hS hT => hmin S.length ⟨S,hS,rfl,hT⟩⟩

theorem finiteGammaDRExists (E : V → V → Prop) (vs : List V) : ∃ k, IsGammaDR E vs k := by
  let P : Nat → Prop := fun k => ∃ f : V → Nat, DR E f ∧ weight vs f=k
  let f : V → Nat := fun _ => 2
  have hf : DR E f := by
    refine ⟨fun _ => by simp [f],?_,?_⟩ <;> intro x h <;> simp [f] at h
  obtain ⟨k,hk,hmin⟩ := leastWitness P (weight vs f) ⟨f,hf,rfl⟩
  exact ⟨k,hk,fun g hg => hmin (weight vs g) ⟨g,hg,rfl⟩⟩

-- Exact touch 365 inequality, with both invariants defined and attained.
theorem clawFreeThreeHalves (E : V → V → Prop) (sym : ∀ u v, E u v → E v u)
    (loop : ∀ v, ¬ E v v) (claw : TypedOddCycle9.ClawFree E) (noiso : ∀ v, ∃ w, E v w)
    (vs : List V) (hn : vs.Nodup) (hc : ∀ v : V, v∈vs) (t d : Nat)
    (ht : IsGammaT E t) (hd : IsGammaDR E vs d) : 3*t≤2*d := by
  obtain ⟨f,hf,hw⟩ := hd.1
  obtain ⟨S,hs,hb,hT⟩ := clawFreeDRtoTotal E sym loop claw noiso vs hn hc f hf
  have hle := ht.2 S hs hT
  omega

theorem sourceTouch365 (E : V → V → Prop) (sym : ∀ u v, E u v → E v u)
    (loop : ∀ v, ¬ E v v) (claw : TypedOddCycle9.ClawFree E) (noiso : ∀ v, ∃ w, E v w)
    (vs : List V) (hn : vs.Nodup) (hc : ∀ v : V, v∈vs) :
    ∃ t d, IsGammaT E t ∧ IsGammaDR E vs d ∧ 3*t≤2*d := by
  obtain ⟨t,ht⟩ := finiteGammaTExists E noiso vs hn hc
  obtain ⟨d,hd⟩ := finiteGammaDRExists E vs
  exact ⟨t,d,ht,hd,clawFreeThreeHalves E sym loop claw noiso vs hn hc t d ht hd⟩

end RomanClawFree9
#print axioms RomanClawFree9.normalization_step
#print axioms RomanClawFree9.normalizeDR
#print axioms RomanClawFree9.normalized_weight
#print axioms RomanClawFree9.normalizedClawCover
#print axioms RomanClawFree9.distinctSupport
#print axioms RomanClawFree9.clawFreeDRtoTotal
#print axioms RomanClawFree9.leastWitness
#print axioms RomanClawFree9.finiteGammaTExists
#print axioms RomanClawFree9.finiteGammaDRExists
#print axioms RomanClawFree9.clawFreeThreeHalves
#print axioms RomanClawFree9.sourceTouch365
