import Std

set_option maxHeartbeats 0

namespace Packing59

def Opposed (xs ys : List α) : Prop :=
  ∃ a b : α, [a,b].Sublist xs ∧ [b,a].Sublist ys

theorem opposed_mono {xs ys xs' ys' : List α}
    (hx : xs.Sublist xs') (hy : ys.Sublist ys') (h : Opposed xs ys) :
    Opposed xs' ys' := by
  obtain ⟨a,b,hab,hba⟩ := h
  exact ⟨a,b,hab.trans hx,hba.trans hy⟩

theorem pair_cons_of_mem {a b : α} {xs : List α} (hb : b ∈ xs) :
    [a,b].Sublist (a::xs) :=
  List.Sublist.cons_cons a (List.singleton_sublist.mpr hb)

theorem opposed_self_false {xs : List α} (nd : xs.Nodup) :
    ¬ Opposed xs xs := by
  induction xs with
  | nil =>
    intro h
    obtain ⟨a,b,hab,hba⟩ := h
    have := hab.length_le
    simp at this
  | cons c xs ih =>
    intro h
    obtain ⟨a,b,hab,hba⟩ := h
    obtain ⟨hc,nt⟩ := List.nodup_cons.mp nd
    rcases List.sublist_cons_iff.mp hab with h₁ | ⟨r, hr, h₁⟩
    · rcases List.sublist_cons_iff.mp hba with h₂ | ⟨r, hr, h₂⟩
      · exact ih nt ⟨a,b,h₁,h₂⟩
      · have hb : b = c := by simpa using congrArg List.head? hr
        subst c
        exact hc (h₁.subset (by simp))
    · have ha : a = c := by simpa using congrArg List.head? hr
      subst c
      rcases List.sublist_cons_iff.mp hba with h₂ | ⟨r', hr', h₂⟩
      · exact hc (h₂.subset (by simp))
      · have hb : b = a := by simpa using congrArg List.head? hr'
        subst b
        have hrr : r = [a] := by simpa using (congrArg List.tail hr).symm
        subst r
        exact hc (List.singleton_sublist.mp h₁)

-- This is the actual pairwise amalgamation theorem, not a finite test.
theorem mergeAux [DecidableEq α] (n : Nat) (xs ys : List α)
    (hx : xs.Nodup) (hy : ys.Nodup) (hc : ¬ Opposed xs ys)
    (hn : xs.length + ys.length ≤ n) :
    ∃ zs : List α, zs.Nodup ∧ xs.Sublist zs ∧ ys.Sublist zs ∧
      (∀ a, a ∈ zs → a ∈ xs ∨ a ∈ ys) := by
  cases xs with
  | nil =>
    exact ⟨ys,hy,List.nil_sublist _,List.Sublist.refl _,fun a h => Or.inr h⟩
  | cons a xs =>
    cases ys with
    | nil =>
      exact ⟨a::xs,hx,List.Sublist.refl _,List.nil_sublist _,fun x h => Or.inl h⟩
    | cons b ys =>
      obtain ⟨ha, nx⟩ := List.nodup_cons.mp hx
      obtain ⟨hb, ny⟩ := List.nodup_cons.mp hy
      by_cases he : a=b
      · subst b
        have hct : ¬ Opposed xs ys :=
          fun h => hc (opposed_mono (List.sublist_cons_self _ _) (List.sublist_cons_self _ _) h)
        obtain ⟨zs, nz, sx, sy, memz⟩ := mergeAux (n-1) xs ys nx ny hct (by simp at hn; omega)
        have hz : a ∉ zs := fun h => (memz a h).elim ha hb
        refine ⟨a::zs,List.nodup_cons.mpr ⟨hz,nz⟩,sx.cons_cons _,sy.cons_cons _,?_⟩
        intro x h
        rcases List.mem_cons.mp h with h | h
        · exact Or.inl (List.mem_cons.mpr (Or.inl h))
        · rcases memz x h with h | h
          · exact Or.inl (List.mem_cons.mpr (Or.inr h))
          · exact Or.inr (List.mem_cons.mpr (Or.inr h))
      · by_cases hay : a ∈ b::ys
        · by_cases hbx : b ∈ a::xs
          · have hays : a ∈ ys := (List.mem_cons.mp hay).resolve_left he
            have hbxs : b ∈ xs := (List.mem_cons.mp hbx).resolve_left (Ne.symm he)
            exact (hc ⟨a,b,pair_cons_of_mem hbxs,pair_cons_of_mem hays⟩).elim
          · have hct : ¬ Opposed (a::xs) ys :=
              fun h => hc (opposed_mono (List.Sublist.refl _) (List.sublist_cons_self _ _) h)
            obtain ⟨zs,nz,sx,sy,memz⟩ := mergeAux (n-1) (a::xs) ys hx ny hct (by simp at hn ⊢; omega)
            have hz : b ∉ zs := fun h => (memz b h).elim hbx hb
            refine ⟨b::zs,List.nodup_cons.mpr ⟨hz,nz⟩,sx.cons _,sy.cons_cons _,?_⟩
            intro x h
            rcases List.mem_cons.mp h with h | h
            · exact Or.inr (List.mem_cons.mpr (Or.inl h))
            · rcases memz x h with h | h
              · exact Or.inl h
              · exact Or.inr (List.mem_cons.mpr (Or.inr h))
        · have hct : ¬ Opposed xs (b::ys) :=
            fun h => hc (opposed_mono (List.sublist_cons_self _ _) (List.Sublist.refl _) h)
          obtain ⟨zs,nz,sx,sy,memz⟩ := mergeAux (n-1) xs (b::ys) nx hy hct (by simp at hn ⊢; omega)
          have hz : a ∉ zs := fun h => (memz a h).elim ha hay
          refine ⟨a::zs,List.nodup_cons.mpr ⟨hz,nz⟩,sx.cons_cons _,sy.cons _,?_⟩
          intro x h
          rcases List.mem_cons.mp h with h | h
          · exact Or.inl (List.mem_cons.mpr (Or.inl h))
          · rcases memz x h with h | h
            · exact Or.inl (List.mem_cons.mpr (Or.inr h))
            · exact Or.inr h
