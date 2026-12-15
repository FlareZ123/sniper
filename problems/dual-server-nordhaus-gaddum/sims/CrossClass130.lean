import Order25Cover130

namespace CrossClass130
open Order25Cover130

-- All targets must have a witness in the available candidate list.
def smallCover {α β : Type} (R : α → β → Bool) (cs : List α) (ts : List β) (k : Nat) : Prop :=
  ∃ ss : List α, ss.length ≤ k ∧ (∀ c ∈ ss, c ∈ cs) ∧ covers R ss ts

theorem individual {α β : Type} (R : α → β → Bool) (cs : List α) :
    ∀ ts : List β, covers R cs ts → smallCover R cs ts ts.length
  | [], _ => ⟨[], by simp, by simp, by simp [covers]⟩
  | z :: zs, h => by
    obtain ⟨c, hc, hr⟩ := h z (by simp)
    obtain ⟨ss, hs, hsub, hcov⟩ := individual R cs zs (fun x hx => h x (by simp [hx]))
    refine ⟨c::ss, by simp only [List.length_cons]; omega, ?_, ?_⟩
    · intro a ha
      rcases List.mem_cons.mp ha with rfl | ha
      · exact hc
      · exact hsub a ha
    · intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact ⟨c, by simp, hr⟩
      · obtain ⟨d, hd, hdx⟩ := hcov x hx
        exact ⟨d, by simp [hd], hdx⟩

theorem row_cap {α β : Type} (R : α → β → Bool) (cs : List α) (ts : List β) (k : Nat)
    (_hk : 1 ≤ k) (hcov : covers R cs ts) (hno : ¬smallCover R cs ts k)
    (c : α) (hc : c ∈ cs) : row R ts c ≤ ts.length - k := by
  have ht : k < ts.length := by
    by_cases h : ts.length ≤ k
    · obtain ⟨ss, hs, hsub, hsc⟩ := individual R cs ts hcov
      exact False.elim (hno ⟨ss, by omega, hsub, hsc⟩)
    · omega
  by_cases h : row R ts c ≤ ts.length-k
  · exact h
  · have hl := split_length R c ts
    obtain ⟨ss, hs, hsub, hsc⟩ := individual R cs (remainder R c ts)
      (fun z hz => hcov z (rem_mem hz).1)
    exfalso
    apply hno
    refine ⟨c::ss, by simp only [List.length_cons]; omega, ?_, extend_cover hsc⟩
    intro a ha
    rcases List.mem_cons.mp ha with rfl | ha
    · exact hc
    · exact hsub a ha

def crossTriple {α β : Type} (R : α → β → Bool) (cs : List α) (as bs ds : List β) : Prop :=
  ∀ x ∈ as, ∀ y ∈ bs, ∀ z ∈ ds, ∃ c ∈ cs, R c x = true ∧ R c y = true ∧ R c z = true

def joint {α β : Type} (R : α → β → Bool) (c : α) (p : β × β) : Bool :=
  R c p.1 && R c p.2

theorem common_lower {α β : Type} (R : α → β → Bool) (cs : List α)
    (as bs ds : List β) (k : Nat) (h : crossTriple R cs as bs ds)
    (hno : ¬smallCover R cs ds k) (x : β) (hx : x ∈ as) (y : β) (hy : y ∈ bs) :
    k+1 ≤ col (joint R) cs (x,y) := by
  let ss := cs.filter (fun c => joint R c (x,y))
  have len : ss.length = col (joint R) cs (x,y) := by
    unfold col ss
    rw [count_eq_filter]
  by_cases hb : ss.length ≤ k
  · exfalso
    apply hno
    refine ⟨ss,hb,?_,?_⟩
    · intro c hc
      exact (List.mem_filter.mp hc).1
    · intro z hz
      obtain ⟨c,hc,hx',hy',hz'⟩ := h x hx y hy z hz
      exact ⟨c, List.mem_filter.mpr ⟨hc,by simp [joint,hx',hy']⟩, hz'⟩
  · omega

def pairs {β : Type} (as bs : List β) : List (β × β) :=
  as.flatMap (fun a => bs.map (fun b => (a,b)))

theorem pairs_len {β : Type} (as bs : List β) :
    (pairs as bs).length = as.length * bs.length := by
  induction as with
  | nil => simp [pairs]
  | cons a as ih =>
    simp [pairs, List.flatMap_cons, Nat.succ_mul] at *
    omega

theorem pairs_mem {β : Type} (as bs : List β) (p : β × β)
    (hp : p ∈ pairs as bs) : p.1 ∈ as ∧ p.2 ∈ bs := by
  obtain ⟨a,ha,hm⟩ := List.mem_flatMap.mp hp
  obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
  subst p
  exact ⟨ha,hb⟩

