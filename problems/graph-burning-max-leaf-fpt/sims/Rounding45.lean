import Std
namespace Rounding45

def Adjacent {α : Type} (R : α → α → Prop) : List α → Prop
  | [] => True
  | [_] => True
  | a::b::xs => R a b ∧ Adjacent R (b::xs)

theorem adjacent_imp {α : Type} {R S : α → α → Prop} (h : ∀ a b, R a b → S a b)
    (xs : List α) (hx : Adjacent R xs) : Adjacent S xs := by
  induction xs with
  | nil => trivial
  | cons a xs ih =>
    cases xs with
    | nil => trivial
    | cons b ys => exact ⟨h a b hx.1, ih hx.2⟩

theorem sorted_gap_or_span (es : List Int) (g : Int) (hg : 0 ≤ g)
    (hs : es.Pairwise (· ≤ ·)) :
    (∃ lo hi : List Int, lo ≠ [] ∧ hi ≠ [] ∧ es = lo ++ hi ∧
      ∀ a ∈ lo, ∀ b ∈ hi, a+g < b) ∨
    (∀ a ∈ es, ∀ b ∈ es, b-a ≤ (Int.ofNat es.length-1)*g) := by
  induction es with
  | nil => right; simp
  | cons x xs ih =>
    cases xs with
    | nil => right; simp
    | cons y ys =>
      have hx := (List.pairwise_cons.mp hs).1
      have hy := (List.pairwise_cons.mp hs).2
      by_cases hxy : x+g < y
      · left; refine ⟨[x],y::ys,by simp,by simp,by simp,?_⟩
        intro a ha b hb
        have ha' : a=x := by simpa using ha
        subst a
        rcases List.mem_cons.mp hb with rfl | hb
        · exact hxy
        · have hb' := (List.pairwise_cons.mp hy).1 b hb
          omega
      · rcases ih hy with ⟨lo,hi,hlo,hhi,he,hgap⟩ | hspan
        · left
          refine ⟨x::lo,hi,by simp,hhi,by simp [he],?_⟩
          intro a ha b hb
          rcases List.mem_cons.mp ha with rfl | ha
          · cases lo with
            | nil => contradiction
            | cons l ls =>
              have hl : l ∈ y::ys := by rw [he]; simp
              have hxl := hx l hl
              have hlg := hgap l (by simp) b hb
              omega
          · exact hgap a ha b hb
        · right
          intro a ha b hb
          have hlen : Int.ofNat (x::y::ys).length-1 = (Int.ofNat (y::ys).length-1)+1 := by simp
          rw [hlen, Int.add_mul, Int.one_mul]
          rcases List.mem_cons.mp ha with hax | ha
          · subst a
            rcases List.mem_cons.mp hb with hbx | hb
            · subst b
              have hn : 0 ≤ (Int.ofNat (y::ys).length-1)*g := Int.mul_nonneg (by simp) hg
              omega
            · have hby := hspan y (by simp) b hb
              omega
          · rcases List.mem_cons.mp hb with hbx | hb
            · subst b
              have hax := hx a ha
              have hn : 0 ≤ (Int.ofNat (y::ys).length-1)*g := Int.mul_nonneg (by simp) hg
              omega
            · have hab := hspan a ha b hb
              omega

-- A nonempty list with strictly positive entries has positive sum.
theorem sum_pos_of_all (xs : List Int) (hn : xs ≠ []) (h : ∀ x∈xs, 0<x) : 0 < xs.sum := by
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    have ha := h a (by simp)
    cases xs with
    | nil => simpa using ha
    | cons b ys =>
      have ht := ih (by simp) (fun x hx => h x (by simp [hx]))
      simp only [List.sum_cons] at ht ⊢
      omega

theorem sum_neg_of_all (xs : List Int) (hn : xs ≠ []) (h : ∀ x∈xs, x<0) : xs.sum < 0 := by
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    have ha := h a (by simp)
    cases xs with
    | nil => simpa using ha
    | cons b ys =>
      have ht := ih (by simp) (fun x hx => h x (by simp [hx]))
      simp only [List.sum_cons] at ht ⊢
      omega