termination_by n
decreasing_by all_goals simp_wf; simp at hn; omega

theorem merge [DecidableEq α] (xs ys : List α)
    (hx : xs.Nodup) (hy : ys.Nodup) (hc : ¬ Opposed xs ys) :
    ∃ zs : List α, zs.Nodup ∧ xs.Sublist zs ∧ ys.Sublist zs ∧
      (∀ a, a ∈ zs → a ∈ xs ∨ a ∈ ys) :=
  mergeAux (xs.length + ys.length) xs ys hx hy hc (Nat.le_refl _)

theorem amalgamation_iff [DecidableEq α] (xs ys : List α)
    (hx : xs.Nodup) (hy : ys.Nodup) :
    (∃ zs : List α, zs.Nodup ∧ xs.Sublist zs ∧ ys.Sublist zs) ↔
      ¬ Opposed xs ys := by
  constructor
  · intro ⟨zs,nd,sx,sy⟩ h
    exact opposed_self_false nd (opposed_mono sx sy h)
  · intro h
    obtain ⟨zs,nz,sx,sy,_⟩ := merge xs ys hx hy h
    exact ⟨zs,nz,sx,sy⟩

#print axioms amalgamation_iff
#print axioms merge

def witness4 : List (List (Fin 6)) :=
  [[0,1,2,3],[5,4,3,2],[5,3,4,1],[5,2,1,3],[4,2,3,1],[3,5,4,0],
   [3,0,5,2],[2,4,5,1],[1,4,5,0],[1,2,0,4],[1,0,2,5],[0,3,1,4]]

def DifferentSupport {n : Nat} (xs ys : List (Fin n)) : Prop :=
  ∃ x : Fin n, ¬ (x ∈ xs ↔ x ∈ ys)

instance {n : Nat} (xs ys : List (Fin n)) : Decidable (Opposed xs ys) := by
  unfold Opposed
  infer_instance

instance {n : Nat} (xs ys : List (Fin n)) : Decidable (DifferentSupport xs ys) := by
  unfold DifferentSupport
  infer_instance

def Packing {n : Nat} (k : Nat) (es : List (List (Fin n))) : Prop :=
  (∀ e ∈ es, e.length = k ∧ e.Nodup) ∧
  es.Pairwise (fun e f => DifferentSupport e f ∧ Opposed e f)

instance {n : Nat} (k : Nat) (es : List (List (Fin n))) : Decidable (Packing k es) := by
  unfold Packing
  infer_instance

theorem witness4_valid : Packing 4 witness4 := by decide
theorem witness4_size : witness4.length = 12 := by decide