theorem count_append {α : Type} (f : α → Bool) (as bs : List α) :
    count f (as++bs) = count f as + count f bs := by
  induction as with
  | nil => simp [count]
  | cons a as ih => simp [count, ih, Nat.add_assoc]

theorem count_pair_map {α β : Type} (R : α → β → Bool) (c : α) (a : β) (bs : List β) :
    count (joint R c) (bs.map (fun b => (a,b))) = (if R c a then 1 else 0)*row R bs c := by
  induction bs with
  | nil => simp [count,row]
  | cons b bs ih => cases ha : R c a <;> cases hb : R c b <;>
      simp [count,joint,row,ha,hb] at * <;> omega

theorem row_product {α β : Type} (R : α → β → Bool) (c : α) (as bs : List β) :
    row (joint R) (pairs as bs) c = row R as c * row R bs c := by
  induction as with
  | nil => simp [pairs,row,count]
  | cons a as ih =>
    unfold row at *
    change count (joint R c) ((bs.map (fun b => (a,b))) ++ pairs as bs) = _
    rw [count_append, count_pair_map, ih]
    simp [row,count,Nat.add_mul]

-- If three target classes all require >k selected candidates and every
-- cross-class triple has a common candidate, each cross-pair has >k common
-- candidates. Count these pairs by columns and by rows.
theorem cross_product_bound {α β : Type} (R : α → β → Bool) (cs : List α)
    (as bs ds : List β) (k : Nat) (hk : 1 ≤ k)
    (ha : covers R cs as) (hb : covers R cs bs)
    (h : crossTriple R cs as bs ds)
    (hna : ¬smallCover R cs as k) (hnb : ¬smallCover R cs bs k)
    (hnd : ¬smallCover R cs ds k) :
    (k+1)*(as.length*bs.length) ≤ ((as.length-k)*(bs.length-k))*cs.length := by
  have hl := sum_lower (col (joint R) cs) (pairs as bs) (k+1) (fun p hp =>
    common_lower R cs as bs ds k h hnd p.1 (pairs_mem as bs p hp).1 p.2 (pairs_mem as bs p hp).2)
  have hu := sum_upper (row (joint R) (pairs as bs)) cs ((as.length-k)*(bs.length-k)) (fun c hc => by
    rw [row_product]
    exact Nat.mul_le_mul (row_cap R cs as k hk ha hna c hc) (row_cap R cs bs k hk hb hnb c hc))
  rw [pairs_len] at hl
  have hd := double_count (joint R) cs (pairs as bs)
  unfold incidence at hd
  omega

theorem small3_arithmetic (a b d : Nat) (ha : 4 ≤ a) (hab : a ≤ b) (hbd : b ≤ d)
    (hs : a+b+d ≤ 17) : 17*((a-3)*(b-3)) < 4*(a*b) := by
  have ha' : a=4 ∨ a=5 := by omega
  have hb' : b=4 ∨ b=5 ∨ b=6 := by omega
  rcases ha' with rfl | rfl <;> rcases hb' with rfl | rfl | rfl <;> decide +revert

-- Three classes, <=17 targets and <=17 candidate slots, each individually
-- coverable, and all cross-class triples compatible: at least one 3-cover.
theorem three_class_cover17 {α β : Type} (R : α → β → Bool) (cs : List α)
    (as bs ds : List β) (hc : cs.length ≤ 17) (hab : as.length ≤ bs.length)
    (hbd : bs.length ≤ ds.length) (ht : as.length+bs.length+ds.length ≤ 17)
    (ha : covers R cs as) (hb : covers R cs bs) (_hd : covers R cs ds)
    (h : crossTriple R cs as bs ds) :
    smallCover R cs as 3 ∨ smallCover R cs bs 3 ∨ smallCover R cs ds 3 := by
  classical
  by_cases hna : smallCover R cs as 3
  · exact Or.inl hna
  by_cases hnb : smallCover R cs bs 3
  · exact Or.inr (Or.inl hnb)
  by_cases hnd : smallCover R cs ds 3
  · exact Or.inr (Or.inr hnd)
  have h4 : 4 ≤ as.length := by
    by_cases hle : as.length ≤ 3
    · obtain ⟨ss,hs,hsub,hcov⟩ := individual R cs as ha
      exact False.elim (hna ⟨ss,by omega,hsub,hcov⟩)
    · omega
  have hlo := cross_product_bound R cs as bs ds 3 (by decide) ha hb h hna hnb hnd
  have hhi := Nat.mul_le_mul_left ((as.length-3)*(bs.length-3)) hc
  have hlt := small3_arithmetic as.length bs.length ds.length h4 hab hbd ht
  rw [Nat.mul_comm 17] at hlt
  omega

#print axioms cross_product_bound
#print axioms three_class_cover17
end CrossClass130