theorem upper_group_positive (lo hi : List Int) (hlo : lo ≠ []) (hhi : hi ≠ [])
    (hgap : ∀ a∈lo, ∀ b∈hi, a<b) (hsum : lo.sum+hi.sum=0) : 0<hi.sum := by
  by_cases hn : 0<hi.sum
  · exact hn
  · by_cases he : ∃ b∈hi, b≤0
    · obtain ⟨b,hb,hb0⟩ := he
      have hlo' := sum_neg_of_all lo hlo (fun a ha => by have := hgap a ha b hb; omega)
      omega
    · have hp : ∀ b∈hi, 0<b := by
        intro b hb
        by_cases h : 0<b
        · exact h
        · exact False.elim (he ⟨b,hb,by omega⟩)
      exact sum_pos_of_all hi hhi hp

theorem all_false_after {α : Type} (p : α → Bool) (x : α) (xs : List α)
    (h0 : p x = false) (h : Adjacent (fun a b => p a = false → p b = false) (x::xs)) :
    ∀ a∈x::xs, p a=false := by
  induction xs generalizing x with
  | nil => simpa using h0
  | cons y ys ih =>
    intro a ha
    rcases List.mem_cons.mp ha with rfl | ha
    · exact h0
    · exact ih y (h.1 h0) h.2 a ha

theorem filter_eq_take {α : Type} (p : α → Bool) (xs : List α)
    (h : Adjacent (fun a b => p a = false → p b = false) xs) :
    xs.filter p = xs.take (xs.filter p).length := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    cases hp : p a with
    | false =>
      have ha := all_false_after p a xs hp h
      have hf : (a::xs).filter p = [] := by
        apply List.filter_eq_nil_iff.mpr
        intro b hb; simp [ha b hb]
      simp [hf]
    | true =>
      have ht : Adjacent (fun a b => p a=false → p b=false) xs := by
        cases xs with
        | nil => trivial
        | cons b ys => exact h.2
      simp only [List.filter_cons, hp, ite_true, List.length_cons, List.take_succ_cons]
      exact congrArg (List.cons a) (ih ht)

theorem sorted_le_last (xs : List Int) (hn : xs ≠ []) (hs : xs.Pairwise (· ≤ ·)) :
    ∀ a∈xs, a ≤ xs.getLast hn := by
  induction xs with
  | nil => contradiction
  | cons x xs ih =>
    cases xs with
    | nil => simp
    | cons y ys =>
      intro a ha
      rw [List.getLast_cons (by simp : y::ys ≠ [])]
      rcases List.mem_cons.mp ha with h | h
      · subst a
        exact (List.pairwise_cons.mp hs).1 _ (List.getLast_mem (by simp))
      · exact ih (by simp) (List.pairwise_cons.mp hs).2 a h

-- Permutations preserve the signed sum (including duplicate errors).
theorem perm_sum {xs ys : List Int} (h : xs.Perm ys) : xs.sum = ys.sum := by
  induction h with
  | nil => rfl
  | cons a _ ih => simp [ih]
  | swap a b l => simp only [List.sum_cons]; omega
  | trans _ _ ih1 ih2 => exact ih1.trans ih2

def high (c e : Int) : Bool := decide (c<e)

def moment (xs : List (Int × Int)) : Int := (xs.map Prod.fst).sum