theorem packing_pair_excluded {n k : Nat} {es : List (List (Fin n))}
    (h : Packing k es) {e f : List (Fin n)}
    (hp : [e,f].Sublist es) (order : List (Fin n)) (nd : order.Nodup)
    (he : e.Sublist order) (hf : f.Sublist order) : False := by
  have hh := List.Pairwise.sublist hp h.2
  have hop : Opposed e f := ((List.pairwise_cons.mp hh).1 f (by simp)).2
  exact opposed_self_false nd (opposed_mono he hf hop)

#print axioms witness4_valid
#print axioms packing_pair_excluded

theorem packing_property_o {n k : Nat} {es : List (List (Fin n))}
    (h : Packing k es) (order : List (Fin n)) (nd : order.Nodup) :
    (es.filter fun e => decide (e.Sublist order)).length ≤ 1 := by
  let chosen := es.filter fun e => decide (e.Sublist order)
  have hc : chosen.Sublist es := List.filter_sublist
  change chosen.length ≤ 1
  cases hch : chosen with
  | nil => simp
  | cons e rest =>
    cases hrest : rest with
    | nil => simp
    | cons f tail =>
      have hp : [e,f].Sublist chosen := by
        rw [hch,hrest]
        exact (List.nil_sublist tail).cons_cons f |>.cons_cons e
      have he : e ∈ chosen := by rw [hch]; simp
      have hf : f ∈ chosen := by rw [hch,hrest]; simp
      have he' : e.Sublist order := of_decide_eq_true ((List.mem_filter.mp he).2)
      have hf' : f.Sublist order := of_decide_eq_true ((List.mem_filter.mp hf).2)
      exact (packing_pair_excluded h (hp.trans hc) order nd he' hf').elim

theorem witness4_property_o (order : List (Fin 6)) (nd : order.Nodup) :
    (witness4.filter fun e => decide (e.Sublist order)).length ≤ 1 :=
  packing_property_o witness4_valid order nd

#print axioms packing_property_o
#print axioms witness4_property_o

def witness3 : List (List (Fin 4)) :=
  [[0,1,2],[1,3,0],[2,0,3],[3,2,1]]

theorem witness3_valid : Packing 3 witness3 := by decide
theorem witness3_size : witness3.length = 4 := by decide

def witness5 : List (List (Fin 8)) :=
  [[0,1,2,3,4],
  [3,7,1,4,0],
  [2,7,0,1,4],
  [1,3,5,0,6],
  [2,4,6,0,7],
  [6,7,2,4,3],
  [7,2,3,1,4],
  [6,1,3,5,2],
  [7,2,4,6,1],
  [2,0,7,6,5],
  [5,3,1,7,4],
  [1,0,5,7,6],
  [3,0,5,6,7],
  [2,6,4,3,0],
  [1,6,3,4,0],
  [5,4,3,2,0],
  [2,6,0,4,1],
  [6,3,2,4,1],
  [6,3,1,4,7],
  [7,3,6,2,5],
  [1,6,0,4,7],
  [2,0,6,7,3],
  [7,4,2,5,3],
  [4,6,3,2,5],
  [2,7,4,0,3],
  [7,3,1,5,2],
  [6,4,5,1,2],
  [3,4,6,7,0],
  [4,5,7,6,0],
  [4,7,2,6,5],
  [0,2,1,7,3],
  [1,0,3,6,7],
  [6,2,1,3,7],
  [7,4,5,2,1],
  [3,1,7,5,6],
  [4,7,5,1,6],
  [0,1,5,3,2],
  [0,2,7,6,1],
  [5,4,7,0,3],
  [5,0,4,1,2]]

theorem witness5_valid : Packing 5 witness5 := by decide
theorem witness5_size : witness5.length = 40 := by decide

-- l4,l5 count the low vertices of each degree; excess is the
-- sum of d(v)-6 over all high vertices. The two conditional lower
-- bounds arise from the codegree inequality for one low vertex.
theorem eight_vertex_arithmetic (n l4 l5 excess : Nat)
    (hcount : l4+l5 ≤ n)
    (hlow : 4*l4+5*l5 ≤ 13)
    (hdeg : 4*l4+5*l5+6*(n-l4-l5)+excess = 52)
    (h4 : 0 < l4 → 12 ≤ excess)
    (h5 : 0 < l5 → 15 ≤ n-l4-l5+excess) :
    n ≤ 8 := by
  by_cases h : 0 < l4
  · have := h4 h
    omega
  · by_cases h' : 0 < l5
    · have := h5 h'
      omega
    · omega

#print axioms witness3_valid
#print axioms witness5_valid
#print axioms eight_vertex_arithmetic
end Packing59