-- All threshold-subset inequalities plus the adjacent local optimality
-- condition imply the exact (number of colors - 1)*gap error bound.
-- An error is listed once per color, even when two colors have equal error.
-- Items are in increasing index order and are annotated with their color's error.
theorem local_rounding (es : List Int) (items : List (Int × Int)) (g : Int)
    (hg : 0 ≤ g) (hsum : es.sum = 0)
    (hmem : ∀ p ∈ items, p.2 ∈ es)
    (hadj : Adjacent (fun p q => q.2-p.2 ≤ g) items)
    (hmajor : ∀ c : Int,
      (es.filter (high c)).sum ≤
        moment (items.filter (fun p => high c p.2)) -
        moment (items.take (items.filter (fun p => high c p.2)).length)) :
    ∀ e∈es, -(Int.ofNat es.length-1)*g ≤ e ∧ e ≤ (Int.ofNat es.length-1)*g := by
  let le : Int → Int → Bool := fun a b => decide (a ≤ b)
  let sorted := es.mergeSort le
  have hperm : sorted.Perm es := List.mergeSort_perm _ _
  have hs : sorted.Pairwise (· ≤ ·) := by
    apply List.Pairwise.imp (R := fun a b => le a b = true)
    · intro a b hab; simpa [le] using hab
    · apply List.pairwise_mergeSort
      · intro a b c h1 h2
        simp [le] at h1 h2 ⊢
        omega
      · intro a b
        simp [le]; omega
  have hspan : ∀ a∈es, ∀ b∈es, b-a ≤ (Int.ofNat es.length-1)*g := by
    rcases sorted_gap_or_span sorted g hg hs with hsplit | hspan
    · obtain ⟨lo,hi,hlo,hhi,he,hgap⟩ := hsplit
      cases lo with
      | nil => contradiction
      | cons l ls =>
        -- The last lower value is a separating threshold.  We choose it
        -- by a finite maximum, retaining multiplicities in both lists.
        let c := (l::ls).getLast (by simp)
        have hc : c ∈ l::ls := List.getLast_mem (by simp)
        have hlow : ∀ a∈l::ls, a≤c := by
          intro a ha
          have hp : (l::ls).Pairwise (· ≤ ·) := by
            rw [he] at hs
            exact (List.pairwise_append.mp hs).1
          exact sorted_le_last (l::ls) (by simp) hp a ha
        have hhigh : ∀ b∈hi, c+g<b := fun b hb => hgap c hc b hb
        have hflo : (l::ls).filter (high c) = [] := by
          apply List.filter_eq_nil_iff.mpr
          intro a ha; simp [high]; exact hlow a ha
        have hfhi : hi.filter (high c) = hi := by
          apply List.filter_eq_self.mpr
          intro b hb; simp [high]; have := hhigh b hb; omega
        have hfsorted : sorted.filter (high c) = hi := by
          rw [he, List.filter_append, hflo, hfhi]; rfl
        have hsum' := perm_sum hperm
        rw [he, List.sum_append, hsum] at hsum'
        have hpos := upper_group_positive (l::ls) hi (by simp) hhi
          (fun a ha b hb => by have := hgap a ha b hb; omega) hsum'
        have hfperm := hperm.filter (high c)
        rw [hfsorted] at hfperm
        have hpos' : 0 < (es.filter (high c)).sum := by
          rw [←perm_sum hfperm]; exact hpos
        have hnoup : Adjacent (fun p q : Int × Int => high c p.2=false → high c q.2=false) items := by
          -- Membership is needed in addition to the adjacent bound.
          have aux : ∀ xs : List (Int × Int), (∀ p∈xs,p.2∈es) →
              Adjacent (fun p q => q.2-p.2≤g) xs →
              Adjacent (fun p q => high c p.2=false → high c q.2=false) xs := by
            intro xs
            induction xs with
            | nil => intro _ _; trivial
            | cons p xs ih =>
              cases xs with
              | nil => intro _ _; trivial
              | cons q ys =>
                intro hm ha
                refine ⟨?_,ih (fun z hz => hm z (by simp [hz])) ha.2⟩
                intro hpl
                by_cases hqh : high c q.2=false
                · exact hqh
                · have hp : p.2∈l::ls ++ hi := by rw [←he]; exact hperm.mem_iff.mpr (hm p (by simp))
                  have hq : q.2∈l::ls ++ hi := by rw [←he]; exact hperm.mem_iff.mpr (hm q (by simp))
                  have hpl' : p.2∈l::ls := by
                    rcases List.mem_append.mp hp with hp | hp
                    · exact hp
                    · have := hhigh p.2 hp
                      simp [high] at hpl; omega
                  have hqh' : q.2∈hi := by
                    rcases List.mem_append.mp hq with hq | hq
                    · have := hlow q.2 hq
                      simp [high] at hqh; omega
                    · exact hq
                  have hh := hgap p.2 hpl' q.2 hqh'
                  have := ha.1
                  omega
          exact aux items hmem hadj
        have hfilter := filter_eq_take (fun p : Int × Int => high c p.2) items hnoup
        have hmaj := hmajor c
        rw [←hfilter] at hmaj
        omega
    · intro a ha b hb
      have hh := hspan a (hperm.mem_iff.mpr ha) b (hperm.mem_iff.mpr hb)
      rw [hperm.length_eq] at hh
      exact hh
  intro e he
  have hne : es ≠ [] := by intro h; simp [h] at he
  constructor
  · by_cases hb : -(Int.ofNat es.length-1)*g ≤ e
    · exact hb
    · have hneg : ∀ b∈es, b<0 := by
        intro b hb'
        have hh := hspan e he b hb'
        have he' : e < -((Int.ofNat es.length-1)*g) := by
          rw [Int.neg_mul] at hb; omega
        omega
      have := sum_neg_of_all es hne hneg
      omega
  · by_cases hb : e ≤ (Int.ofNat es.length-1)*g
    · exact hb
    · have hpos : ∀ b∈es, 0<b := by
        intro b hb'
        have hh := hspan b hb' e he
        omega
      have := sum_pos_of_all es hne hpos
      omega

#print axioms local_rounding
def colorMoment (items : List (Int × Nat)) (c : Nat) : Int :=
  ((items.filter (fun p => decide (p.2=c))).map Prod.fst).sum

def error (items : List (Int × Nat)) (z : Nat → Int) (c : Nat) : Int :=
  colorMoment items c-z c

theorem sum_map_add {α : Type} (xs : List α) (f g : α → Int) :
    (xs.map (fun x => f x+g x)).sum = (xs.map f).sum+(xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_map_sub {α : Type} (xs : List α) (f g : α → Int) :
    (xs.map (fun x => f x-g x)).sum = (xs.map f).sum-(xs.map g).sum := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [List.map_cons,List.sum_cons,ih]; omega

theorem sum_single_filter (cs : List Nat) (P : Nat → Bool) (c : Nat) (v : Int)
    (hn : cs.Nodup) :
    ((cs.filter P).map (fun d => if c=d then v else 0)).sum =
      if c∈cs ∧ P c=true then v else 0 := by
  induction cs with
  | nil => simp
  | cons a cs ih =>
    have hnd := List.nodup_cons.mp hn
    by_cases hca : c=a
    · subst c
      have ht : ((cs.filter P).map (fun d => if a=d then v else 0)).sum=0 := by
        simpa [hnd.1] using ih hnd.2
      cases hp : P a <;> simp [hp,ht]
    · cases hp : P a <;> simp [hp,hca,ih hnd.2]

theorem colorMoment_cons (p : Int × Nat) (xs : List (Int × Nat)) (c : Nat) :
    colorMoment (p::xs) c = (if p.2=c then p.1 else 0)+colorMoment xs c := by
  by_cases h : p.2=c <;> simp [colorMoment,h]

theorem subset_actual (cs : List Nat) (items : List (Int × Nat)) (P : Nat → Bool)
    (hn : cs.Nodup) (hm : ∀ p∈items,p.2∈cs) :
    ((cs.filter P).map (colorMoment items)).sum =
      ((items.filter (fun p => P p.2)).map Prod.fst).sum := by
  induction items with
  | nil =>
    change ((cs.filter P).map (fun _ => (0:Int))).sum = 0
    induction (cs.filter P) with
    | nil => rfl
    | cons a xs ih => simp [ih]
  | cons p xs ih =>
    have htail := ih (fun a ha => hm a (by simp [ha]))
    have hp := hm p (by simp)
    have he : (cs.filter P).map (colorMoment (p::xs)) =
        (cs.filter P).map (fun d => (if p.2=d then p.1 else 0)+colorMoment xs d) := by
      apply List.map_congr_left; intro d _; exact colorMoment_cons p xs d
    rw [he,sum_map_add,sum_single_filter cs P p.2 p.1 hn,htail]
    cases hh : P p.2 <;> simp [hp,hh]

theorem map_take' {α β : Type} (f : α → β) (xs : List α) (n : Nat) :
    (xs.take n).map f = (xs.map f).take n := by
  induction xs generalizing n with
  | nil => simp
  | cons a xs ih => cases n <;> simp [ih]

theorem adjacent_map' {α β : Type} (f : α → β) (R : β → β → Prop) (xs : List α)
    (h : Adjacent (fun a b => R (f a) (f b)) xs) : Adjacent R (xs.map f) := by
  induction xs with
  | nil => trivial
  | cons a xs ih => cases xs with
    | nil => trivial
    | cons b ys => exact ⟨h.1, ih h.2⟩

-- The literal color model for Lemma 3: targets are per color,
-- not per distinct error value.  All color occurrences are accounted for.
theorem actual_local_bound (cs : List Nat) (items : List (Int × Nat)) (z : Nat → Int) (g : Int)
    (hn : cs.Nodup) (hm : ∀ p∈items,p.2∈cs) (hg : 0 ≤ g)
    (hz : (cs.map z).sum = (items.map Prod.fst).sum)
    (hmajor : ∀ P : Nat → Bool,
      ((cs.filter P).map z).sum ≥
        ((items.take (items.filter (fun p => P p.2)).length).map Prod.fst).sum)
    (hadj : Adjacent (fun p q => error items z q.2-error items z p.2 ≤ g) items) :
    ∀ c∈cs, -(Int.ofNat cs.length-1)*g ≤ error items z c ∧
          error items z c ≤ (Int.ofNat cs.length-1)*g := by
  let e := error items z
  let es := cs.map e
  let it := items.map (fun p => (p.1,e p.2))
  have hsum : es.sum=0 := by
    have ha := subset_actual cs items (fun _ => true) hn hm
    have hc : cs.filter (fun _ => true) = cs := List.filter_eq_self.mpr (by simp)
    have hi : items.filter (fun _ => true) = items := List.filter_eq_self.mpr (by simp)
    rw [hc,hi] at ha
    change (cs.map (fun c => colorMoment items c-z c)).sum=0
    rw [sum_map_sub,ha,hz]; omega
  have hmem : ∀ p∈it,p.2∈es := by
    intro p hp
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hp
    rw [←he]
    exact List.mem_map.mpr ⟨a.2,hm a ha,rfl⟩
  have ha : Adjacent (fun p q => q.2-p.2 ≤ g) it :=
    adjacent_map' (fun p : Int × Nat => (p.1,e p.2)) _ items hadj
  have hmaj : ∀ cut : Int,
      (es.filter (high cut)).sum ≤
        moment (it.filter (fun p => high cut p.2)) -
        moment (it.take (it.filter (fun p => high cut p.2)).length) := by
    intro cut
    let P : Nat → Bool := fun c => high cut (e c)
    let chosen := items.filter (fun p => P p.2)
    have h1 : es.filter (high cut) = (cs.filter P).map e := by
      unfold es P; rw [List.filter_map]; rfl
    have h2 : it.filter (fun p => high cut p.2) = chosen.map (fun p => (p.1,e p.2)) := by
      unfold it chosen P; rw [List.filter_map]; rfl
    have h3 : moment (it.filter (fun p => high cut p.2)) = (chosen.map Prod.fst).sum := by
      rw [h2]; simp [moment,List.map_map,Function.comp_def]
    have h4 : moment (it.take (it.filter (fun p => high cut p.2)).length) =
        ((items.take chosen.length).map Prod.fst).sum := by
      rw [h2,List.length_map]
      unfold it
      rw [←map_take']; simp [moment,List.map_map,Function.comp_def]
    have hactual := subset_actual cs items P hn hm
    have htarget := hmajor P
    rw [h1,h3,h4]
    change ((cs.filter P).map (fun c => colorMoment items c-z c)).sum ≤ _
    rw [sum_map_sub,hactual]
    change ((cs.filter P).map z).sum ≥ ((items.take chosen.length).map Prod.fst).sum at htarget
    dsimp [chosen] at htarget ⊢
    omega
  intro c hc
  have hh := local_rounding es it g hg hsum hmem ha hmaj (e c) (List.mem_map.mpr ⟨c,hc,rfl⟩)
  simpa [es,e] using hh

#print axioms actual_local_bound
end Rounding45
